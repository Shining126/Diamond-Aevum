import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'mini_zip.dart';

/// A sheet, or a whole text file.
class ImportTable {
  ImportTable(this.name, this.rows, {this.date1904 = false});

  final String name;
  final List<List<String>> rows;

  /// Old Excel for Mac counts days from 1904.
  final bool date1904;
}

/// Why a file cannot be read. [code]: `old_excel`, `empty`, `unreadable`.
class ImportFormatException implements Exception {
  const ImportFormatException(this.code);

  final String code;
}

/// Turns CSV, TSV and text files, Excel (`.xlsx`) and OpenDocument sheets, HTML
/// tables saved as `.xls`, or a ZIP holding one of them, into rows of text.
class TableReader {
  TableReader._();

  static List<ImportTable> read(
    Uint8List bytes, {
    void Function(double fraction)? onProgress,
  }) {
    if (bytes.isEmpty) throw const ImportFormatException('empty');
    if (bytes.length > 8 &&
        bytes[0] == 0xD0 &&
        bytes[1] == 0xCF &&
        bytes[2] == 0x11 &&
        bytes[3] == 0xE0) {
      // Excel 97-2003, or a workbook protected by a password.
      throw const ImportFormatException('old_excel');
    }
    if (bytes.length > 4 && bytes[0] == 0x50 && bytes[1] == 0x4B) {
      return _readZip(bytes, onProgress);
    }
    final String text = decodeText(bytes);
    if (text.trim().isEmpty) throw const ImportFormatException('empty');
    if (text.contains('\u0000')) {
      throw const ImportFormatException('unreadable');
    }
    if (RegExp(r'<table\b', caseSensitive: false).hasMatch(text)) {
      return _readHtml(text);
    }
    return <ImportTable>[
      ImportTable('', parseDelimited(text, onProgress: onProgress)),
    ];
  }

  // ==================== TEXT ====================

  static String decodeText(Uint8List b) {
    if (b.length >= 3 && b[0] == 0xEF && b[1] == 0xBB && b[2] == 0xBF) {
      return utf8.decode(Uint8List.sublistView(b, 3), allowMalformed: true);
    }
    if (b.length >= 2 && b[0] == 0xFF && b[1] == 0xFE) return _utf16(b, 2, true);
    if (b.length >= 2 && b[0] == 0xFE && b[1] == 0xFF) {
      return _utf16(b, 2, false);
    }
    // UTF-16 without its mark: one byte out of two is zero.
    final int probe = math.min(b.length, 400);
    int evenZeros = 0;
    int oddZeros = 0;
    for (int i = 0; i < probe; i++) {
      if (b[i] == 0) i.isEven ? evenZeros++ : oddZeros++;
    }
    if (oddZeros > probe * 0.3) return _utf16(b, 0, true);
    if (evenZeros > probe * 0.3) return _utf16(b, 0, false);
    try {
      return utf8.decode(b);
    } on FormatException {
      return _legacy(b);
    }
  }

  static String _utf16(Uint8List b, int start, bool little) {
    final Uint16List units = Uint16List((b.length - start) ~/ 2);
    for (int i = 0; i < units.length; i++) {
      final int x = b[start + i * 2];
      final int y = b[start + i * 2 + 1];
      units[i] = little ? x | (y << 8) : (x << 8) | y;
    }
    return String.fromCharCodes(units);
  }

  static const String _win1252 =
      '€\u0081‚ƒ„…†‡ˆ‰Š‹Œ\u008dŽ\u008f\u0090‘’“”•–—˜™š›œ\u009džŸ';
  static const String _win1251 =
      'ЂЃ‚ѓ„…†‡€‰Љ‹ЊЌЋЏђ‘’“”•–—\u0098™љ›њќћџ\u00a0ЎўЈ¤Ґ¦§Ё©Є«¬\u00ad®Ї°±Ііґµ¶·ё№є»јЅѕї';

