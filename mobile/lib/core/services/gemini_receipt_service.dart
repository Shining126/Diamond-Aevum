import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'app_logger.dart';
import 'native_file_service.dart';

class ReceiptScanData {
  const ReceiptScanData({
    this.amount,
    this.currency,
    this.date,
    this.time,
    this.merchant,
    required this.modelUsed,
    required this.latencyMs,
  });

  final double? amount;
  final String? currency;
  final DateTime? date;
  final String? time; // HH:MM
  final String? merchant;
  final String modelUsed;
  final int latencyMs;

  String buildSuggestedNote() {
    final List<String> parts = <String>[
      if (merchant != null && merchant!.isNotEmpty) merchant!,
      if (time != null && time!.isNotEmpty) time!,
    ];
    return parts.join(' · ');
  }
}

class ReceiptScanResult {
  const ReceiptScanResult.success(this.data) : errorCode = null, errorDetail = null;
  const ReceiptScanResult.failure(this.errorCode, [this.errorDetail]) : data = null;

  final ReceiptScanData? data;
  final String? errorCode; // 'invalid_key' | 'quota' | 'network' | 'image_invalid' | 'parse_error' | 'safety' | 'unknown'
  final String? errorDetail;

  bool get isSuccess => data != null;
}

/// Client service for analyzing receipt photographs via the official Google Gemini
/// REST API under a Bring-Your-Own-Key (BYOK) architecture (zero intermediary servers).
///
/// Key safeguards:
/// - Native EXIF orientation normalization + proportional resize up to 2048px + JPEG 88%
/// - Strict structured JSON `responseSchema` with `temperature: 0.0`
/// - `x-goog-api-key` HTTP header transport (never placed in URLs, never logged)
/// - Multi-model fallback and dynamic `/v1beta/models` discovery
/// - Defensive field normalization and automatic temporary file cleanup
class GeminiReceiptService {
  GeminiReceiptService._();

  static const String _baseEndpoint =
      'https://generativelanguage.googleapis.com/v1beta/models';

  /// Primary models and static Free-Tier fallback.
  /// Dynamic discovery on `/v1beta/models` runs if static models return 404/503/quota-0.
  static const List<String> _initialModels = <String>[
    'gemini-2.5-flash',
    'gemini-2.5-flash-lite',
  ];

  static const List<String> _discoveryBlacklist = <String>[
    'omni',
    'preview',
    'exp',
    'tts',
    'audio',
    'image',
    'live',
    'embedding',
    'thinking',
    'computer',
  ];

