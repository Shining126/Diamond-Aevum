import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import '../../l10n/app_localizations.dart';
import '../models/finance_models.dart';
import '../state/finance_controller.dart';
import '../utils/amount_input_formatter.dart';
import '../utils/payday_cycle.dart';

enum ExportRangePreset { last30, last60, last365, all, custom }

enum ExportFileFormat { csv, xlsx }

class ImportTransactionsResult {
  const ImportTransactionsResult({
    required this.importedCount,
    required this.skippedCount,
  });

  final int importedCount;
  final int skippedCount;
}

/// Pure-Dart service (zero external dependencies) for exporting and importing
/// financial transactions in **CSV (UTF-8 with BOM)** and **Excel (`.xlsx` OOXML)**.
class DataTransferService {
  DataTransferService._();

  static const int _maxImportBytes = 20 * 1024 * 1024;

  /// Neutralizes leading spreadsheet formula prefixes (`=`, `+`, `-`, `@`, tab, CR)
  /// on free-text export cells so opening exported files in spreadsheet editors is safe.
  static String sanitizeSpreadsheetText(String value) {
    if (value.isEmpty) return value;
    final String first = value[0];
    if (first == '=' ||
        first == '+' ||
        first == '-' ||
        first == '@' ||
        first == '\t' ||
        first == '\r') {
      return "'$value";
    }
    return value;
  }

  /// Restores a single leading quote added by [sanitizeSpreadsheetText] during import.
  static String _restoreSpreadsheetText(String value) {
    if (value.length >= 2 && value.startsWith("'")) {
      final String second = value[1];
      if (second == '=' ||
          second == '+' ||
          second == '-' ||
          second == '@' ||
          second == '\t' ||
          second == '\r') {
        return value.substring(1);
      }
    }
    return value;
  }

  static List<FinanceTransaction> filterTransactions({
    required List<FinanceTransaction> all,
    required ExportRangePreset range,
    DateTime? customStart,
    DateTime? customEnd,
  }) {
    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    DateTime? start;
    DateTime? end;

    switch (range) {
      case ExportRangePreset.last30:
        start = today.subtract(const Duration(days: 29));
        end = today;
      case ExportRangePreset.last60:
        start = today.subtract(const Duration(days: 59));
        end = today;
      case ExportRangePreset.last365:
        start = today.subtract(const Duration(days: 364));
        end = today;
      case ExportRangePreset.all:
        return List<FinanceTransaction>.from(all);
      case ExportRangePreset.custom:
        start = customStart != null ? PaydayCycle.dateOnly(customStart) : null;
        end = customEnd != null ? PaydayCycle.dateOnly(customEnd) : null;
    }

    return all.where((FinanceTransaction t) {
      final DateTime d = PaydayCycle.dateOnly(t.date);
      if (start != null && d.isBefore(start)) return false;
      if (end != null && d.isAfter(end)) return false;
      return true;
    }).toList();
  }

  static List<List<String>> _buildRows({
    required List<FinanceTransaction> transactions,
    required FinanceController finance,
    required String currencySymbol,
    AppLocalizations? l10n,
  }) {
    final List<List<String>> rows = <List<String>>[
      <String>[
        'Date',
        'Type',
        'CategoryId',
        'Category',
        'Amount',
        'Currency',
        'Note',
      ],
    ];

    for (final FinanceTransaction tx in transactions) {
      final FinanceCategory? cat = finance.categoryById(tx.categoryId);
      final String catLabel = l10n != null
          ? (cat?.localizedName(l10n) ?? tx.categoryId)
          : (cat?.name ?? tx.categoryId);
      final String dateStr =
          '${tx.date.year.toString().padLeft(4, '0')}-'
          '${tx.date.month.toString().padLeft(2, '0')}-'
          '${tx.date.day.toString().padLeft(2, '0')}';

      rows.add(<String>[
        dateStr,
        tx.kind == TransactionKind.income ? 'income' : 'expense',
        sanitizeSpreadsheetText(tx.categoryId),
        sanitizeSpreadsheetText(catLabel),
        tx.amount.toStringAsFixed(math.max(2, currencyDecimals)),
        sanitizeSpreadsheetText(currencySymbol),
        sanitizeSpreadsheetText(tx.note),
      ]);
    }
    return rows;
  }