  /// Older Windows encodings. Western text has accents here and there, Cyrillic
  /// is made almost only of high bytes.
  static String _legacy(Uint8List b) {
    int high = 0;
    int runs = 0;
    int run = 0;
    for (final int c in b) {
      if (c >= 0xC0) {
        high++;
        run++;
        if (run == 3) runs++;
      } else {
        run = 0;
      }
    }
    final bool cyrillic = high > 0 && runs * 8 > high;
    final StringBuffer out = StringBuffer();
    for (final int c in b) {
      if (c < 0x80) {
        out.writeCharCode(c);
      } else if (cyrillic) {
        c >= 0xC0
            ? out.writeCharCode(0x410 + c - 0xC0)
            : out.write(_win1251[c - 0x80]);
      } else {
        c >= 0xA0 ? out.writeCharCode(c) : out.write(_win1252[c - 0x80]);
      }
    }
    return out.toString();
  }

  static const List<String> _delimiters = <String>[';', '\t', ',', '|'];

  static List<List<String>> parseDelimited(
    String text, {
    void Function(double fraction)? onProgress,
  }) {
    String body = text.startsWith('\uFEFF') ? text.substring(1) : text;
    // Excel's own hint, on the first line.
    final RegExpMatch? hint =
        RegExp(r'^\s*"?sep=(.)"?[^\n\r]*[\n\r]+').firstMatch(body);
    if (hint != null) body = body.substring(hint.end);

    String best = hint?.group(1) ?? ',';
    if (hint == null) {
      double bestScore = -1;
      for (final String d in _delimiters) {
        final List<List<String>> sample = _parse(body, d, maxRows: 40);
        final Map<int, int> widths = <int, int>{};
        for (final List<String> r in sample) {
          widths[r.length] = (widths[r.length] ?? 0) + 1;
        }
        double score = 0;
        widths.forEach((int width, int count) {
          if (width < 2) return;
          final double s =
              count / sample.length * (1 + math.min(width, 12) / 12);
          if (s > score) score = s;
        });
        if (score > bestScore) {
          bestScore = score;
          best = d;
        }
      }
    }
    return _parse(body, best, onProgress: onProgress);
  }

  static List<List<String>> _parse(
    String text,
    String delimiter, {
    int? maxRows,
    void Function(double fraction)? onProgress,
  }) {
    const int quote = 0x22;
    const int cr = 0x0D;
    const int lf = 0x0A;
    final int sep = delimiter.codeUnitAt(0);
    final List<List<String>> rows = <List<String>>[];
    List<String> row = <String>[];
    final StringBuffer cell = StringBuffer();
    bool quoted = false;
    bool wasQuoted = false;

    void endCell() {
      row.add(cell.toString().trim());
      cell.clear();
      wasQuoted = false;
    }

    void endRow() {
      endCell();
      if (row.any((String s) => s.isNotEmpty)) rows.add(row);
      row = <String>[];
    }

    final int length = text.length;
    for (int i = 0; i < length; i++) {
      final int c = text.codeUnitAt(i);
      if (quoted) {
        if (c != quote) {
          cell.writeCharCode(c);
        } else if (i + 1 < length && text.codeUnitAt(i + 1) == quote) {
          cell.writeCharCode(quote);
          i++;
        } else {
          quoted = false;
        }
      } else if (c == quote && !wasQuoted && cell.toString().trim().isEmpty) {
        // Only at the start of a cell: elsewhere it is a normal character.
        cell.clear();
        quoted = true;
        wasQuoted = true;
      } else if (c == sep) {
        endCell();
      } else if (c == lf || c == cr) {
        if (c == cr && i + 1 < length && text.codeUnitAt(i + 1) == lf) i++;
        endRow();
        if (maxRows != null && rows.length >= maxRows) return rows;
        if (onProgress != null && rows.length % 500 == 0) {
          onProgress(i / length);
        }
      } else {
        cell.writeCharCode(c);
      }
    }
    if (cell.isNotEmpty || row.isNotEmpty) endRow();
    return rows;
  }