  /// Verbatim production extraction prompt (contains zero personal user data).
  static const String receiptPrompt =
      'Analizza questa fotografia di uno scontrino fiscale o ricevuta di pagamento ed estrai in formato JSON i soli dati richiesti.\n\n'
      'Restituisci ESCLUSIVAMENTE un oggetto JSON valido (senza testo aggiuntivo e senza blocchi markdown) contenente SOLO questi 5 campi:\n'
      '- "importo": numero decimale (o null se assente/illeggibile)\n'
      '- "valuta": stringa ISO-4217 (es. "EUR", "USD", "CHF", "GBP", o null se non deducibile)\n'
      '- "data": stringa in formato "YYYY-MM-DD" (o null se assente/illeggibile)\n'
      '- "ora": stringa in formato 24h "HH:MM" (o null se assente/illeggibile)\n'
      '- "posto": stringa con il nome del negozio/locale/esercente (o null se assente/illeggibile)\n\n'
      'Regole rigorose di estrazione:\n'
      '1. importo: estrai SOLO l\'importo totale effettivamente pagato (cerca voci come "TOTALE COMPLESSIVO", "TOTALE EURO", "TOTALE", "IMPORTO PAGATO", "PAGAMENTO ELETTRONICO" / "CARTA" se coincide con il totale).\n'
      '   - Converti sempre la virgola decimale in punto (es. "14,50" -> 14.50) e rimuovi simboli di valuta o separatori delle migliaia.\n'
      '   - NON estrarre mai "SUBTOTALE", "IMPONIBILE", "IVA", "SCONTO", "RESTO", "CONTANTE" versato (se maggiore del totale) o saldi punti.\n'
      '   - Controlla attentamente errori OCR tra 3/8, 5/6, 1/7 e la posizione della virgola decimale. Se tagliato o illeggibile, usa null.\n'
      '2. valuta: se compare "€", "EUR", "EURO" o lo scontrino è un documento commerciale italiano/UE, restituisci "EUR". Altrimenti usa il codice ISO-4217 corrispondente o null se incerto.\n'
      '3. data: estrai la data di emissione dello scontrino e normalizzala sempre in "YYYY-MM-DD" (es. "27/12/2026" o "27-12-26" -> "2026-12-27").\n'
      '   - In caso di date ambigue su scontrini italiani/europei interpreta sempre il formato come GG/MM/AAAA (giorno prima del mese).\n'
      '   - Ignora date di scadenza di buoni sconto, promozioni, garanzie o codici progressivi (es. "DOC. N. 0012-0045").\n'
      '   - Se la data non è visibile o è illeggibile, usa null.\n'
      '4. ora: estrai l\'orario di emissione SOLO se presente sullo scontrino, normalizzato in formato 24 ore "HH:MM" (es. "14:35:12" -> "14:35", "9.05" -> "09:05"). Se non è presente o è illeggibile, usa null senza inventarlo.\n'
      '5. posto: estrai il nome commerciale dell\'esercente/negozio/locale dall\'intestazione in alto (o dal logo/testata).\n'
      '   - Pulisci il testo rimuovendo forme societarie superflue ("S.R.L.", "S.P.A.", "S.A.S.", "S.N.C."), "P.IVA", "C.F.", numeri di telefono, siti web e diciture fiscali ("DOCUMENTO COMMERCIALE").\n'
      '   - Se la città/località è chiaramente leggibile nell\'intestazione, puoi aggiungerla in forma breve (es. "Esselunga - Milano", "Bar Centrale - Torino"); altrimenti riporta solo il nome del posto.\n'
      '   - Se il nome dell\'esercente è assente, tagliato o illeggibile, usa null.\n\n'
      'REGOLA ANTI-ALLUCINAZIONE:\n'
      '- Non inventare e non stimare MAI un importo, una data, un\'ora o un posto non chiaramente leggibili nella foto. Se un dato manca o è incerto, imposta null.';

  /// Shape of the answer, in standard JSON Schema.
  static const Map<String, Object> receiptJsonSchema = <String, Object>{
    'type': 'object',
    'properties': <String, Object>{
      'importo': <String, Object>{
        'type': <String>['number', 'null'],
      },
      'valuta': <String, Object>{
        'type': <String>['string', 'null'],
      },
      'data': <String, Object>{
        'type': <String>['string', 'null'],
      },
      'ora': <String, Object>{
        'type': <String>['string', 'null'],
      },
      'posto': <String, Object>{
        'type': <String>['string', 'null'],
      },
    },
    'required': <String>['importo', 'valuta', 'data', 'ora', 'posto'],
    'additionalProperties': false,
  };

  /// The photo upright, at most 2048 px and as JPEG; `null` if unreadable.
  static Future<({Uint8List bytes, String mimeType})?> prepareImage(
    String imagePath,
  ) async {
    final Uint8List? jpeg = await NativeFileService.prepareReceiptImage(imagePath);
    if (jpeg != null) return (bytes: jpeg, mimeType: 'image/jpeg');
    final File f = File(imagePath);
    if (!await f.exists()) return null;
    final Uint8List raw = await f.readAsBytes();
    if (raw.isEmpty || raw.length > 18 * 1024 * 1024) return null;
    return (
      bytes: raw,
      mimeType: imagePath.toLowerCase().endsWith('.png')
          ? 'image/png'
          : 'image/jpeg',
    );
  }