  /// Generates a UTF-8 CSV byte buffer with BOM compatible with Microsoft Excel and Apple Numbers.
  static Uint8List buildCsvBytes({
    required List<FinanceTransaction> transactions,
    required FinanceController finance,
    required String currencySymbol,
    AppLocalizations? l10n,
  }) {
    final List<List<String>> rows = _buildRows(
      transactions: transactions,
      finance: finance,
      currencySymbol: currencySymbol,
      l10n: l10n,
    );

    final StringBuffer sb = StringBuffer();
    for (final List<String> row in rows) {
      sb.writeln(row.map(_escapeCsvCell).join(','));
    }

    final List<int> utf8Bytes = utf8.encode(sb.toString());
    return Uint8List.fromList(<int>[0xEF, 0xBB, 0xBF, ...utf8Bytes]);
  }

  static String _escapeCsvCell(String value) {
    final bool needsQuotes = value.contains(',') ||
        value.contains('"') ||
        value.contains('\n') ||
        value.contains('\r') ||
        value.contains(';');
    if (!needsQuotes) return value;
    return '"${value.replaceAll('"', '""')}"';
  }

  /// Generates a standard Office Open XML (`.xlsx`) workbook (ZIP + XML).
  static Uint8List buildXlsxBytes({
    required List<FinanceTransaction> transactions,
    required FinanceController finance,
    required String currencySymbol,
    AppLocalizations? l10n,
  }) {
    final List<List<String>> rows = _buildRows(
      transactions: transactions,
      finance: finance,
      currencySymbol: currencySymbol,
      l10n: l10n,
    );

    final String sheetXml = _buildWorksheetXml(rows);
    const String contentTypesXml =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
        '</Types>';

    const String rootRelsXml =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
        '</Relationships>';

    const String workbookXml =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
        'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        '<sheets><sheet name="Diamond-Aevum" sheetId="1" r:id="rId1"/></sheets>'
        '</workbook>';

    const String workbookRelsXml =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
        '</Relationships>';

    return _MiniZip.encode(<String, Uint8List>{
      '[Content_Types].xml': Uint8List.fromList(utf8.encode(contentTypesXml)),
      '_rels/.rels': Uint8List.fromList(utf8.encode(rootRelsXml)),
      'xl/workbook.xml': Uint8List.fromList(utf8.encode(workbookXml)),
      'xl/_rels/workbook.xml.rels':
          Uint8List.fromList(utf8.encode(workbookRelsXml)),
      'xl/worksheets/sheet1.xml': Uint8List.fromList(utf8.encode(sheetXml)),
    });
  }

  static String _buildWorksheetXml(List<List<String>> rows) {
    final StringBuffer sb = StringBuffer()
      ..write('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
      ..write(
        '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">',
      )
      ..write('<sheetData>');

    for (int r = 0; r < rows.length; r++) {
      final int rowNum = r + 1;
      sb.write('<row r="$rowNum">');
      final List<String> cols = rows[r];
      for (int c = 0; c < cols.length; c++) {
        final String colRef = '${_colLetter(c)}$rowNum';
        final String cellVal = cols[c];
        // Column 4 (Amount) is stored as a numeric cell in data rows.
        if (r > 0 && c == 4 && double.tryParse(cellVal) != null) {
          sb.write('<c r="$colRef"><v>$cellVal</v></c>');
        } else {
          sb.write(
            '<c r="$colRef" t="inlineStr"><is><t>${_escapeXml(cellVal)}</t></is></c>',
          );
        }
      }
      sb.write('</row>');
    }

    sb.write('</sheetData></worksheet>');
    return sb.toString();
  }

  static String _colLetter(int index) {
    String res = '';
    int n = index;
    while (n >= 0) {
      res = String.fromCharCode(65 + (n % 26)) + res;
      n = (n ~/ 26) - 1;
    }
    return res;
  }

  static String _escapeXml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }

  static String _unescapeXml(String input) {
    return input
        .replaceAll('&apos;', "'")
        .replaceAll('&quot;', '"')
        .replaceAll('&gt;', '>')
        .replaceAll('&lt;', '<')
        .replaceAll('&amp;', '&');
  }

