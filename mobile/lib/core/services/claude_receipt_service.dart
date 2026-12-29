import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'ai_http.dart';
import 'app_logger.dart';
import 'gemini_receipt_service.dart';

/// Reads receipts with Claude through Anthropic's Messages API, using the
/// user's own key (there is no official Dart SDK). The key travels only in a
/// header and is never logged.
class ClaudeReceiptService {
  ClaudeReceiptService._();

  static const String model = 'claude-opus-5-6';
  static final Uri _endpoint = Uri.https('api.anthropic.com', '/v1/messages');

  /// Replaces the network in tests.
  @visibleForTesting
  static Future<AiHttpResponse> Function(Map<String, Object> body)?
      sendOverride;

  /// Replaces [verifyKey] in tests.
  @visibleForTesting
  static Future<({String? errorCode, String? detail})> Function(String key)?
      verifyKeyOverride;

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
      final Map<String, Object> request = receiptRequest(
        base64Image: base64Encode(image.bytes),
        mimeType: image.mimeType,
      );
      AiHttpResponse res = await _send(apiKey, request);
      ReceiptScanResult result = _read(res, sw.elapsedMilliseconds);
      // The answer did not match the schema: asking again can succeed.
      if (result.errorCode == 'schema_failed') {
        res = await _send(apiKey, request);
        result = _read(res, sw.elapsedMilliseconds);
      }
      return result.errorCode == 'schema_failed'
          ? const ReceiptScanResult.failure('parse_error')
          : result;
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
        // Thinking counts towards the limit; the answer itself is tiny.
        'max_tokens': 8000,
        // If a safety filter refuses by mistake, Anthropic tries another model.
        'fallbacks': 'default',
        'output_config': <String, Object>{
          'effort': 'low',
          'format': <String, Object>{
            'type': 'json_schema',
            'schema': GeminiReceiptService.receiptJsonSchema,
          },
        },
        'messages': <Object>[
          <String, Object>{
            'role': 'user',
            'content': <Object>[
              <String, Object>{
                'type': 'image',
                'source': <String, Object>{
                  'type': 'base64',
                  'media_type': mimeType,
                  'data': base64Image,
                },
              },
              <String, Object>{
                'type': 'text',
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
    if (verifyKeyOverride != null) return verifyKeyOverride!(apiKey);
    final AiHttpResponse res = await _send(
      apiKey,
      <String, Object>{
        'model': model,
        'max_tokens': 1024,
        'output_config': <String, Object>{'effort': 'low'},
        'messages': <Object>[
          <String, Object>{'role': 'user', 'content': 'Reply with OK'},
        ],
      },
      retry: false,
      timeout: const Duration(seconds: 40),
    );
    return (
      errorCode: errorCodeFor(res.status),
      detail: aiErrorMessage(res.body),
    );
  }

  static Future<AiHttpResponse> _send(
    String apiKey,
    Map<String, Object> body, {
    bool retry = true,
    Duration timeout = const Duration(seconds: 120),
  }) async {
    for (int attempt = 0;; attempt++) {
      final AiHttpResponse res = sendOverride != null
          ? await sendOverride!(body)
          : await aiHttp(
              _endpoint,
              headers: <String, String>{
                'x-api-key': apiKey.trim(),
                'anthropic-version': '2026-10-21',
                if (body.containsKey('fallbacks'))
                  'anthropic-beta': 'server-side-fallback-2026-07-01',
              },
              jsonBody: body,
              timeout: timeout,
            );
      AppLogger.instance.info('CLAUDE', 'http=${res.status}');
      final bool temporary =
          res.status == 429 || res.status >= 500 || res.status == -1;
      final Duration wait =
          res.retryAfter ?? Duration(milliseconds: 800 * (attempt + 1));
      if (!retry ||
          !temporary ||
          attempt >= 2 ||
          wait > const Duration(seconds: 12)) {
        return res;
      }
      if (sendOverride == null) await Future<void>.delayed(wait);
    }
  }

  /// Codes of [ReceiptScanResult.errorCode]; `null` when the request succeeded.
  @visibleForTesting
  static String? errorCodeFor(int status) => switch (status) {
        >= 200 && < 300 => null,
        401 || 403 => 'invalid_key',
        402 => 'no_credit',
        429 => 'quota',
        413 => 'image_invalid',
        -1 || -2 => 'network',
        >= 500 => 'server_overload',
        _ => 'unknown',
      };

  static ReceiptScanResult _read(AiHttpResponse res, int latencyMs) {
    final String? error = errorCodeFor(res.status);
    if (error != null) {
      return ReceiptScanResult.failure(error, aiErrorMessage(res.body));
    }
    try {
      final Map<String, dynamic> body =
          jsonDecode(res.body) as Map<String, dynamic>;
      switch (body['stop_reason']) {
        case 'refusal':
          return const ReceiptScanResult.failure('safety');
        case 'schema_enforcement_failed':
          return const ReceiptScanResult.failure('schema_failed');
        case 'max_tokens':
          return const ReceiptScanResult.failure('parse_error');
      }
      // Thinking and fallback blocks can come first: the answer is last.
      final Iterable<Map<String, dynamic>> texts =
          (body['content'] as List<dynamic>)
              .whereType<Map<String, dynamic>>()
              .where((Map<String, dynamic> b) => b['type'] == 'text');
      return GeminiReceiptService.parseReceiptJson(
        texts.last['text'] as String,
        modelUsed: body['model'] as String? ?? model,
        latencyMs: latencyMs,
      );
    } catch (_) {
      return const ReceiptScanResult.failure('parse_error');
    }
  }
}