  /// Analyzes a local receipt image at [imagePath] using the user's [apiKey].
  /// Never logs the API key or Base64 image payload.
  static Future<ReceiptScanResult> analyzeReceiptImage({
    required String imagePath,
    required String apiKey,
    bool deleteSourceAfter = false,
  }) async {
    final Stopwatch sw = Stopwatch()..start();
    final String cleanKey = apiKey.trim();
    if (cleanKey.isEmpty) {
      return const ReceiptScanResult.failure('invalid_key');
    }

    try {
      // 1. Native preprocessing (EXIF orientation + max 2048px no-crop + JPEG 88%).
      final ({Uint8List bytes, String mimeType})? image =
          await prepareImage(imagePath);
      if (image == null) {
        return const ReceiptScanResult.failure('image_invalid');
      }
      final (:Uint8List bytes, :String mimeType) = image;

      final int kb = (bytes.length / 1024).round();
      AppLogger.instance.info(
        'GEMINI',
        'Prepared receipt image (${kb}KB, $mimeType)',
      );

      final String base64Image = base64Encode(bytes);
      final Map<String, Object> requestBody = <String, Object>{
        'contents': <Object>[
          <String, Object>{
            'parts': <Object>[
              <String, Object>{'text': receiptPrompt},
              <String, Object>{
                'inlineData': <String, Object>{
                  'mimeType': mimeType,
                  'data': base64Image,
                },
              },
            ],
          },
        ],
        'generationConfig': <String, Object>{
          'temperature': 0.0,
          'maxOutputTokens': 1024,
          'responseMimeType': 'application/json',
          'responseSchema': <String, Object>{
            'type': 'OBJECT',
            'properties': <String, Object>{
              'importo': <String, Object>{'type': 'NUMBER', 'nullable': true},
              'valuta': <String, Object>{'type': 'STRING', 'nullable': true},
              'data': <String, Object>{'type': 'STRING', 'nullable': true},
              'ora': <String, Object>{'type': 'STRING', 'nullable': true},
              'posto': <String, Object>{'type': 'STRING', 'nullable': true},
            },
            'required': <String>['importo', 'valuta', 'data', 'ora', 'posto'],
          },
        },
      };
      final List<int> payloadBytes = utf8.encode(jsonEncode(requestBody));

      final ({_ModelCallOutcome? ok, String model, String? code, String? detail})
          call = await _callWithFallback(cleanKey, payloadBytes);
      if (call.ok == null) {
        return ReceiptScanResult.failure(call.code, call.detail);
      }
      return parseGeminiApiResponse(
        call.ok!.body ?? '',
        modelUsed: call.model,
        latencyMs: sw.elapsedMilliseconds,
      );
    } finally {
      if (deleteSourceAfter) {
        try {
          final File f = File(imagePath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }
    }
  }

  /// Replaces the network request of [verifyKey] in tests.
  @visibleForTesting
  static Future<({String? errorCode, String? detail})> Function(String key)?
      verifyKeyOverride;

  /// Sends a one-word request with the same models used for receipts, so a
  /// positive answer means that scans will work too. `errorCode` is `null` when
  /// the key works, otherwise one of [ReceiptScanResult.errorCode].
  static Future<({String? errorCode, String? detail})> verifyKey(
    String apiKey,
  ) async {
    if (verifyKeyOverride != null) return verifyKeyOverride!(apiKey);
    final List<int> payload = utf8.encode(
      jsonEncode(<String, Object>{
        'contents': <Object>[
          <String, Object>{
            'parts': <Object>[
              <String, Object>{'text': 'Reply with OK'},
            ],
          },
        ],
        'generationConfig': <String, Object>{'maxOutputTokens': 16},
      }),
    );
    try {
      final ({_ModelCallOutcome? ok, String model, String? code, String? detail})
          call = await _callWithFallback(apiKey.trim(), payload)
              .timeout(const Duration(seconds: 25));
      return (errorCode: call.code, detail: call.detail);
    } on TimeoutException {
      return (errorCode: 'network', detail: null);
    }
  }

  /// Tries the known models in turn, then the ones Google lists for this key.
  static Future<
          ({_ModelCallOutcome? ok, String model, String? code, String? detail})>
      _callWithFallback(String apiKey, List<int> payloadBytes) async {
    final Stopwatch sw = Stopwatch()..start();
    final List<String> candidates = List<String>.from(_initialModels);
    bool discoveryDone = false;
    String lastErrorCode = 'unknown';
    String? lastDetail;

    for (int i = 0; i < candidates.length; i++) {
      final String model = candidates[i];
      final _ModelCallOutcome outcome = await _callGenerateContent(
        model: model,
        apiKey: apiKey,
        payloadBytes: payloadBytes,
        allowNetworkRetry: i == 0,
      );
      final int code = outcome.statusCode;
      AppLogger.instance.info(
        'GEMINI',
        'Model=$model http=$code elapsed=${sw.elapsedMilliseconds}ms',
      );

      if (code >= 200 && code < 300) {
        return (ok: outcome, model: model, code: null, detail: null);
      }
      lastDetail = outcome.errorDetail;
      if (code == 400 || code == 401 || code == 403) {
        lastErrorCode = 'invalid_key';
        break;
      }
      if (code == 429 && i == 0) {
        lastErrorCode = 'quota';
        break;
      }

      // On 5xx, 404, fallback 429, or network timeout: next candidate or discovery.
      if (code == 500 || code == 502 || code == 503 || code == 504) {
        lastErrorCode = 'server_overload';
        await Future<void>.delayed(const Duration(milliseconds: 400));
      } else if (code == 429) {
        lastErrorCode = 'quota';
      } else if (code == -1) {
        lastErrorCode = 'network';
      } else {
        lastErrorCode = 'unknown';
      }

      if (i == candidates.length - 1 && !discoveryDone) {
        discoveryDone = true;
        final List<String> discovered =
            await _discoverFlashModels(apiKey, exclude: candidates);
        if (discovered.isNotEmpty) {
          AppLogger.instance.info(
            'GEMINI',
            'Dynamic model discovery added: ${discovered.join(', ')}',
          );
          candidates.addAll(discovered);
        }
      }
    }
    return (ok: null, model: '', code: lastErrorCode, detail: lastDetail);
  }

  static Future<_ModelCallOutcome> _callGenerateContent({
    required String model,
    required String apiKey,
    required List<int> payloadBytes,
    required bool allowNetworkRetry,
  }) async {
    final Uri uri = Uri.parse('$_baseEndpoint/$model:generateContent');
    int attempts = 0;
    while (true) {
      attempts++;
      final HttpClient client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 25);
      try {
        final HttpClientRequest req = await client.postUrl(uri);
        req.headers.set('x-goog-api-key', apiKey);
        req.headers.set(
          HttpHeaders.contentTypeHeader,
          'application/json; charset=UTF-8',
        );
        req.headers.set(HttpHeaders.connectionHeader, 'close');
        req.contentLength = payloadBytes.length;
        req.add(payloadBytes);

        final HttpClientResponse res =
            await req.close().timeout(const Duration(seconds: 90));
        final String body = await res
            .transform(utf8.decoder)
            .join()
            .timeout(const Duration(seconds: 30));

        if (res.statusCode >= 200 && res.statusCode < 300) {
          return _ModelCallOutcome(statusCode: res.statusCode, body: body);
        }
        return _ModelCallOutcome(
          statusCode: res.statusCode,
          errorDetail: _extractApiErrorMessage(body),
        );
      } on SocketException catch (e) {
        if (allowNetworkRetry && attempts == 1) {
          await Future<void>.delayed(const Duration(milliseconds: 1500));
          continue;
        }
        return _ModelCallOutcome(statusCode: -1, errorDetail: e.message);
      } on TimeoutException {
        return const _ModelCallOutcome(statusCode: -2, errorDetail: 'Timeout');
      } catch (e) {
        return _ModelCallOutcome(statusCode: -1, errorDetail: e.toString());
      } finally {
        client.close(force: true);
      }
    }
  }

  static Future<List<String>> _discoverFlashModels(
    String apiKey, {
    required List<String> exclude,
  }) async {
    final HttpClient client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final Uri uri = Uri.parse('$_baseEndpoint?pageSize=100');
      final HttpClientRequest req = await client.getUrl(uri);
      req.headers.set('x-goog-api-key', apiKey);
      req.headers.set(HttpHeaders.connectionHeader, 'close');
      final HttpClientResponse res =
          await req.close().timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return const <String>[];
      final String body = await res.transform(utf8.decoder).join();
      final Object? decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return const <String>[];
      final Object? modelsRaw = decoded['models'];
      if (modelsRaw is! List) return const <String>[];

      final Set<String> excludedSet = exclude.toSet();
      final List<String> matches = <String>[];

      for (final Object? item in modelsRaw) {
        if (item is! Map) continue;
        final String rawName = (item['name'] as String?) ?? '';
        final String id = rawName.startsWith('models/')
            ? rawName.substring('models/'.length)
            : rawName;
        if (id.isEmpty || excludedSet.contains(id)) continue;

        final Object? methods = item['supportedGenerationMethods'];
        if (methods is! List || !methods.contains('generateContent')) continue;

        final String lower = id.toLowerCase();
        final bool whitelisted = (lower.startsWith('gemini-2') ||
                lower.startsWith('gemini-3') ||
                lower.startsWith('gemini-4') ||
                lower == 'gemini-flash-lite-latest') &&
            lower.contains('flash');
        if (!whitelisted) continue;
        if (lower == 'gemini-flash-latest') continue;
        if (_discoveryBlacklist.any((String b) => lower.contains(b))) continue;

        matches.add(id);
      }

      matches.sort((String a, String b) => b.compareTo(a));
      return matches.take(2).toList();
    } catch (_) {
      return const <String>[];
    } finally {
      client.close(force: true);
    }
  }

