import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'ai_http.dart';
import 'app_logger.dart';
import 'gemini_receipt_service.dart';

/// Where the user's own model answers.
@immutable
class LocalModelConfig {
  const LocalModelConfig({
    required this.address,
    required this.model,
    this.apiKey = '',
  });

  /// As typed by the user, see [LocalReceiptService.parseAddress].
  final String address;
  final String model;

  /// Optional: most home servers do not ask for one.
  final String apiKey;
}

/// Reads receipts with a vision model run by the user on a computer, a server
/// or the device itself, through the OpenAI-compatible API offered by Ollama,
/// LM Studio, llama.cpp, vLLM, LocalAI and others.
class LocalReceiptService {
  LocalReceiptService._();

  /// A blank 64×64 picture, to learn whether the model accepts images.
  static const String _blankPng =
      'iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAAAAACPAi4CAAAAKUlEQVR42u3MQREAAAwCIPuX1hD77SAA6VEEAoFAIBAIBAKBQCAQfA8Gpwvw4qrwDDIAAAAASUVORK5CYII=';

  /// Loading a large model into memory can take minutes.
  static const Duration _modelTimeout = Duration(minutes: 4);

  /// Replaces the network in tests; the body is `null` for GET requests.
  @visibleForTesting
  static Future<AiHttpResponse> Function(Uri uri, Map<String, Object>? body)?
      sendOverride;

  /// Base address of the API: `192.168.1.10:11434` becomes
  /// `http://192.168.1.10:11434/v1`. Outside the local network only https is
  /// allowed, because photos and key would travel in the clear.
  static ({Uri? uri, String? errorCode}) parseAddress(String raw) {
    String text = raw.trim();
    if (text.isEmpty) return (uri: null, errorCode: 'address_invalid');
    final bool hasScheme = RegExp(r'^[a-zA-Z][\w+.-]*://').hasMatch(text);
    if (!hasScheme) text = 'http://$text';
    Uri? uri = Uri.tryParse(text);
    if (uri == null ||
        uri.host.isEmpty ||
        uri.host.contains(RegExp(r'[\s%]')) ||
        uri.userInfo.isNotEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      return (uri: null, errorCode: 'address_invalid');
    }
    if (uri.scheme == 'http' && !isLocalHost(uri.host)) {
      if (hasScheme) return (uri: null, errorCode: 'address_needs_https');
      uri = uri.replace(scheme: 'https');
    }
    // Accept the full address of an endpoint, as shown in some guides.
    String path = uri.path
        .replaceFirst(RegExp(r'/(chat/completions|models)/?$'), '')
        .replaceFirst(RegExp(r'/+$'), '');
    if (path.isEmpty || path == '/api') path = '/v1';
    return (
      uri: Uri(
        scheme: uri.scheme,
        host: uri.host,
        port: uri.hasPort ? uri.port : null,
        path: path,
      ),
      errorCode: null,
    );
  }

  /// Whether [host] belongs to the device, the home network or a private VPN.
  static bool isLocalHost(String host) {
    final String h = host.toLowerCase();
    final InternetAddress? ip = InternetAddress.tryParse(h);
    if (ip == null) {
      return !h.contains('.') ||
          RegExp(r'\.(local|lan|home|internal|localhost|home\.arpa|ts\.net)$')
              .hasMatch(h);
    }
    if (ip.isLoopback || ip.isLinkLocal) return true;
    final List<int> b = ip.rawAddress;
    if (ip.type == InternetAddressType.IPv6) return (b[0] & 0xFE) == 0xFC;
    return b[0] == 10 ||
        (b[0] == 172 && b[1] >= 16 && b[1] <= 31) ||
        (b[0] == 192 && b[1] == 168) ||
        // Addresses used by Tailscale and other private networks.
        (b[0] == 100 && b[1] >= 64 && b[1] <= 127);
  }

  static Future<AiHttpResponse> _send(
    Uri base,
    String path,
    String apiKey, {
    Map<String, Object>? body,
    Duration timeout = const Duration(seconds: 15),
  }) async {
    final Uri uri = base.replace(path: '${base.path}/$path');
    final AiHttpResponse res = sendOverride != null
        ? await sendOverride!(uri, body)
        : await aiHttp(
            uri,
            headers: <String, String>{
              if (apiKey.trim().isNotEmpty)
                HttpHeaders.authorizationHeader: 'Bearer ${apiKey.trim()}',
            },
            jsonBody: body,
            connectTimeout: const Duration(seconds: 8),
            timeout: timeout,
          );
    AppLogger.instance.info('LOCAL_AI', '$path http=${res.status}');
    return res;
  }