  /// Imports transactions from `.csv` or `.xlsx` byte buffers while skipping exact duplicates.
  static Future<ImportTransactionsResult> importBytes({
    required String fileName,
    required Uint8List bytes,
    required FinanceController finance,
    AppLocalizations? l10n,
  }) async {
    if (bytes.isEmpty || bytes.length > _maxImportBytes) {
      return const ImportTransactionsResult(importedCount: 0, skippedCount: 0);
    }
    final bool isXlsx = fileName.toLowerCase().endsWith('.xlsx') ||
        (bytes.length >= 2 && bytes[0] == 0x50 && bytes[1] == 0x4B);

    final List<List<String>> rows =
        isXlsx ? _parseXlsxRows(bytes) : _parseCsvRows(bytes);

    if (rows.isEmpty) {
      return const ImportTransactionsResult(importedCount: 0, skippedCount: 0);
    }

    // Fast lookup maps for matching categories by ID or localized display name.
    final Map<String, FinanceCategory> byId = <String, FinanceCategory>{
      for (final FinanceCategory c in finance.categories) c.id: c,
    };
    final Map<String, FinanceCategory> byNameLower = <String, FinanceCategory>{
      for (final FinanceCategory c in finance.categories)
        c.name.toLowerCase(): c,
      if (l10n != null)
        for (final FinanceCategory c in finance.categories)
          c.localizedName(l10n).toLowerCase(): c,
    };

    // Fingerprint set of existing transactions to skip exact duplicates on re-import.
    final Set<String> existingSigs = finance.transactions.map((FinanceTransaction t) {
      final String d =
          '${t.date.year}-${t.date.month}-${t.date.day}';
      return '$d|${t.kind.name}|${t.categoryId}|${t.amount.toStringAsFixed(2)}|${t.note.trim()}';
    }).toSet();

    int imported = 0;
    int skipped = 0;

    // Skip optional header row.
    final int startIdx = _looksLikeHeader(rows.first) ? 1 : 0;

    for (int i = startIdx; i < rows.length; i++) {
      final List<String> cols = rows[i];
      if (cols.length < 5) {
        skipped++;
        continue;
      }

      final DateTime? date = _parseDate(cols[0].trim());
      if (date == null) {
        skipped++;
        continue;
      }

      final String rawType = cols[1].trim().toLowerCase();
      final TransactionKind kind = (rawType == 'income' ||
              rawType == 'entrata' ||
              rawType == 'entrate' ||
              rawType == 'ingreso' ||
              rawType == '+')
          ? TransactionKind.income
          : TransactionKind.expense;

      final String rawCatId = _restoreSpreadsheetText(cols[2].trim());
      final String rawCatName = _restoreSpreadsheetText(cols[3].trim());
      final double? amount =
          double.tryParse(cols[4].trim().replaceAll(',', '.'));
      if (amount == null || amount <= 0) {
        skipped++;
        continue;
      }
      final String note =
          cols.length >= 7 ? _restoreSpreadsheetText(cols[6].trim()) : '';

      FinanceCategory? cat =
          byId[rawCatId] ?? byNameLower[rawCatName.toLowerCase()];
      cat ??= finance.categoriesByKind(kind).isNotEmpty
          ? finance.categoriesByKind(kind).last
          : null;
      if (cat == null) {
        skipped++;
        continue;
      }

      final String sig =
          '${date.year}-${date.month}-${date.day}|${kind.name}|${cat.id}|${amount.toStringAsFixed(2)}|$note';
      if (existingSigs.contains(sig)) {
        skipped++;
        continue;
      }

      await finance.addTransaction(
        kind: kind,
        categoryId: cat.id,
        amount: amount,
        date: date,
        note: note,
      );
      existingSigs.add(sig);
      imported++;
    }

    return ImportTransactionsResult(
      importedCount: imported,
      skippedCount: skipped,
    );
  }

  static bool _looksLikeHeader(List<String> firstRow) {
    if (firstRow.isEmpty) return false;
    final String first = firstRow.first.trim().toLowerCase();
    return first == 'date' || first == 'data' || first == 'fecha';
  }

  static DateTime? _parseDate(String raw) {
    final DateTime? iso = DateTime.tryParse(raw);
    if (iso != null) return PaydayCycle.dateOnly(iso);
    // Support dd/MM/yyyy or dd-MM-yyyy formats.
    final RegExp dmy = RegExp(r'^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$');
    final RegExpMatch? m = dmy.firstMatch(raw);
    if (m != null) {
      final int? d = int.tryParse(m.group(1)!);
      final int? mo = int.tryParse(m.group(2)!);
      final int? y = int.tryParse(m.group(3)!);
      if (d != null && mo != null && y != null) {
        return DateTime(y, mo, d);
      }
    }
    return null;
  }

