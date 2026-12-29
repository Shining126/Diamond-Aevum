import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Outcome of a request: [status] is negative when there was no answer.
typedef AiHttpResponse = ({int status, String body, Duration? retryAfter});

/// Minimal JSON client shared by Claude and the user's own model.
/// Redirects are not followed, so a key never reaches another host.
Future<AiHttpResponse> aiHttp(
  Uri uri, {
  required Map<String, String> headers,
  Object? jsonBody,
  Duration connectTimeout = const Duration(seconds: 15),
  Duration timeout = const Duration(seconds: 90),
}) async {
  final HttpClient client = HttpClient()..connectionTimeout = connectTimeout;
  try {
    return await () async {
      final HttpClientRequest req = jsonBody == null
          ? await client.getUrl(uri)
          : await client.postUrl(uri);
      req.followRedirects = false;
      headers.forEach(req.headers.set);
      if (jsonBody != null) {
        final List<int> payload = utf8.encode(jsonEncode(jsonBody));
        req.headers.contentType = ContentType.json;
        req.contentLength = payload.length;
        req.add(payload);
      }
      final HttpClientResponse res = await req.close();
      final String body =
          await res.transform(const Utf8Decoder(allowMalformed: true)).join();
      final int? wait = int.tryParse(res.headers.value('retry-after') ?? '');
      return (
        status: res.statusCode,
        body: body,
        retryAfter: wait == null ? null : Duration(seconds: wait),
      );
    }()
        .timeout(timeout);
  } on TimeoutException {
    return (status: -2, body: '', retryAfter: null);
  } catch (_) {
    // No connection, refused, bad certificate or an interrupted answer.
    return (status: -1, body: '', retryAfter: null);
  } finally {
    client.close(force: true);
  }
}

/// The explanation given by the service, in the shapes used by Anthropic,
/// OpenAI-compatible servers and Ollama.
String? aiErrorMessage(String body) {
  try {
    final Object? decoded = jsonDecode(body);
    if (decoded is! Map) return null;
    final Object? error = decoded['error'];
    if (error is String) return error.trim();
    if (error is Map && error['message'] is String) {
      return (error['message'] as String).trim();
    }
    if (decoded['message'] is String) {
      return (decoded['message'] as String).trim();
    }
  } catch (_) {}
  return null;
}