  /// Models offered by the server.
  static Future<({List<String> models, String? errorCode, String? detail})>
      listModels(LocalModelConfig config) async {
    final ({Uri? uri, String? errorCode}) address =
        parseAddress(config.address);
    if (address.uri == null) {
      return (
        models: const <String>[],
        errorCode: address.errorCode,
        detail: null,
      );
    }
    final AiHttpResponse res =
        await _send(address.uri!, 'models', config.apiKey);
    final String? error = _errorCodeFor(res.status);
    final List<String> models = <String>[];
    if (error == null) {
      try {
        final Object? data = (jsonDecode(res.body) as Map<String, dynamic>)['data'];
        for (final Object? m in data! as List<dynamic>) {
          final Object? id = (m! as Map<String, dynamic>)['id'];
          if (id is String && !id.toLowerCase().contains('embed')) {
            models.add(id);
          }
        }
        models.sort();
      } catch (_) {
        return (models: models, errorCode: 'not_compatible', detail: null);
      }
    }
    return (models: models, errorCode: error, detail: aiErrorMessage(res.body));
  }

  /// Asks for one word about a blank picture: a positive answer means that
  /// server, key and model work, and that the model accepts images.
  static Future<({String? errorCode, String? detail})> verify(
    LocalModelConfig config,
  ) async {
    final ({Uri? uri, String? errorCode}) address =
        parseAddress(config.address);
    if (address.uri == null) {
      return (errorCode: address.errorCode, detail: null);
    }
    final AiHttpResponse res = await _send(
      address.uri!,
      'chat/completions',
      config.apiKey,
      body: _request(config, 'Reply with OK', _blankPng, 'image/png', false),
      timeout: _modelTimeout,
    );
    final String? detail = aiErrorMessage(res.body);
    if (res.status == 400 || res.status == 422 || res.status == 500) {
      final String text = (detail ?? '').toLowerCase();
      if (RegExp(r'image|vision|multimodal|mmproj').hasMatch(text)) {
        return (errorCode: 'no_vision', detail: detail);
      }
    }
    return (errorCode: _errorCodeFor(res.status), detail: detail);
  }

  static Future<ReceiptScanResult> analyzeReceiptImage({
    required String imagePath,
    required LocalModelConfig config,
    bool deleteSourceAfter = false,
  }) async {
    final Stopwatch sw = Stopwatch()..start();
    final Uri? base = parseAddress(config.address).uri;
    if (base == null) return const ReceiptScanResult.failure('network');
    try {
      final ({Uint8List bytes, String mimeType})? image =
          await GeminiReceiptService.prepareImage(imagePath);
      if (image == null) {
        return const ReceiptScanResult.failure('image_invalid');
      }
      final String data = base64Encode(image.bytes);
      Future<AiHttpResponse> ask({required bool schema}) => _send(
            base,
            'chat/completions',
            config.apiKey,
            body: _request(
              config,
              GeminiReceiptService.receiptPrompt,
              data,
              image.mimeType,
              schema,
            ),
            timeout: _modelTimeout,
          );
      AiHttpResponse res = await ask(schema: true);
      // Some servers do not know schemas: the prompt describes the format too.
      if (res.status == 400 || res.status == 422 || res.status == 501) {
        res = await ask(schema: false);
      }
      final String? error = _errorCodeFor(res.status);
      if (error != null) {
        return ReceiptScanResult.failure(error, aiErrorMessage(res.body));
      }
      final Map<String, dynamic> body =
          jsonDecode(res.body) as Map<String, dynamic>;
      final Map<String, dynamic> choice =
          (body['choices'] as List<dynamic>).first as Map<String, dynamic>;
      return GeminiReceiptService.parseReceiptJson(
        (choice['message'] as Map<String, dynamic>)['content'] as String,
        modelUsed: config.model,
        latencyMs: sw.elapsedMilliseconds,
      );
    } catch (_) {
      return const ReceiptScanResult.failure('parse_error');
    } finally {
      if (deleteSourceAfter) {
        try {
          final File f = File(imagePath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }
    }
  }

  static Map<String, Object> _request(
    LocalModelConfig config,
    String prompt,
    String base64Image,
    String mimeType,
    bool schema,
  ) =>
      <String, Object>{
        'model': config.model.trim(),
        'temperature': 0,
        // Room for models that reason before answering.
        'max_tokens': 4096,
        'stream': false,
        if (schema)
          'response_format': <String, Object>{
            'type': 'json_schema',
            'json_schema': <String, Object>{
              'name': 'receipt',
              'strict': true,
              'schema': GeminiReceiptService.receiptJsonSchema,
            },
          },
        'messages': <Object>[
          <String, Object>{
            'role': 'user',
            'content': <Object>[
              <String, Object>{'type': 'text', 'text': prompt},
              <String, Object>{
                'type': 'image_url',
                'image_url': <String, Object>{
                  'url': 'data:$mimeType;base64,$base64Image',
                },
              },
            ],
          },
        ],
      };

  static String? _errorCodeFor(int status) => switch (status) {
        >= 200 && < 300 => null,
        401 || 403 => 'invalid_key',
        404 => 'model_missing',
        429 => 'quota',
        -1 || -2 => 'network',
        >= 500 => 'server_overload',
        _ => 'unknown',
      };
}