  static List<List<String>> _parseCsvRows(Uint8List bytes) {
    String text = utf8.decode(bytes, allowMalformed: true);
    if (text.startsWith('\uFEFF')) {
      text = text.substring(1);
    }
    if (text.trim().isEmpty) return <List<String>>[];

    final String firstLine = text.split(RegExp(r'\r?\n')).first;
    final String sep =
        ';'.allMatches(firstLine).length > ','.allMatches(firstLine).length
            ? ';'
            : ',';

    final List<List<String>> rows = <List<String>>[];
    List<String> currentRow = <String>[];
    final StringBuffer cell = StringBuffer();
    bool inQuotes = false;

    for (int i = 0; i < text.length; i++) {
      final String ch = text[i];
      if (inQuotes) {
        if (ch == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            cell.write('"');
            i++;
          } else {
            inQuotes = false;
          }
        } else {
          cell.write(ch);
        }
      } else {
        if (ch == '"') {
          inQuotes = true;
        } else if (ch == sep) {
          currentRow.add(cell.toString());
          cell.clear();
        } else if (ch == '\r') {
          // ignore CR
        } else if (ch == '\n') {
          currentRow.add(cell.toString());
          cell.clear();
          if (currentRow.any((String s) => s.trim().isNotEmpty)) {
            rows.add(currentRow);
          }
          currentRow = <String>[];
        } else {
          cell.write(ch);
        }
      }
    }

    if (cell.isNotEmpty || currentRow.isNotEmpty) {
      currentRow.add(cell.toString());
      if (currentRow.any((String s) => s.trim().isNotEmpty)) {
        rows.add(currentRow);
      }
    }
    return rows;
  }

  static List<List<String>> _parseXlsxRows(Uint8List bytes) {
    final Map<String, Uint8List> files = _MiniZip.decode(bytes);
    final Uint8List? sheetBytes = files['xl/worksheets/sheet1.xml'];
    if (sheetBytes == null) return <List<String>>[];

    final List<String> sharedStrings = <String>[];
    final Uint8List? ssBytes = files['xl/sharedStrings.xml'];
    if (ssBytes != null) {
      final String ssXml = utf8.decode(ssBytes, allowMalformed: true);
      final RegExp siRegex = RegExp(r'<si\b[^>]*>(.*?)</si>', dotAll: true);
      final RegExp tRegex = RegExp(r'<t\b[^>]*>(.*?)</t>', dotAll: true);
      for (final RegExpMatch m in siRegex.allMatches(ssXml)) {
        final String inner = m.group(1) ?? '';
        final String joined = tRegex
            .allMatches(inner)
            .map((RegExpMatch tm) => _unescapeXml(tm.group(1) ?? ''))
            .join();
        sharedStrings.add(joined);
      }
    }

    final String sheetXml = utf8.decode(sheetBytes, allowMalformed: true);
    final List<List<String>> rows = <List<String>>[];
    final RegExp rowRegex = RegExp(r'<row\b[^>]*>(.*?)</row>', dotAll: true);
    final RegExp cellRegex = RegExp(
      r'<c\b([^>]*?)(?:/>|>(.*?)</c>)',
      dotAll: true,
    );
    final RegExp refRegex = RegExp(r'r="([A-Z]+)\d+"');
    final RegExp typeRegex = RegExp(r't="([^"]+)"');
    final RegExp vRegex = RegExp(r'<v>(.*?)</v>', dotAll: true);
    final RegExp tRegex = RegExp(r'<t\b[^>]*>(.*?)</t>', dotAll: true);

    for (final RegExpMatch rm in rowRegex.allMatches(sheetXml)) {
      final String rowBody = rm.group(1) ?? '';
      final Map<int, String> colMap = <int, String>{};
      int maxCol = -1;
      int fallbackCol = 0;

      for (final RegExpMatch cm in cellRegex.allMatches(rowBody)) {
        final String attrs = cm.group(1) ?? '';
        final String body = cm.group(2) ?? '';
        final RegExpMatch? refM = refRegex.firstMatch(attrs);
        final int colIdx =
            refM != null ? _colLettersToIndex(refM.group(1)!) : fallbackCol;
        fallbackCol = colIdx + 1;
        if (colIdx > maxCol) maxCol = colIdx;

        final String type = typeRegex.firstMatch(attrs)?.group(1) ?? '';
        String value = '';
        if (type == 's') {
          final int? idx = int.tryParse(vRegex.firstMatch(body)?.group(1) ?? '');
          if (idx != null && idx >= 0 && idx < sharedStrings.length) {
            value = sharedStrings[idx];
          }
        } else if (type == 'inlineStr') {
          value = tRegex
              .allMatches(body)
              .map((RegExpMatch tm) => _unescapeXml(tm.group(1) ?? ''))
              .join();
        } else {
          value = _unescapeXml(vRegex.firstMatch(body)?.group(1) ?? '');
        }
        colMap[colIdx] = value;
      }

      if (maxCol >= 0) {
        rows.add(
          List<String>.generate(maxCol + 1, (int i) => colMap[i] ?? ''),
        );
      }
    }
    return rows;
  }

  static int _colLettersToIndex(String letters) {
    int result = 0;
    for (int i = 0; i < letters.length; i++) {
      result = result * 26 + (letters.codeUnitAt(i) - 64);
    }
    return result - 1;
  }
}