  // ==================== HTML ====================

  static final RegExp _tag = RegExp('<[^>]*>');

  static List<ImportTable> _readHtml(String text) {
    final RegExp table = RegExp(
      r'<table\b[^>]*>(.*?)</table>',
      dotAll: true,
      caseSensitive: false,
    );
    final RegExp row = RegExp(
      r'<tr\b[^>]*>(.*?)(?=<tr\b|</tr>|$)',
      dotAll: true,
      caseSensitive: false,
    );
    final RegExp cell = RegExp(
      r'<t[dh]\b[^>]*>(.*?)(?=<t[dh]\b|</t[dh]>|$)',
      dotAll: true,
      caseSensitive: false,
    );
    return <ImportTable>[
      for (final RegExpMatch t in table.allMatches(text))
        ImportTable('', <List<String>>[
          for (final RegExpMatch r in row.allMatches(t.group(1)!))
            <String>[
              for (final RegExpMatch c in cell.allMatches(r.group(1)!))
                unescape(c.group(1)!.replaceAll(_tag, ' '))
                    .replaceAll(RegExp(r'\s+'), ' ')
                    .trim(),
            ],
        ]),
    ];
  }

  static final RegExp _entity = RegExp(r'&(#x?[0-9a-fA-F]+|[a-zA-Z]+);');

  static String unescape(String text) {
    if (!text.contains('&')) return text;
    return text.replaceAllMapped(_entity, (Match m) {
      final String e = m.group(1)!;
      if (e.startsWith('#')) {
        final int? code = e[1] == 'x' || e[1] == 'X'
            ? int.tryParse(e.substring(2), radix: 16)
            : int.tryParse(e.substring(1));
        return code == null || code > 0x10FFFF
            ? m.group(0)!
            : String.fromCharCode(code);
      }
      return const <String, String>{
            'amp': '&',
            'lt': '<',
            'gt': '>',
            'quot': '"',
            'apos': "'",
            'nbsp': ' ',
            'euro': '€',
            'pound': '£',
          }[e] ??
          m.group(0)!;
    });
  }

  // ==================== SPREADSHEETS ====================

  static List<ImportTable> _readZip(
    Uint8List bytes,
    void Function(double fraction)? onProgress,
  ) {
    final Map<String, Uint8List> files = MiniZip.decode(bytes);
    if (files.isEmpty) throw const ImportFormatException('unreadable');
    if (files.containsKey('xl/workbook.xml')) {
      return _readXlsx(files, onProgress);
    }
    final Uint8List? ods = files['content.xml'];
    if (ods != null) return _readOds(utf8.decode(ods, allowMalformed: true));

    // Some apps export a ZIP with the CSV inside.
    final List<ImportTable> tables = <ImportTable>[];
    files.forEach((String name, Uint8List content) {
      final bool hidden = name.startsWith('__MACOSX') || name.endsWith('/');
      if (hidden || content.isEmpty) return;
      if (RegExp(r'\.(csv|tsv|txt)$', caseSensitive: false).hasMatch(name)) {
        final String file = name.split('/').last;
        tables.add(
          ImportTable(
            file.substring(0, file.lastIndexOf('.')),
            parseDelimited(decodeText(content)),
          ),
        );
      }
    });
    if (tables.isEmpty) throw const ImportFormatException('unreadable');
    return tables;
  }

  static String? _attribute(String attributes, String name) =>
      RegExp('(?:^|\\s)(?:\\w+:)?$name="([^"]*)"')
          .firstMatch(attributes)
          ?.group(1);

  static final RegExp _richText =
      RegExp(r'<(?:\w+:)?t(?:\s[^>]*)?>(.*?)</(?:\w+:)?t>', dotAll: true);

