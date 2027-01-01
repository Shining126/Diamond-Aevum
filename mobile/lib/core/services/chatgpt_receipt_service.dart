import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'ai_http.dart';
import 'app_logger.dart';
import 'gemini_receipt_service.dart';

/// Reads receipts with ChatGPT's models through OpenAI's Responses API, using
/// the user's own key. The key travels only in a header and is never logged.
class ChatGptReceiptService {
  ChatGptReceiptService._();

  static const String model = 'gpt-6.2-sol';
  static final Uri _endpoint = Uri.https('api.openai.com', '/v1/responses');

  /// Replaces the network in tests.
  @visibleForTesting
  static Future<AiHttpResponse> Function(Map<String, Object> body)?
      sendOverride;

  static Future<ReceiptScanResult> analyzeReceiptImage({
    required String imagePath,
    required String apiKey,
    bool deleteSourceAfter = false,
  }) async {
    final Stopwatch sw = Stopwatch()..start();
    if (apiKey.trim().isEmpty) {
      return const ReceiptScanResult.failure('invalid_key');
    }
    try {
      final ({Uint8List bytes, String mimeType})? image =
          await GeminiReceiptService.prepareImage(imagePath);
      if (image == null) {
        return const ReceiptScanResult.failure('image_invalid');
      }
      final AiHttpResponse res = await _send(
        apiKey,
        receiptRequest(
          base64Image: base64Encode(image.bytes),
          mimeType: image.mimeType,
        ),
      );
      return _read(res, sw.elapsedMilliseconds);
    } finally {
      if (deleteSourceAfter) {
        try {
          final File f = File(imagePath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }
    }
  }

  @visibleForTesting
  static Map<String, Object> receiptRequest({
    required String base64Image,
    required String mimeType,
  }) =>
      <String, Object>{
        'model': model,
        // OpenAI must not keep the photo among the saved responses.
        'store': false,
        'reasoning': <String, Object>{'effort': 'low'},
        // Reasoning counts towards the limit; the answer itself is tiny.
        'max_output_tokens': 8000,
        'text': <String, Object>{
          'format': <String, Object>{
            'type': 'json_schema',
            'name': 'receipt',
            'strict': true,
            'schema': GeminiReceiptService.receiptJsonSchema,
          },
        },
        'input': <Object>[
          <String, Object>{
            'role': 'user',
            'content': <Object>[
              <String, Object>{
                'type': 'input_image',
                'image_url': 'data:$mimeType;base64,$base64Image',
                'detail': 'high',
              },
              <String, Object>{
                'type': 'input_text',
                'text': GeminiReceiptService.receiptPrompt,
              },
            ],
          },
        ],
      };

  /// Sends a one-word request, so a positive answer means that the key, the
  /// credit and the model all work.
  static Future<({String? errorCode, String? detail})> verifyKey(
    String apiKey,
  ) async {
    final AiHttpResponse res = await _send(
      apiKey,
      <String, Object>{
        'model': model,
        'store': false,
        'reasoning': <String, Object>{'effort': 'low'},
        'max_output_tokens': 1024,
        'input': 'Reply with OK',
      },
      retry: false,
      timeout: const Duration(seconds: 40),
    );
    return (errorCode: errorCodeFor(res), detail: aiErrorMessage(res.body));
  }

  static Future<AiHttpResponse> _send(
    String apiKey,
    Map<String, Object> body, {
    bool retry = true,
    Duration timeout = const Duration(seconds: 120),
  }) async {
    Future<AiHttpResponse> once() async {
      final AiHttpResponse res = sendOverride != null
          ? await sendOverride!(body)
          : await aiHttp(
              _endpoint,
              headers: <String, String>{
                'authorization': 'Bearer ${apiKey.trim()}',
              },
              jsonBody: body,
              timeout: timeout,
            );
      AppLogger.instance.info('CHATGPT', 'http=${res.status}');
      return res;
    }

    return retry
        ? aiRetrying(
            once,
            wait: sendOverride == null,
            canRetry: (AiHttpResponse res) => !_outOfCredit(res.body),
          )
        : once();
  }

  /// OpenAI answers 429 both for too many requests and for an empty balance or
  /// a spending limit: only the code or the type tells them apart.
  static bool _outOfCredit(String body) {
    try {
      final Object? error = (jsonDecode(body) as Map<String, dynamic>)['error'];
      if (error is! Map) return false;
      final String code = '${error['code']}';
      return error['type'] == 'insufficient_quota' ||
          code == 'insufficient_quota' ||
          code == 'credit_balance_exhausted' ||
          code.endsWith('_limit_exceeded') && code != 'rate_limit_exceeded';
    } catch (_) {
      return false;
    }
  }

  /// Codes of [ReceiptScanResult.errorCode]; `null` when the request succeeded.
  @visibleForTesting
  static String? errorCodeFor(AiHttpResponse res) => switch (res.status) {
        >= 200 && < 300 => null,
        401 || 403 => 'invalid_key',
        402 => 'no_credit',
        429 => _outOfCredit(res.body) ? 'no_credit' : 'quota',
        413 => 'image_invalid',
        -1 || -2 => 'network',
        >= 500 => 'server_overload',
        _ => 'unknown',
      };

  static ReceiptScanResult _read(AiHttpResponse res, int latencyMs) {
    final String? error = errorCodeFor(res);
    if (error != null) {
      return ReceiptScanResult.failure(error, aiErrorMessage(res.body));
    }
    try {
      final Map<String, dynamic> body =
          jsonDecode(res.body) as Map<String, dynamic>;
      if (body['status'] == 'incomplete') {
        final Object? details = body['incomplete_details'];
        return ReceiptScanResult.failure(
          details is Map && details['reason'] == 'content_filter'
              ? 'safety'
              : 'parse_error',
        );
      }
      // The reasoning comes first; the answer is in the message.
      final List<Map<String, dynamic>> parts = <Map<String, dynamic>>[
        for (final Map<String, dynamic> item
            in (body['output'] as List<dynamic>).cast<Map<String, dynamic>>())
          if (item['type'] == 'message')
            ...(item['content'] as List<dynamic>).cast<Map<String, dynamic>>(),
      ];
      if (parts.any((Map<String, dynamic> p) => p['type'] == 'refusal')) {
        return const ReceiptScanResult.failure('safety');
      }
      return GeminiReceiptService.parseReceiptJson(
        parts.lastWhere(
          (Map<String, dynamic> p) => p['type'] == 'output_text',
        )['text'] as String,
        modelUsed: body['model'] as String? ?? model,
        latencyMs: latencyMs,
      );
    } catch (_) {
      return const ReceiptScanResult.failure('parse_error');
    }
  }
}