/// Minimal pure-Dart ZIP encoder/decoder (STORE + raw DEFLATE via `dart:io`)
/// used to read and write `.xlsx` workbooks with strict size bounds.
class _MiniZip {
  static const int _maxEntries = 128;
  static const int _maxTotalUncompressedBytes = 32 * 1024 * 1024;
  static final List<int> _crcTable = _makeCrcTable();

  static List<int> _makeCrcTable() {
    final List<int> table = List<int>.filled(256, 0);
    for (int n = 0; n < 256; n++) {
      int c = n;
      for (int k = 0; k < 8; k++) {
        c = (c & 1) != 0 ? (0xEDB88320 ^ (c >>> 1)) : (c >>> 1);
      }
      table[n] = c;
    }
    return table;
  }

  static int _crc32(Uint8List data) {
    int c = 0xFFFFFFFF;
    for (int i = 0; i < data.length; i++) {
      c = _crcTable[(c ^ data[i]) & 0xFF] ^ (c >>> 8);
    }
    return (c ^ 0xFFFFFFFF) & 0xFFFFFFFF;
  }

  static Uint8List encode(Map<String, Uint8List> files) {
    final BytesBuilder out = BytesBuilder();
    final BytesBuilder central = BytesBuilder();
    int entryCount = 0;

    for (final MapEntry<String, Uint8List> entry in files.entries) {
      final List<int> nameBytes = utf8.encode(entry.key);
      final Uint8List raw = entry.value;
      final Uint8List compressed =
          Uint8List.fromList(ZLibEncoder(raw: true).convert(raw));
      final int crc = _crc32(raw);
      final int localOffset = out.length;

      // Local file header
      final ByteData lh = ByteData(30);
      lh.setUint32(0, 0x04034B50, Endian.little);
      lh.setUint16(4, 20, Endian.little);
      lh.setUint16(6, 0, Endian.little);
      lh.setUint16(8, 8, Endian.little); // DEFLATE
      lh.setUint16(10, 0, Endian.little);
      lh.setUint16(12, 0, Endian.little);
      lh.setUint32(14, crc, Endian.little);
      lh.setUint32(18, compressed.length, Endian.little);
      lh.setUint32(22, raw.length, Endian.little);
      lh.setUint16(26, nameBytes.length, Endian.little);
      lh.setUint16(28, 0, Endian.little);
      out.add(lh.buffer.asUint8List());
      out.add(nameBytes);
      out.add(compressed);

      // Central directory header
      final ByteData ch = ByteData(46);
      ch.setUint32(0, 0x02014B50, Endian.little);
      ch.setUint16(4, 20, Endian.little);
      ch.setUint16(6, 20, Endian.little);
      ch.setUint16(8, 0, Endian.little);
      ch.setUint16(10, 8, Endian.little);
      ch.setUint16(12, 0, Endian.little);
      ch.setUint16(14, 0, Endian.little);
      ch.setUint32(16, crc, Endian.little);
      ch.setUint32(20, compressed.length, Endian.little);
      ch.setUint32(24, raw.length, Endian.little);
      ch.setUint16(28, nameBytes.length, Endian.little);
      ch.setUint16(30, 0, Endian.little);
      ch.setUint16(32, 0, Endian.little);
      ch.setUint16(34, 0, Endian.little);
      ch.setUint16(36, 0, Endian.little);
      ch.setUint32(38, 0, Endian.little);
      ch.setUint32(42, localOffset, Endian.little);
      central.add(ch.buffer.asUint8List());
      central.add(nameBytes);
      entryCount++;
    }

    final int cdOffset = out.length;
    final Uint8List cdBytes = central.toBytes();
    out.add(cdBytes);

    final ByteData eocd = ByteData(22);
    eocd.setUint32(0, 0x06054B50, Endian.little);
    eocd.setUint16(4, 0, Endian.little);
    eocd.setUint16(6, 0, Endian.little);
    eocd.setUint16(8, entryCount, Endian.little);
    eocd.setUint16(10, entryCount, Endian.little);
    eocd.setUint32(12, cdBytes.length, Endian.little);
    eocd.setUint32(16, cdOffset, Endian.little);
    eocd.setUint16(20, 0, Endian.little);
    out.add(eocd.buffer.asUint8List());

    return out.toBytes();
  }