  static String? _extractApiErrorMessage(String body) {
    try {
      final Object? decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final Object? err = decoded['error'];
        if (err is Map && err['message'] is String) {
          return (err['message'] as String).trim();
        }
      }
    } catch (_) {}
    return null;
  }

  /// Pure defensive response parser (unit-testable offline without network access).
  static ReceiptScanResult parseGeminiApiResponse(
    String rawHttpBody, {
    required String modelUsed,
    required int latencyMs,
  }) {
    try {
      final Object? decoded = jsonDecode(rawHttpBody);
      if (decoded is! Map<String, dynamic>) {
        return const ReceiptScanResult.failure('parse_error');
      }
      final Object? candidatesRaw = decoded['candidates'];
      if (candidatesRaw is! List || candidatesRaw.isEmpty) {
        return const ReceiptScanResult.failure('parse_error');
      }
      final Map<dynamic, dynamic> first =
          candidatesRaw.first as Map<dynamic, dynamic>;
      final String finishReason = (first['finishReason'] as String?) ?? '';
      if (finishReason == 'SAFETY' || finishReason == 'RECITATION') {
        return ReceiptScanResult.failure('safety', finishReason);
      }

      final Map<dynamic, dynamic>? content =
          first['content'] as Map<dynamic, dynamic>?;
      final List<dynamic>? parts = content?['parts'] as List<dynamic>?;
      if (parts == null || parts.isEmpty) {
        return const ReceiptScanResult.failure('parse_error');
      }
      String text = '';
      for (final dynamic p in parts) {
        if (p is Map && p['text'] is String) {
          text += p['text'] as String;
        }
      }
      return parseReceiptJson(
        text,
        modelUsed: modelUsed,
        latencyMs: latencyMs,
      );
    } catch (e) {
      AppLogger.instance.warn('GEMINI', 'Defensive parse failed: $e');
      return const ReceiptScanResult.failure('parse_error');
    }
  }

  /// Reads the receipt out of a model's answer, ignoring any reasoning,
  /// comments or code fences around the JSON object.
  static ReceiptScanResult parseReceiptJson(
    String text, {
    required String modelUsed,
    required int latencyMs,
  }) {
    try {
      final String clean = text.replaceAll(
        RegExp(r'<think(ing)?>.*?</think(ing)?>', dotAll: true),
        '',
      );
      final int start = clean.indexOf('{');
      final int end = clean.lastIndexOf('}');
      if (start < 0 || end < start) {
        return const ReceiptScanResult.failure('parse_error');
      }
      final Map<String, dynamic> json =
          jsonDecode(clean.substring(start, end + 1)) as Map<String, dynamic>;
      return ReceiptScanResult.success(
        ReceiptScanData(
          amount: _normalizeAmount(json['importo']),
          currency: _normalizeCurrency(json['valuta']),
          date: _normalizeDate(json['data']),
          time: _normalizeTime(json['ora']),
          merchant: _normalizeMerchant(json['posto']),
          modelUsed: modelUsed,
          latencyMs: latencyMs,
        ),
      );
    } catch (e) {
      AppLogger.instance.warn('RECEIPT', 'Unreadable answer: ${e.runtimeType}');
      return const ReceiptScanResult.failure('parse_error');
    }
  }

  static double? _normalizeAmount(Object? raw) {
    if (raw == null) return null;
    double? val;
    if (raw is num) {
      val = raw.toDouble();
    } else if (raw is String) {
      String cleaned = raw
          .replaceAll(RegExp(r'[^0-9,.\-]'), '')
          .trim();
      if (cleaned.isEmpty) return null;
      if (cleaned.contains(',') && cleaned.contains('.')) {
        // Example: "1.250,50" -> "1250.50"
        if (cleaned.lastIndexOf(',') > cleaned.lastIndexOf('.')) {
          cleaned = cleaned.replaceAll('.', '').replaceAll(',', '.');
        } else {
          cleaned = cleaned.replaceAll(',', '');
        }
      } else if (cleaned.contains(',')) {
        cleaned = cleaned.replaceAll(',', '.');
      }
      val = double.tryParse(cleaned);
    }
    if (val == null || val.isNaN || val.isInfinite || val <= 0) return null;
    return double.parse(val.toStringAsFixed(3));
  }

  static DateTime? _normalizeDate(Object? raw) {
    if (raw is! String) return null;
    final String s = raw.trim();
    final RegExpMatch? m =
        RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s);
    if (m == null) return null;
    final int year = int.parse(m.group(1)!);
    final int month = int.parse(m.group(2)!);
    final int day = int.parse(m.group(3)!);
    if (year < 1990 || year > 2100 || month < 1 || month > 12 || day < 1 || day > 31) {
      return null;
    }
    final DateTime dt = DateTime(year, month, day);
    // Validate real calendar dates (e.g. reject 2026-02-31).
    if (dt.year != year || dt.month != month || dt.day != day) return null;
    return dt;
  }

  static String? _normalizeTime(Object? raw) {
    if (raw is! String) return null;
    String s = raw.trim();
    if (s.length >= 5 && RegExp(r'^\d{2}:\d{2}:\d{2}$').hasMatch(s)) {
      s = s.substring(0, 5);
    }
    if (!RegExp(r'^([01]\d|2[0-3]):[0-5]\d$').hasMatch(s)) return null;
    return s;
  }

  static String? _normalizeMerchant(Object? raw) {
    if (raw is! String) return null;
    final String cleaned = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (cleaned.isEmpty) return null;
    final String lower = cleaned.toLowerCase();
    if (lower == 'null' ||
        lower == 'n/d' ||
        lower == 'n/a' ||
        lower == 'sconosciuto' ||
        lower == 'unknown') {
      return null;
    }
    return cleaned;
  }

  static String? _normalizeCurrency(Object? raw) {
    if (raw is! String) return null;
    final String cleaned = raw.trim().toUpperCase();
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(cleaned)) return null;
    return cleaned;
  }
}

class _ModelCallOutcome {
  const _ModelCallOutcome({
    required this.statusCode,
    this.body,
    this.errorDetail,
  });

  final int statusCode;
  final String? body;
  final String? errorDetail;
}