  static String _joinText(String xml) => unescape(
        _richText
            .allMatches(
              // Pronunciation hints of Asian text are not part of it.
              xml.contains('rPh')
                  ? xml.replaceAll(
                      RegExp(r'<(?:\w+:)?rPh\b.*?</(?:\w+:)?rPh>', dotAll: true),
                      '',
                    )
                  : xml,
            )
            .map((RegExpMatch m) => m.group(1)!)
            .join(),
      );

  static List<ImportTable> _readXlsx(
    Map<String, Uint8List> files,
    void Function(double fraction)? onProgress,
  ) {
    String? xml(String path) {
      final Uint8List? b = files[path];
      return b == null ? null : utf8.decode(b, allowMalformed: true);
    }

    final List<String> shared = <String>[
      for (final RegExpMatch m in RegExp(
        r'<(?:\w+:)?si(?:\s[^>]*)?>(.*?)</(?:\w+:)?si>|<(?:\w+:)?si\s*/>',
        dotAll: true,
      ).allMatches(xml('xl/sharedStrings.xml') ?? ''))
        _joinText(m.group(1) ?? ''),
    ];

    final String workbook = xml('xl/workbook.xml')!;
    final bool date1904 = RegExp(r'date1904="(1|true)"').hasMatch(workbook);
    final Map<String, String> targets = <String, String>{
      for (final RegExpMatch m in RegExp(r'<(?:\w+:)?Relationship\s([^>]*)>')
          .allMatches(xml('xl/_rels/workbook.xml.rels') ?? ''))
        _attribute(m.group(1)!, 'Id') ?? '':
            _attribute(m.group(1)!, 'Target') ?? '',
    };
    final List<({String name, String path})> sheets =
        <({String name, String path})>[
      for (final RegExpMatch m
          in RegExp(r'<(?:\w+:)?sheet\s([^>]*)>').allMatches(workbook))
        (
          name: unescape(_attribute(m.group(1)!, 'name') ?? ''),
          path: () {
            final String t =
                targets[_attribute(m.group(1)!, 'id') ?? ''] ?? '';
            return t.startsWith('/') ? t.substring(1) : 'xl/$t';
          }(),
        ),
    ];
    // Without a usable index, take the sheets as they are.
    if (!sheets.any((({String name, String path}) s) =>
        files.containsKey(s.path))) {
      sheets
        ..clear()
        ..addAll(<({String name, String path})>[
          for (final String path in files.keys)
            if (path.startsWith('xl/worksheets/') && path.endsWith('.xml'))
              (name: '', path: path),
        ]);
    }

    final int total = sheets.fold<int>(
      1,
      (int n, ({String name, String path}) s) =>
          n + (files[s.path]?.length ?? 0),
    );
    int done = 0;
    final List<ImportTable> tables = <ImportTable>[];
    for (final ({String name, String path}) s in sheets) {
      final String? content = xml(s.path);
      if (content == null) continue;
      tables.add(
        ImportTable(
          s.name,
          _readWorksheet(content, shared, (double f) {
            onProgress?.call((done + f * content.length) / total);
          }),
          date1904: date1904,
        ),
      );
      done += content.length;
    }
    return tables;
  }

  static final RegExp _row =
      RegExp(r'<(?:\w+:)?row\b[^>]*?(?:/>|>(.*?)</(?:\w+:)?row>)', dotAll: true);
  static final RegExp _cell = RegExp(
    r'<(?:\w+:)?c(\s[^>]*?)?(?:/>|>(.*?)</(?:\w+:)?c>)',
    dotAll: true,
  );
  static final RegExp _cellRef = RegExp(r'\br="([A-Z]+)\d+"');
  static final RegExp _cellType = RegExp(r'\bt="(\w+)"');
  static final RegExp _cellValue =
      RegExp(r'<(?:\w+:)?v(?:\s[^>]*)?>(.*?)</(?:\w+:)?v>', dotAll: true);

