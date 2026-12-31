import 'dart:io';
import 'dart:math' as math;

import 'app_logger.dart';
import 'gemini_receipt_service.dart';
import 'native_file_service.dart';

/// 100% offline **on-device OCR** receipt scanning engine:
/// - **Android**: Google ML Kit Text Recognition (Latin script, offline)
/// - **iOS**: Apple Vision (`VNRecognizeTextRequest`, offline)
/// - Preprocesses receipt images for legibility (EXIF rotation, resize, contrast/sharpening)
/// - Reconstructs visual horizontal lines from normalized bounding boxes to accurately
///   pair left-hand labels (e.g. `TOTALE COMPLESSIVO`) with right-hand monetary amounts.
class OcrReceiptService {
  OcrReceiptService._();

  static Future<ReceiptScanResult> analyzeReceiptImage({
    required String imagePath,
    bool enhanceImage = true,
    bool deleteSourceAfter = false,
  }) async {
    final Stopwatch sw = Stopwatch()..start();
    try {
      final File file = File(imagePath);
      if (!await file.exists()) {
        return const ReceiptScanResult.failure(
          'image_invalid',
          'Receipt image not found',
        );
      }

      AppLogger.instance.info(
        'OCR',
        'Starting native on-device OCR (enhance=$enhanceImage)',
      );

      final NativeOcrPayload? payload =
          await NativeFileService.recognizeReceiptOcr(
        imagePath,
        enhance: enhanceImage,
      );

      sw.stop();
      if (payload == null ||
          (payload.lines.isEmpty && payload.rawText.trim().isEmpty)) {
        AppLogger.instance.warn(
          'OCR',
          'No text detected on receipt (${sw.elapsedMilliseconds}ms)',
        );
        return const ReceiptScanResult.failure(
          'ocr_empty',
          'No readable text found in image',
        );
      }

      final ReceiptScanData parsed = parseOcrPayload(
        payload,
        latencyMs: sw.elapsedMilliseconds,
      );
      AppLogger.instance.info(
        'OCR',
        'Parsed receipt via ${payload.engine} in ${sw.elapsedMilliseconds}ms '
            '(lines=${payload.lines.length}, amount=${parsed.amount}, '
            'date=${parsed.date?.toIso8601String().split('T').first}, '
            'time=${parsed.time}, merchant=${parsed.merchant})',
      );

      return ReceiptScanResult.success(parsed);
    } catch (e) {
      sw.stop();
      AppLogger.instance.error('OCR', 'OCR scan exception: $e');
      return ReceiptScanResult.failure('unknown', e.toString());
    } finally {
      if (deleteSourceAfter) {
        try {
          final File f = File(imagePath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }
    }
  }

  /// Reconstructs visual lines from normalized spatial coordinates and deterministically
  /// extracts `amount`, `currency`, `date`, `time`, and `merchant`.
  static ReceiptScanData parseOcrPayload(
    NativeOcrPayload payload, {
    int latencyMs = 0,
  }) {
    final List<String> rows = payload.lines.isNotEmpty
        ? reconstructVisualRows(payload.lines)
        : payload.rawText
            .split(RegExp(r'\r?\n'))
            .map((String s) => s.trim())
            .where((String s) => s.isNotEmpty)
            .toList();

    return parseVisualRows(
      rows,
      engine: payload.engine,
      latencyMs: latencyMs,
    );
  }

  /// Groups OCR text boxes that lie on the same horizontal row (e.g. `"TOTALE COMPLESSIVO"`
  /// on the left and `"14,50"` on the right) and orders rows top-to-bottom, left-to-right.
  static List<String> reconstructVisualRows(List<OcrTextLine> inputLines) {
    if (inputLines.isEmpty) return const <String>[];
    final List<OcrTextLine> sorted = List<OcrTextLine>.from(inputLines)
      ..sort((OcrTextLine a, OcrTextLine b) {
        final int cmpY = a.centerY.compareTo(b.centerY);
        return cmpY != 0 ? cmpY : a.left.compareTo(b.left);
      });

    final List<List<OcrTextLine>> buckets = <List<OcrTextLine>>[];
    for (final OcrTextLine item in sorted) {
      // The closest row, measured on the height of the text itself: on a long
      // receipt, or far from the camera, rows are only a few thousandths apart.
      List<OcrTextLine>? targetBucket;
      double closest = double.infinity;
      for (final List<OcrTextLine> bucket in buckets) {
        final double avgCenterY = bucket
                .map((OcrTextLine e) => e.centerY)
                .reduce((double a, double b) => a + b) /
            bucket.length;
        final double avgHeight = bucket
                .map((OcrTextLine e) => e.height)
                .reduce((double a, double b) => a + b) /
            bucket.length;
        final double distance = (item.centerY - avgCenterY).abs();
        if (distance <= math.max(avgHeight, item.height) * 0.62 &&
            distance < closest) {
          closest = distance;
          targetBucket = bucket;
        }
      }
      if (targetBucket != null) {
        targetBucket.add(item);
      } else {
        buckets.add(<OcrTextLine>[item]);
      }
    }

    buckets.sort((List<OcrTextLine> a, List<OcrTextLine> b) {
      final double ay = a
              .map((OcrTextLine e) => e.centerY)
              .reduce((double x, double y) => x + y) /
          a.length;
      final double by = b
              .map((OcrTextLine e) => e.centerY)
              .reduce((double x, double y) => x + y) /
          b.length;
      return ay.compareTo(by);
    });

    final List<String> rows = <String>[];
    for (final List<OcrTextLine> bucket in buckets) {
      bucket.sort((OcrTextLine a, OcrTextLine b) => a.left.compareTo(b.left));
      final String joined = bucket
          .map((OcrTextLine e) => e.text.trim())
          .where((String s) => s.isNotEmpty)
          .join(' ')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (joined.isNotEmpty) rows.add(joined);
    }
    return rows;
  }

  /// Extracts structured receipt fields from an ordered list of visual text rows.
  static ReceiptScanData parseVisualRows(
    List<String> rows, {
    String engine = 'native_ocr',
    int latencyMs = 0,
  }) {
    if (rows.isEmpty) {
      return ReceiptScanData(modelUsed: engine, latencyMs: latencyMs);
    }

    final String fullText = rows.join('\n');
    final String? currency = _detectCurrency(fullText);
    final double? amount = _extractTotalAmount(rows);
    final ({DateTime? date, int? lineIndex}) dateMatch = _extractDate(rows);
    final String? time = _extractTime(rows, nearLineIndex: dateMatch.lineIndex);
    final String? merchant = _extractMerchant(rows);

    return ReceiptScanData(
      amount: amount,
      currency: currency,
      date: dateMatch.date,
      time: time,
      merchant: merchant,
      modelUsed: engine,
      latencyMs: latencyMs,
    );
  }

  static String? _detectCurrency(String text) {
    final String upper = text.toUpperCase();
    if (text.contains('€') || RegExp(r'\bEUR\b').hasMatch(upper)) return 'EUR';
    if (RegExp(r'\bCHF\b').hasMatch(upper)) return 'CHF';
    if (text.contains('£') || RegExp(r'\bGBP\b').hasMatch(upper)) return 'GBP';
    if (text.contains(r'$') || RegExp(r'\bUSD\b').hasMatch(upper)) return 'USD';
    return null;
  }

  // ==================== TOTAL AMOUNT ====================

  static final RegExp _strongTotalRegex = RegExp(
    r'(TOTALE\s+COMPLESSIVO|TOTALE\s+EUR|TOTALE\s+EURO|TOTALE\s+PAGATO|'
    r'TOTALE\s+DOVUTO|TOTALE\s+A\s+PAGARE|IMPORTO\s+PAGATO|IMPORTO\s+DOVUTO|'
    r'IMPORTO\s+TOTALE|GRAND\s+TOTAL|TOTAL\s+PAID|AMOUNT\s+DUE|TOTAL\s+DUE|'
    r'IMPORTE\s+TOTAL|TOTAL\s+A\s+PAGAR)',
    caseSensitive: false,
  );

  static final RegExp _mediumTotalRegex = RegExp(
    r'(^|\s)(TOTALE|TOTAL|TOT\.?|A\s+PAGARE|DA\s+PAGARE)(\s|:|$)',
    caseSensitive: false,
  );

  static final RegExp _paymentMethodRegex = RegExp(
    r'\b(PAGAMENTO|PAGATO|BANCOMAT|PAGOBANCOMAT|CARTA\s+DI\s+CREDITO|'
    r'CARTA\s+DI\s+DEBITO|CONTACTLESS|VISA|MASTERCARD|AMEX|APPLE\s+PAY|'
    r'GOOGLE\s+PAY|ELETTRONICO|POS)\b',
    caseSensitive: false,
  );

  static final RegExp _excludeTotalLineRegex = RegExp(
    r'\b(SUB\s*-?\s*TOTALE?|RESTO|CHANGE|VUELTO|SCONTO|DISCOUNT|DESCUENTO|'
    r'RISPARMIO|IVA\s+\d|ALIQUOTA|IMPONIBILE|PUNTI|POINTS|SALDO\s+PUNTI|'
    r'FIDELITY|TESSERA|CARTA\s+FEDELT|P\.?\s*IVA|PARTITA\s+IVA|C\.?\s*F\.?|'
    r'CODICE\s+FISCALE|TEL\.?|FAX|RT\s+\d|DOC\.?\s*N|SCONTRINO\s+N)\b',
    caseSensitive: false,
  );

  static final RegExp _moneyTokenRegex = RegExp(
    r'(?:€|EUR|USD|GBP|CHF|\$|£)?\s*(\d{1,3}(?:[.\s]\d{3})*[.,]\d{2}|\d+[.,]\d{2})(?!\d)\s*(?:€|EUR|USD|GBP|CHF|\$|£)?',
    caseSensitive: false,
  );

  static double? _parseMoneyToken(String raw) {
    String clean = raw.trim().replaceAll(' ', '');
    if (clean.isEmpty) return null;
    final int lastComma = clean.lastIndexOf(',');
    final int lastDot = clean.lastIndexOf('.');
    if (lastComma > lastDot) {
      // European format: 1.250,50 -> 1250.50
      clean = clean.replaceAll('.', '').replaceAll(',', '.');
    } else if (lastDot > lastComma) {
      // Anglo-Saxon format: 1,250.50 -> 1250.50
      clean = clean.replaceAll(',', '');
    }
    final double? val = double.tryParse(clean);
    if (val == null || val <= 0 || val > 250000) return null;
    return double.parse(val.toStringAsFixed(2));
  }

  static final RegExp _vatWordRegex = RegExp(
    r'(^|[^A-Z])(I\.?V\.?A\.?|VAT|TVA|MWST|IMPOSTA|IMPOSTE)(?![A-Z])',
  );

  /// Rows about the VAT, never the amount paid: the share printed under the
  /// total (`di cui IVA 1,76`), the table with a row per rate (`INCL. IVA:
  /// 10.00% 17.65 1.61`), its header (`IVA% TOTALE IVA`) and its sum (`TOTALE
  /// IVA 3,09`). A total that only says it includes VAT is not one of them.
  static bool _isVatRow(String line) {
    final String label = _label(line);
    if (RegExp(r'\bDI\s*CUI\b').hasMatch(label)) return true;
    if (!_vatWordRegex.hasMatch(label)) return false;
    if (line.contains('%') ||
        RegExp(r'\bTOT(ALE|AL|\.)?\s+(IVA|I\.V\.A|VAT|TVA|IMPOST)(?!\s*(INCL|COMPR))')
            .hasMatch(label)) {
      return true;
    }
    // A total printed with its VAT is one number; a row of the table has more.
    return _extractMoneyAmountsFromLine(line).length != 1;
  }

  /// The words of a row in capitals, with the digits that small print often
  /// turns letters into (`T0TA1E`) put back. For recognising labels only.
  static String _label(String line) => line
      .toUpperCase()
      .replaceAllMapped(
        RegExp(r'[A-Z0-9|]*[A-Z][A-Z0-9|]*'),
        (Match m) => RegExp('[A-Z]').allMatches(m[0]!).length < 2
            ? m[0]!
            : m[0]!
                .replaceAll('0', 'O')
                .replaceAll(RegExp('[1|]'), 'L')
                .replaceAll('4', 'A')
                .replaceAll('5', 'S'),
      );

  /// Cash handed over, which can be more than the total.
  static final RegExp _cashRegex = RegExp(
    r'\b(CONTANT[EI]|CASH|EFECTIVO)\b',
    caseSensitive: false,
  );

  /// Repairs amounts the way OCR engines usually break them: a letter O for a
  /// zero (`11O,20`) and a space next to the decimal separator (`19, 39`).
  static String _repairAmounts(String line) => line
      .replaceAll(RegExp(r'(?<=\d)[Oo](?=[\dOo.,\s]|$)'), '0')
      .replaceAll(RegExp(r'(?<=\d[.,]\s?)[Oo](?=[\dOo])'), '0')
      .replaceAllMapped(
        RegExp(r'(\d)(?:\s+([.,])\s*|([.,])\s+)(\d{2})(?![\d.,%/:\-])'),
        (Match m) => '${m[1]}${m[2] ?? m[3]}${m[4]}',
      );

  static List<double> _extractMoneyAmountsFromLine(String line) {
    // Strip dates, timestamps, and percentages first to prevent false positives.
    final String scrubbed = _repairAmounts(line)
        .replaceAll(RegExp(r'\b\d{1,2}[./-]\d{1,2}[./-]\d{2,4}\b'), ' ')
        .replaceAll(RegExp(r'\b\d{1,2}:\d{2}(?::\d{2})?\b'), ' ')
        .replaceAll(RegExp(r'\d+[.,]?\d*\s*%'), ' ');

    final List<double> out = <double>[];
    for (final RegExpMatch m in _moneyTokenRegex.allMatches(scrubbed)) {
      final String? token = m.group(1);
      if (token == null) continue;
      final double? parsed = _parseMoneyToken(token);
      if (parsed != null) out.add(parsed);
    }
    return out;
  }

  static double? _extractTotalAmount(List<String> rows) {
    final List<({double amount, int score, int lineIdx})> candidates =
        <({double amount, int score, int lineIdx})>[];
    final List<bool> skipped = <bool>[
      for (final String row in rows)
        _excludeTotalLineRegex.hasMatch(row) || _isVatRow(row),
    ];

    for (int i = 0; i < rows.length; i++) {
      if (skipped[i]) continue;
      final String label = _label(rows[i]);

      final bool isStrong = _strongTotalRegex.hasMatch(label);
      final bool isMedium = !isStrong && _mediumTotalRegex.hasMatch(label);
      final bool isPayment =
          !isStrong && !isMedium && _paymentMethodRegex.hasMatch(label);
      if (!isStrong && !isMedium && !isPayment) continue;

      final int baseScore = isStrong ? 120 : (isMedium ? 95 : 70);
      // Favor lines in the lower half of the receipt.
      final int posBonus = (i >= rows.length * 0.45) ? 10 : 0;
      List<double> amounts = _extractMoneyAmountsFromLine(rows[i]);
      if (amounts.isEmpty) {
        // Small print can lose the decimal point: `Totale EURO 25 81`.
        final RegExpMatch? split = RegExp(r'(?<![\d.,/:\-])(\d{1,4}) (\d{2})$')
            .firstMatch(rows[i].trim());
        final double? value =
            split == null ? null : _parseMoneyToken('${split[1]}.${split[2]}');
        if (value != null) amounts = <double>[value];
      }
      if (amounts.isNotEmpty) {
        // On a TOTAL line, the rightmost monetary token is typically the final amount paid.
        candidates.add((
          amount: amounts.last,
          score: baseScore + posBonus,
          lineIdx: i,
        ));
      } else if (i + 1 < rows.length &&
          !skipped[i + 1] &&
          !_cashRegex.hasMatch(rows[i + 1])) {
        // TOTAL label on one line with the amount printed immediately on the next line.
        final List<double> nextAmounts =
            _extractMoneyAmountsFromLine(rows[i + 1]);
        // Several numbers are the row of a table, not a total by itself.
        if (nextAmounts.length == 1) {
          candidates.add((
            amount: nextAmounts.last,
            score: baseScore + posBonus - 8,
            lineIdx: i + 1,
          ));
        }
      }
    }

    if (candidates.isNotEmpty) {
      // The total is usually printed again as the amount paid: the same number
      // on two rows counts more than any single label.
      int score(({double amount, int score, int lineIdx}) c) =>
          c.score +
          (candidates.any((o) => o.lineIdx != c.lineIdx && o.amount == c.amount)
              ? 40
              : 0);
      candidates.sort((a, b) {
        final int s = score(b).compareTo(score(a));
        if (s != 0) return s;
        // Tie-breaker: prefer lines closer to the bottom of the receipt.
        return b.lineIdx.compareTo(a.lineIdx);
      });
      return candidates.first.amount;
    }

    // Without a readable label the taxable amounts per rate still add up to it.
    final double? fromVat = _totalFromVatTable(rows);
    if (fromVat != null) return fromVat;

    // Fallback: largest two-decimal monetary value in the lower 75% of the receipt.
    double? bestFallback;
    final int startIdx = (rows.length * 0.25).floor();
    for (int i = startIdx; i < rows.length; i++) {
      if (skipped[i]) continue;
      if (_cashRegex.hasMatch(rows[i])) continue;
      final List<double> amounts = _extractMoneyAmountsFromLine(rows[i]);
      for (final double a in amounts) {
        if (bestFallback == null || a > bestFallback) {
          bestFallback = a;
        }
      }
    }
    return bestFallback;
  }

  /// Total from a VAT table whose rows give the rate, the amount with VAT and
  /// the VAT in it (`10.00% 17.65 1.61`). Each row is checked with its own rate
  /// and one that does not add up makes the whole table unusable.
  static double? _totalFromVatTable(List<String> rows) {
    double sum = 0;
    for (final String row in rows) {
      final RegExpMatch? rate =
          RegExp(r'(\d{1,2})(?:[.,]\d{1,2})?\s*%').firstMatch(row);
      if (rate == null || !_vatWordRegex.hasMatch(_label(row))) continue;
      final List<double> amounts = _extractMoneyAmountsFromLine(row);
      if (amounts.length != 2) return null;
      final double percent = double.parse(rate[1]!);
      final double vat = amounts[0] * percent / (100 + percent);
      if ((vat - amounts[1]).abs() > 0.02) return null;
      sum += amounts[0];
    }
    return sum == 0 ? null : double.parse(sum.toStringAsFixed(2));
  }

  // ==================== ISSUE DATE ====================

  static final RegExp _dmyDateRegex = RegExp(
    r'(?<!\d)(\d{1,2})[/.\-](\d{1,2})[/.\-](\d{2,4})(?!\d)',
  );

  static final RegExp _ymdDateRegex = RegExp(
    r'(?<!\d)(20\d{2})[/.\-](\d{1,2})[/.\-](\d{1,2})(?!\d)',
  );

  static const Map<String, int> _monthNames = <String, int>{
    'GEN': 1, 'JAN': 1, 'ENE': 1,
    'FEB': 2,
    'MAR': 3,
    'APR': 4, 'ABR': 4,
    'MAG': 5, 'MAY': 5,
    'GIU': 6, 'JUN': 6,
    'LUG': 7, 'JUL': 7,
    'AGO': 8, 'AUG': 8,
    'SET': 9, 'SEP': 9,
    'OTT': 10, 'OCT': 10,
    'NOV': 11,
    'DIC': 12, 'DEC': 12,
  };

  static final RegExp _textMonthDateRegex = RegExp(
    r'(?<!\d)(\d{1,2})\s+([A-Za-z]{3,9})\.?\s+(20\d{2}|\d{2})(?!\d)',
    caseSensitive: false,
  );

  /// Fixes a year with a single misread digit (`2826` for `2026`), only when it
  /// can be this year or the previous one.
  static int _repairYear(int year) {
    final int current = DateTime.now().year;
    if (year < 1000 || (year >= 2000 && year <= current + 1)) return year;
    for (final int candidate in <int>[current, current - 1]) {
      final String a = '$year';
      final String b = '$candidate';
      int different = 0;
      for (int i = 0; i < 4; i++) {
        if (a[i] != b[i]) different++;
      }
      if (different == 1) return candidate;
    }
    return year;
  }

  static DateTime? _buildValidDate(int year, int month, int day) {
    final int y = year < 100 ? (2000 + year) : _repairYear(year);
    final int maxYear = DateTime.now().year + 1;
    if (y < 2000 || y > maxYear || month < 1 || month > 12 || day < 1 || day > 31) {
      return null;
    }
    final DateTime d = DateTime(y, month, day);
    if (d.year != y || d.month != month || d.day != day) return null;
    return d;
  }

  static ({DateTime? date, int? lineIndex}) _extractDate(List<String> rows) {
    final List<({DateTime date, int score, int lineIdx})> matches =
        <({DateTime date, int score, int lineIdx})>[];

    for (int i = 0; i < rows.length; i++) {
      // Digits often read as letters: `2e26`, `2O26`, `i5-12-2026`.
      final String line = rows[i]
          .replaceAll(RegExp(r'(?<=\d)[eEoO](?=\d)'), '0')
          .replaceAll(RegExp(r'(?<![A-Za-z0-9])[iIl|](?=\d[/.\-]\d)'), '1');
      final bool hasDateCue = RegExp(
        r'\b(DATA|DATE|FECHA|EMESSO|ORA|ORE)\b',
        caseSensitive: false,
      ).hasMatch(line);
      final bool hasTimeOnSameLine =
          RegExp(r'\b\d{1,2}:\d{2}\b').hasMatch(line);
      final int bonus = (hasDateCue ? 30 : 0) + (hasTimeOnSameLine ? 25 : 0);

      for (final RegExpMatch m in _ymdDateRegex.allMatches(line)) {
        final DateTime? d = _buildValidDate(
          int.parse(m.group(1)!),
          int.parse(m.group(2)!),
          int.parse(m.group(3)!),
        );
        if (d != null) {
          matches.add((date: d, score: 80 + bonus, lineIdx: i));
        }
      }

      for (final RegExpMatch m in _dmyDateRegex.allMatches(line)) {
        final int a = int.parse(m.group(1)!);
        final int b = int.parse(m.group(2)!);
        final int c = int.parse(m.group(3)!);
        // Prefer European DD/MM/YYYY interpretation when valid.
        final DateTime? d = _buildValidDate(c, b, a) ?? _buildValidDate(c, a, b);
        if (d != null) {
          matches.add((date: d, score: 85 + bonus, lineIdx: i));
        }
      }

      for (final RegExpMatch m in _textMonthDateRegex.allMatches(line)) {
        final int day = int.parse(m.group(1)!);
        final String monKey = m.group(2)!.substring(0, 3).toUpperCase();
        final int? month = _monthNames[monKey];
        final int year = int.parse(m.group(3)!);
        if (month != null) {
          final DateTime? d = _buildValidDate(year, month, day);
          if (d != null) {
            matches.add((date: d, score: 75 + bonus, lineIdx: i));
          }
        }
      }
    }

    if (matches.isEmpty) return (date: null, lineIndex: null);
    matches.sort((a, b) => b.score.compareTo(a.score));
    return (date: matches.first.date, lineIndex: matches.first.lineIdx);
  }

  // ==================== ISSUE TIME ====================

  static final RegExp _timeRegex = RegExp(
    r'(?<!\d)([01]?\d|2[0-3]):([0-5]\d)(?::[0-5]\d)?(?!\d)',
  );

  static String? _extractTime(List<String> rows, {int? nearLineIndex}) {
    final List<({String time, int score})> candidates =
        <({String time, int score})>[];

    for (int i = 0; i < rows.length; i++) {
      final String line = rows[i];
      for (final RegExpMatch m in _timeRegex.allMatches(line)) {
        final int hh = int.parse(m.group(1)!);
        final int mm = int.parse(m.group(2)!);
        final String formatted =
            '${hh.toString().padLeft(2, '0')}:${mm.toString().padLeft(2, '0')}';

        int score = 50;
        if (nearLineIndex != null) {
          final int dist = (i - nearLineIndex).abs();
          if (dist == 0) score += 45;
          if (dist == 1) score += 25;
        }
        if (RegExp(r'\b(ORA|ORE|TIME|HORA)\b', caseSensitive: false)
            .hasMatch(line)) {
          score += 20;
        }
        candidates.add((time: formatted, score: score));
      }
    }

    if (candidates.isEmpty) return null;
    candidates.sort((a, b) => b.score.compareTo(a.score));
    return candidates.first.time;
  }

  // ==================== MERCHANT NAME ====================

  static final RegExp _merchantNoiseRegex = RegExp(
    r'(DOCUMENTO\s+COMMERCIALE|DI\s+VENDITA|PRESTAZIONE|SCONTRINO|RICEVUTA|FATTURA|NON\s+FISCALE|'
    r'P\.?\s*IVA|PARTITA\s+IVA|CODICE\s+FISCALE|C\.?\s*F\.?\s*:?|'
    r'\bTEL\.?\b|\bFAX\b|WWW\.|HTTP|@|OPERATORE|CASSA\s+\d|REGISTRATORE|'
    r'DESCRIZIONE|PREZZO|QUANTIT|IMPORTO|TOTALE|SUBTOTALE|DATA\s|ORA\s|'
    r'BENVENUT|GRAZIE|ARRIVEDERCI)',
    caseSensitive: false,
  );

  static final RegExp _addressLineRegex = RegExp(
    r'^(VIA|VIALE|PIAZZA|P\.ZZA|CORSO|C\.SO|STRADA|LARGO|VICOLO|LOC\.|LOCALIT|'
    r'FRAZ\.|S\.S\.|SP\s?\d|CALLE|AV\.|AVENIDA|STREET|ROAD|AVE\.)\b',
    caseSensitive: false,
  );

  static String? _extractMerchant(List<String> rows) {
    final int scanLimit = math.min(rows.length, math.max(5, (rows.length * 0.32).ceil()));
    for (int i = 0; i < scanLimit; i++) {
      final String raw = rows[i].trim();
      // The shop is printed above this heading: past it there are only products.
      if (i > 1 &&
          RegExp('DOCUMENTOCOMM|DIVENDITA|PRESTAZIONE')
              .hasMatch(_label(raw).replaceAll(' ', ''))) {
        return null;
      }
      if (raw.length < 2 || raw.length > 52) continue;
      if (_merchantNoiseRegex.hasMatch(raw)) continue;
      if (_addressLineRegex.hasMatch(raw)) continue;
      // Skip postal code + city lines (e.g. "20121 MILANO (MI)").
      if (RegExp(r'^\d{5}\s+[A-Za-z]').hasMatch(raw)) continue;
      // Skip predominantly numeric or symbol-only lines.
      final int letters = RegExp(r'[A-Za-zÀ-ÖØ-öø-ÿ]').allMatches(raw).length;
      if (letters < 2) continue;
      if (letters / raw.length < 0.38) continue;
      // Skip lines containing monetary prices.
      if (_moneyTokenRegex.hasMatch(raw)) continue;

      return _cleanMerchantName(raw);
    }
    return null;
  }

  static String _cleanMerchantName(String raw) {
    final String collapsed = raw
        .replaceAll(RegExp(r'^[\s*#\-_=]+|[\s*#\-_=]+$'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (collapsed.isEmpty) return raw;
    // Convert ALL-CAPS merchant headers longer than 4 chars into clean Title Case.
    if (collapsed.length > 4 && collapsed == collapsed.toUpperCase()) {
      const Set<String> keepUpper = <String>{
        'SRL',
        'S.R.L.',
        'S.R.L',
        'SPA',
        'S.P.A.',
        'S.P.A',
        'SNC',
        'S.N.C.',
        'SAS',
        'S.A.S.',
        'LTD',
        'INC',
        'GMBH',
      };
      return collapsed.split(' ').map((String word) {
        if (word.length <= 2 || keepUpper.contains(word)) return word;
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      }).join(' ');
    }
    return collapsed;
  }
}
