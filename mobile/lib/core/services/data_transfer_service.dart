import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import '../../l10n/app_localizations.dart';
import '../models/finance_models.dart';
import '../state/finance_controller.dart';
import '../utils/amount_input_formatter.dart';
import '../utils/payday_cycle.dart';
import 'import/mini_zip.dart';

enum ExportRangePreset { last30, last60, last365, all, custom }

enum ExportFileFormat { csv, xlsx }

/// Pure-Dart service (zero external dependencies) for exporting financial
/// transactions in **CSV (UTF-8 with BOM)** and **Excel (`.xlsx` OOXML)**.
class DataTransferService {
  DataTransferService._();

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

    return MiniZip.encode(<String, Uint8List>{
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
}