  static Map<String, Uint8List> decode(Uint8List zipBytes) {
    final Map<String, Uint8List> result = <String, Uint8List>{};
    if (zipBytes.length < 22) return result;
    final ByteData bd = ByteData.sublistView(zipBytes);

    // Locate End of Central Directory signature (0x06054B50).
    int eocdPos = -1;
    final int minPos =
        zipBytes.length - 65557 > 0 ? zipBytes.length - 65557 : 0;
    for (int i = zipBytes.length - 22; i >= minPos; i--) {
      if (bd.getUint32(i, Endian.little) == 0x06054B50) {
        eocdPos = i;
        break;
      }
    }
    if (eocdPos < 0) return result;

    final int totalEntries = bd.getUint16(eocdPos + 10, Endian.little);
    if (totalEntries > _maxEntries) return result;
    int offset = bd.getUint32(eocdPos + 16, Endian.little);
    int totalUncompressed = 0;

    for (int e = 0; e < totalEntries; e++) {
      if (offset + 46 > zipBytes.length) break;
      if (bd.getUint32(offset, Endian.little) != 0x02014B50) break;

      final int method = bd.getUint16(offset + 10, Endian.little);
      final int compSize = bd.getUint32(offset + 20, Endian.little);
      final int uncompSize = bd.getUint32(offset + 24, Endian.little);
      final int nameLen = bd.getUint16(offset + 28, Endian.little);
      final int extraLen = bd.getUint16(offset + 30, Endian.little);
      final int commentLen = bd.getUint16(offset + 32, Endian.little);
      final int localOffset = bd.getUint32(offset + 42, Endian.little);
      if (offset + 46 + nameLen > zipBytes.length) break;

      final String name = utf8.decode(
        zipBytes.sublist(offset + 46, offset + 46 + nameLen),
        allowMalformed: true,
      );
      offset += 46 + nameLen + extraLen + commentLen;

      // Ignore unsafe archive entry paths and oversized declared entries.
      if (name.contains('..') || name.startsWith('/') || name.startsWith('\\')) {
        continue;
      }
      if (uncompSize > _maxTotalUncompressedBytes) {
        return <String, Uint8List>{};
      }

      if (localOffset + 30 > zipBytes.length) continue;
      final int lNameLen = bd.getUint16(localOffset + 26, Endian.little);
      final int lExtraLen = bd.getUint16(localOffset + 28, Endian.little);
      final int dataStart = localOffset + 30 + lNameLen + lExtraLen;
      if (dataStart + compSize > zipBytes.length) continue;

      final Uint8List compBytes =
          zipBytes.sublist(dataStart, dataStart + compSize);
      if (method == 0) {
        totalUncompressed += compBytes.length;
        if (totalUncompressed > _maxTotalUncompressedBytes) {
          return <String, Uint8List>{};
        }
        result[name] = compBytes;
      } else if (method == 8) {
        try {
          final List<int> inflated = ZLibDecoder(raw: true).convert(compBytes);
          totalUncompressed += inflated.length;
          if (totalUncompressed > _maxTotalUncompressedBytes) {
            return <String, Uint8List>{};
          }
          result[name] = Uint8List.fromList(inflated);
        } catch (_) {}
      }
    }
    return result;
  }
}