  static List<List<String>> _readWorksheet(
    String xml,
    List<String> shared,
    void Function(double fraction) onProgress,
  ) {
    final List<List<String>> rows = <List<String>>[];
    int seen = 0;
    for (final RegExpMatch r in _row.allMatches(xml)) {
      if (++seen % 500 == 0) onProgress(r.start / xml.length);
      final List<String> row = <String>[];
      for (final RegExpMatch c in _cell.allMatches(r.group(1) ?? '')) {
        final String attributes = c.group(1) ?? '';
        final String body = c.group(2) ?? '';
        final String? ref = _cellRef.firstMatch(attributes)?.group(1);
        int column = row.length;
        if (ref != null) {
          column = 0;
          for (int i = 0; i < ref.length; i++) {
            column = column * 26 + ref.codeUnitAt(i) - 64;
          }
          column--;
        }
        if (column > 400) break;
        while (row.length < column) {
          row.add('');
        }
        final String? type = _cellType.firstMatch(attributes)?.group(1);
        final String raw = _cellValue.firstMatch(body)?.group(1) ?? '';
        final String value = switch (type) {
          's' => () {
              final int i = int.tryParse(raw.trim()) ?? -1;
              return i >= 0 && i < shared.length ? shared[i] : '';
            }(),
          'inlineStr' => _joinText(body),
          'str' => unescape(raw),
          'b' || 'e' => '',
          'd' => raw,
          _ => _number(raw),
        };
        if (column < row.length) {
          row[column] = value.trim();
        } else {
          row.add(value.trim());
        }
      }
      if (row.any((String s) => s.isNotEmpty)) rows.add(row);
    }
    return rows;
  }

  /// Plain digits, with the dot never mistakable for a thousands separator.
  static String _number(String raw) {
    final double? value = double.tryParse(raw.trim());
    if (value == null) return unescape(raw);
    String text = value.toStringAsFixed(6).replaceFirst(RegExp(r'0+$'), '');
    if (text.endsWith('.')) return text.substring(0, text.length - 1);
    if (text.length - text.indexOf('.') == 4) text += '0';
    return text;
  }

  static List<ImportTable> _readOds(String xml) {
    final RegExp table =
        RegExp(r'<table:table\s([^>]*)>(.*?)</table:table>', dotAll: true);
    final RegExp row = RegExp(
      r'<table:table-row\b[^>]*?(?:/>|>(.*?)</table:table-row>)',
      dotAll: true,
    );
    final RegExp cell = RegExp(
      r'<table:(?:covered-)?table-cell\b([^>]*?)(?:/>|>(.*?)</table:(?:covered-)?table-cell>)',
      dotAll: true,
    );
    final RegExp paragraph =
        RegExp(r'<text:p\b[^>]*>(.*?)</text:p>', dotAll: true);
    return <ImportTable>[
      for (final RegExpMatch t in table.allMatches(xml))
        ImportTable(
          unescape(_attribute(t.group(1)!, 'name') ?? ''),
          <List<String>>[
            for (final RegExpMatch r in row.allMatches(t.group(2)!))
              () {
                final List<String> cells = <String>[];
                for (final RegExpMatch c in cell.allMatches(r.group(1) ?? '')) {
                  final String a = c.group(1)!;
                  final String? date = _attribute(a, 'date-value');
                  final String? number = _attribute(a, 'value');
                  final String value = date ??
                      (number != null
                          ? _number(number)
                          : unescape(
                              paragraph
                                  .allMatches(c.group(2) ?? '')
                                  .map((RegExpMatch p) =>
                                      p.group(1)!.replaceAll(_tag, ''))
                                  .join(' '),
                            ));
                  final int repeat = int.tryParse(
                        _attribute(a, 'number-columns-repeated') ?? '',
                      ) ??
                      1;
                  // Sheets are padded with thousands of empty cells.
                  for (int i = 0; i < repeat && cells.length < 400; i++) {
                    cells.add(value.trim());
                  }
                }
                while (cells.isNotEmpty && cells.last.isEmpty) {
                  cells.removeLast();
                }
                return cells;
              }(),
          ]..removeWhere((List<String> r) => r.isEmpty),
        ),
    ];
  }
}
