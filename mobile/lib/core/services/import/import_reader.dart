import 'dart:async';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/date_symbols.dart';

import '../../utils/plain_text.dart';
import 'import_words.dart';
import 'table_reader.dart';

/// The rows of a file, and the column where each piece of information is.
class ImportSource {
  const ImportSource({
    required this.titles,
    required this.rows,
    required this.columns,
    required this.date1904,
  });

  /// One per column; empty when the file has no titles.
  final List<String> titles;
  final List<List<String>> rows;
  final Map<ImportField, int> columns;
  final bool date1904;

  bool get isUsable =>
      columns.containsKey(ImportField.date) &&
      (columns.containsKey(ImportField.amount) ||
          columns.containsKey(ImportField.income) ||
          columns.containsKey(ImportField.expense));

  ImportSource withColumn(ImportField field, int? column) {
    final Map<ImportField, int> next = Map<ImportField, int>.of(columns)
      ..removeWhere((ImportField _, int c) => c == column)
      ..remove(field);
    if (column != null) next[field] = column;
    return ImportSource(
      titles: titles,
      rows: rows,
      columns: next,
      date1904: date1904,
    );
  }
}

/// A movement read from a file, before it is matched with the user's data.
class ImportEntry {
  const ImportEntry({
    required this.date,
    required this.income,
    required this.amount,
    required this.category,
    required this.categoryId,
    required this.note,
    required this.foreignCurrency,
  });

  final DateTime date;

  /// `null` when the file does not say it.
  final bool? income;
  final double amount;
  final String category;
  final String categoryId;
  final String note;

  /// The currency, when it is not the one of the app.
  final String? foreignCurrency;
}

class ImportReading {
  const ImportReading({
    required this.entries,
    required this.unreadable,
    required this.transfers,
    required this.unfinished,
    required this.monthFirst,
    required this.dateOrderUncertain,
  });

  final List<ImportEntry> entries;

  /// Rows without a valid date or amount.
  final int unreadable;

  /// Money moved between the user's own accounts.
  final int transfers;

  /// Pending, refused or cancelled movements.
  final int unfinished;

  /// How dates such as 03/04 were read.
  final bool monthFirst;

  /// Every date could be read both ways.
  final bool dateOrderUncertain;
}

/// What the reader needs to know about the app.
class ImportContext {
  const ImportContext({
    required this.currencyCode,
    required this.currencySymbol,
    required this.knownCurrencies,
    required this.decimals,
  });

  final String currencyCode;
  final String currencySymbol;

  /// Codes and symbols, uppercase.
  final Set<String> knownCurrencies;
  final int decimals;
}

/// Understands registers made by other apps, by banks or by hand: which row has
/// the titles, what each column holds, how dates and amounts are written.
/// Everything heavy runs outside the interface thread.
class ImportReader {
  ImportReader._();

  static Future<({ImportSource source, ImportReading? reading})> open(
    Uint8List bytes,
    ImportContext context, {
    required void Function(double fraction) onProgress,
  }) =>
      _run(onProgress, _openJob, (bytes, context));

  static Future<ImportReading> interpret(
    ImportSource source,
    ImportContext context, {
    bool? monthFirst,
    required void Function(double fraction) onProgress,
  }) =>
      _run(onProgress, _interpretJob, (source, context, monthFirst));

  static Future<R> _run<T, R>(
    void Function(double fraction) onProgress,
    R Function(T argument, void Function(double) report) job,
    T argument,
  ) async {
    final ReceivePort port = ReceivePort();
    final StreamSubscription<Object?> updates =
        port.listen((Object? f) => onProgress(f! as double));
    try {
      return await _isolate(job, argument, port.sendPort);
    } finally {
      await updates.cancel();
      port.close();
    }
  }

  // Apart, so the closure sent to the isolate holds nothing else.
  static Future<R> _isolate<T, R>(
    R Function(T argument, void Function(double) report) job,
    T argument,
    SendPort port,
  ) =>
      Isolate.run(() => job(argument, port.send));

  static ({ImportSource source, ImportReading? reading}) _openJob(
    (Uint8List, ImportContext) argument,
    void Function(double) report,
  ) {
    final ImportSource source = analyze(
      TableReader.read(
        argument.$1,
        onProgress: (double f) => report(f * 0.5),
      ),
    );
    return (
      source: source,
      reading: source.isUsable
          ? read(
              source,
              argument.$2,
              onProgress: (double f) => report(0.5 + f * 0.5),
            )
          : null,
    );
  }

  static ImportReading _interpretJob(
    (ImportSource, ImportContext, bool?) argument,
    void Function(double) report,
  ) =>
      read(
        argument.$1,
        argument.$2,
        monthFirst: argument.$3,
        onProgress: report,
      );

  // ==================== STRUCTURE ====================

  static ImportSource analyze(List<ImportTable> tables) {
    final List<(ImportTable, _Header)> usable = <(ImportTable, _Header)>[
      for (final ImportTable t in tables)
        if (t.rows.isNotEmpty) (t, _findHeader(t.rows)),
    ];
    if (usable.isEmpty) throw const ImportFormatException('empty');

    int size((ImportTable, _Header) t) => t.$1.rows.length - t.$2.firstRow;
    final List<(ImportTable, _Header)> ranked =
        List<(ImportTable, _Header)>.of(usable)
          ..sort(((ImportTable, _Header) a, (ImportTable, _Header) b) {
            final int byFields =
                (b.$2.complete ? 1 : 0).compareTo(a.$2.complete ? 1 : 0);
            return byFields != 0 ? byFields : size(b).compareTo(size(a));
          });
    final (ImportTable main, _Header header) = ranked.first;

    // Registers often have one sheet per month, or one for each kind.
    final String layout = header.titles.map(importKey).join('|');
    final List<ImportTable> parts = <ImportTable>[];
    final List<_Header> headers = <_Header>[];
    for (final (ImportTable t, _Header h) in usable) {
      final bool same = identical(t, main) ||
          (header.titles.isNotEmpty &&
              h.titles.map(importKey).join('|') == layout);
      if (same) {
        parts.add(t);
        headers.add(h);
      }
    }
    final bool kindInName = !header.columns.containsKey(ImportField.type) &&
        parts.any((ImportTable t) => _sheetKind(t.name) != null);

    final int width = <int>[
      header.titles.length,
      for (int i = 0; i < parts.length; i++)
        for (final List<String> r in parts[i].rows.skip(headers[i].firstRow))
          r.length,
    ].reduce(math.max);
    final List<List<String>> rows = <List<String>>[
      for (int i = 0; i < parts.length; i++)
        for (final List<String> r in parts[i].rows.skip(headers[i].firstRow))
          kindInName
              ? <String>[
                  ...r,
                  for (int c = r.length; c < width; c++) '',
                  parts[i].name,
                ]
              : r,
    ];
    final Map<ImportField, int> columns =
        Map<ImportField, int>.of(header.columns);
    if (kindInName) columns[ImportField.type] = width;
    _completeByContent(rows, width, header.titles, columns, main.date1904);

    return ImportSource(
      titles: <String>[
        for (int c = 0; c < width; c++)
          c < header.titles.length ? header.titles[c] : '',
        if (kindInName) '',
      ],
      rows: rows,
      columns: columns,
      date1904: main.date1904,
    );
  }

  static ImportWord? _sheetKind(String name) {
    final ImportWord? w = importWord(name);
    return w == ImportWord.transfer ? null : w;
  }

  /// The row with the titles is the one where most of them are recognised;
  /// banks often write a few lines about the account before it.
  static _Header _findHeader(List<List<String>> rows) {
    _Header best = const _Header(<String>[], <ImportField, int>{}, 0);
    int bestScore = 1;
    for (int i = 0; i < math.min(rows.length, 60); i++) {
      final Map<ImportField, int> columns = _columnsFromTitles(rows[i]);
      int score = columns.length * 2;
      if (columns.containsKey(ImportField.date)) score += 2;
      if (columns.containsKey(ImportField.amount)) score += 2;
      if (columns.length >= 2 && score > bestScore) {
        bestScore = score;
        best = _Header(rows[i], columns, i + 1);
      }
    }
    return best;
  }

  static Map<ImportField, int> _columnsFromTitles(List<String> titles) {
    final Map<ImportField, int> found = <ImportField, int>{};
    final Map<ImportField, bool> sure = <ImportField, bool>{};
    // Where several columns fit, the first in this list is the best one.
    const List<String> preferred = <String>[
      'completed date', 'data di completamento', 'fecha de finalizacion', //
      'date de fin', 'abschlussdatum', 'transaction date', 'category',
      'categoria', 'to account to category', 'to category', 'description',
      'descrizione', 'descripcion', 'amount', 'importo', 'importe', //
    ];
    int rank(String title) {
      final int i = preferred.indexOf(importKey(title));
      return i < 0 ? preferred.length : i;
    }

    for (int c = 0; c < titles.length; c++) {
      if (titles[c].isEmpty || _looksLikeValue(titles[c])) continue;
      final ({ImportField field, bool certain})? match =
          fieldForTitle(titles[c]);
      if (match == null) continue;
      ImportField field = match.field;
      if (field == ImportField.currency && found.containsKey(field)) {
        if (found.containsKey(ImportField.convertedAmount)) {
          field = ImportField.convertedCurrency;
        }
      }
      final int? current = found[field];
      final bool better = current == null ||
          (match.certain && !sure[field]!) ||
          (match.certain == sure[field]! &&
              rank(titles[c]) < rank(titles[current]));
      if (better) {
        // A second free text is worth keeping next to the first.
        if (current != null &&
            field == ImportField.note &&
            !found.containsKey(ImportField.payee)) {
          found[ImportField.payee] = current;
          sure[ImportField.payee] = false;
        }
        found[field] = c;
        sure[field] = match.certain;
      } else if (field == ImportField.note &&
          !found.containsKey(ImportField.payee)) {
        found[ImportField.payee] = c;
        sure[ImportField.payee] = false;
      }
    }
    return found;
  }

  static bool _looksLikeValue(String text) =>
      parseAmount(text, decimalComma: false) != null ||
      _DateReader(false).parse(text, monthFirst: false) != null;

  /// Fills in what the titles did not tell by looking at the values.
  static void _completeByContent(
    List<List<String>> rows,
    int width,
    List<String> titles,
    Map<ImportField, int> columns,
    bool date1904,
  ) {
    final int step = math.max(1, rows.length ~/ 200);
    final List<List<String>> sample = <List<String>>[
      for (int i = 0; i < rows.length; i += step) rows[i],
    ];
    final _DateReader dates = _DateReader(date1904);

    double share(int c, bool Function(String value) test) {
      int filled = 0;
      int matching = 0;
      for (final List<String> r in sample) {
        if (c >= r.length || r[c].isEmpty) continue;
        filled++;
        if (test(r[c])) matching++;
      }
      return filled < sample.length * 0.3 ? 0 : matching / filled;
    }

    bool isDate(String v) =>
        dates.parse(v, monthFirst: false) != null ||
        dates.parse(v, monthFirst: true) != null;
    // Written as a date, not a number that could be one.
    bool isClearDate(String v) => v.contains(RegExp(r'[-/.\s]')) && isDate(v);
    bool isAmount(String v) =>
        !isClearDate(v) && parseAmount(v, decimalComma: false) != null;

    final int? date = columns[ImportField.date];
    if (date != null && share(date, isDate) < 0.5) {
      columns.remove(ImportField.date);
    }
    final int? amount = columns[ImportField.amount];
    if (amount != null && share(amount, isAmount) < 0.5) {
      columns.remove(ImportField.amount);
    }
    Iterable<int> free() => Iterable<int>.generate(width)
        .where((int c) => !columns.containsValue(c));

    if (!columns.containsKey(ImportField.date)) {
      double best = 0.6;
      for (final int c in free()) {
        final double s = share(c, isClearDate);
        if (s > best) {
          best = s;
          columns[ImportField.date] = c;
        }
      }
    }
    if (!columns.containsKey(ImportField.amount) &&
        !columns.containsKey(ImportField.income) &&
        !columns.containsKey(ImportField.expense)) {
      double best = 0.6;
      for (final int c in free()) {
        final String title = c < titles.length ? titles[c] : '';
        // A title that says "balance" or "id" is not an amount.
        if (title.isNotEmpty && _otherTitle(title)) continue;
        // Amounts have decimals or a sign more often than codes do.
        final double s = share(c, isAmount) +
            share(c, (String v) => v.contains(RegExp(r'[-−(]|[.,]\d')));
        if (s > best) {
          best = s;
          columns[ImportField.amount] = c;
        }
      }
    }
    if (!columns.containsKey(ImportField.type)) {
      for (final int c in free()) {
        if (share(c, (String v) => importWord(v) != null) > 0.8) {
          columns[ImportField.type] = c;
          break;
        }
      }
    }
    if (titles.isEmpty && !columns.containsKey(ImportField.note)) {
      // Free text: the column with the most different values.
      int most = 0;
      for (final int c in free()) {
        if (share(c, (String v) => !isAmount(v) && !isDate(v)) < 0.8) continue;
        final int different = <String>{
          for (final List<String> r in sample)
            if (c < r.length) r[c],
        }.length;
        if (different > most) {
          most = different;
          columns[ImportField.note] = c;
        }
      }
    }
  }

  static bool _otherTitle(String title) => RegExp(
        r'(balance|saldo|solde|kontostand|sold$|остаток|баланс|залишок|bakiye|υπολοιπο|\bid\b|iban|numero|number|nummer|account|conto|cuenta|compte|konto)',
      ).hasMatch(importKey(title));

  // ==================== VALUES ====================

  static ImportReading read(
    ImportSource source,
    ImportContext context, {
    bool? monthFirst,
    void Function(double fraction)? onProgress,
  }) {
    final Map<ImportField, int> columns = source.columns;
    String cell(List<String> row, ImportField field) {
      final int? c = columns[field];
      return c == null || c >= row.length ? '' : row[c];
    }

    final _DateReader dates = _DateReader(source.date1904);
    final ({bool monthFirst, bool uncertain}) order =
        dates.order(source.rows.map((List<String> r) {
      return cell(r, ImportField.date);
    }));
    final bool useMonthFirst = monthFirst ?? order.monthFirst;

    final Map<ImportField, bool> comma = <ImportField, bool>{
      for (final ImportField f in const <ImportField>[
        ImportField.amount,
        ImportField.income,
        ImportField.expense,
        ImportField.convertedAmount,
        ImportField.fee,
      ])
        if (columns.containsKey(f))
          f: _usesDecimalComma(source.rows.map((List<String> r) => cell(r, f))),
    };
    double? money(List<String> row, ImportField field) => columns
            .containsKey(field)
        ? parseAmount(cell(row, field), decimalComma: comma[field]!)
        : null;

    // Whether the sign or the type tells money in from money out.
    bool anyNegative = false;
    int known = 0;
    int typed = 0;
    for (final List<String> r in source.rows) {
      if (!anyNegative && (money(r, ImportField.amount) ?? 0) < 0) {
        anyNegative = true;
      }
      final String type = cell(r, ImportField.type);
      if (type.isEmpty) continue;
      typed++;
      final ImportWord? w = importWord(type);
      if (w == ImportWord.income || w == ImportWord.expense) known++;
    }
    // Banks also have a "type" column, with card payments, top-ups and so on.
    final bool typeTellsKind = typed > 0 && known >= typed * 0.4;

    final double scale =
        math.pow(10, math.max(2, context.decimals)).toDouble();
    final List<ImportEntry> entries = <ImportEntry>[];
    int unreadable = 0;
    int transfers = 0;
    int unfinished = 0;

    for (int i = 0; i < source.rows.length; i++) {
      if (onProgress != null && i % 500 == 0) {
        onProgress(i / source.rows.length);
      }
      final List<String> row = source.rows[i];
      final String state = plainText(cell(row, ImportField.state)).trim();
      if (state.isNotEmpty && unfinishedState.hasMatch(state)) {
        unfinished++;
        continue;
      }
      final DateTime? date = dates.parse(
        cell(row, ImportField.date),
        monthFirst: useMonthFirst,
      );
      if (date == null) {
        unreadable++;
        continue;
      }

      final String category = _text(cell(row, ImportField.category));
      final ImportWord? word =
          typeTellsKind ? importWord(cell(row, ImportField.type)) : null;
      if (word == ImportWord.transfer ||
          cell(row, ImportField.toAccount).isNotEmpty ||
          importWord(category) == ImportWord.transfer) {
        transfers++;
        continue;
      }

      final String currency = cell(row, ImportField.currency);
      bool foreign = _isForeign(currency, context);
      double? value = money(row, ImportField.amount);
      final double? converted = money(row, ImportField.convertedAmount);
      if (foreign && converted != null && converted != 0) {
        value = value != null && value < 0 ? -converted.abs() : converted;
        foreign =
            _isForeign(cell(row, ImportField.convertedCurrency), context);
      }

      bool? income;
      if (value == null || value == 0) {
        final double into = (money(row, ImportField.income) ?? 0).abs();
        final double out = (money(row, ImportField.expense) ?? 0).abs();
        if (into == 0 && out == 0) {
          unreadable++;
          continue;
        }
        value = into - out;
        income = value > 0;
      } else if (word != null) {
        income = word == ImportWord.income;
      } else if (anyNegative) {
        income = value > 0;
      }

      final double fee = (money(row, ImportField.fee) ?? 0).abs();
      final double amount =
          ((value.abs() + (income ?? false ? -fee : fee)) * scale)
                  .roundToDouble() /
              scale;
      if (amount <= 0 || amount > 1e13) {
        unreadable++;
        continue;
      }

      final List<String> notes = <String>[];
      for (final ImportField f in const <ImportField>[
        ImportField.payee,
        ImportField.note,
        ImportField.subcategory,
      ]) {
        final String text = _text(cell(row, f));
        if (text.isEmpty || notes.contains(text)) continue;
        if (f == ImportField.subcategory && notes.isNotEmpty) continue;
        notes.add(text);
      }
      final String note = notes.join(' · ');
      entries.add(
        ImportEntry(
          date: date,
          income: income,
          amount: amount,
          category: category,
          categoryId: _text(cell(row, ImportField.categoryId)),
          note: note.length > 240 ? note.substring(0, 240) : note,
          foreignCurrency: foreign ? currency.toUpperCase() : null,
        ),
      );
    }

    return ImportReading(
      entries: entries,
      unreadable: unreadable,
      transfers: transfers,
      unfinished: unfinished,
      monthFirst: useMonthFirst,
      dateOrderUncertain: order.uncertain,
    );
  }

  /// One line, without the quote added to protect from formulas on export.
  static String _text(String raw) {
    final String text = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    return text.length > 1 && text[0] == "'" && '=+-@'.contains(text[1])
        ? text.substring(1)
        : text;
  }

  static bool _isForeign(String raw, ImportContext context) {
    final String c = raw.trim().toUpperCase();
    if (c.isEmpty ||
        c == context.currencyCode ||
        c == context.currencySymbol.toUpperCase()) {
      return false;
    }
    return context.knownCurrencies.contains(c);
  }

  static final RegExp _digits = RegExp(r'\d');

  /// Whether the decimals of a column follow a comma. "1,234" alone does not
  /// tell: another value such as "12,50" does.
  static bool _usesDecimalComma(Iterable<String> values) {
    int commas = 0;
    int dots = 0;
    for (final String v in values) {
      final int comma = v.lastIndexOf(',');
      final int dot = v.lastIndexOf('.');
      if (comma < 0 && dot < 0) continue;
      final int last = math.max(comma, dot);
      final int decimals = _digits.allMatches(v.substring(last)).length;
      final bool both = comma >= 0 && dot >= 0;
      final bool single = v.indexOf(v[last]) == last;
      final bool clear = both || (single && decimals != 3) ||
          (single && RegExp(r'^[^\d]*0[.,]').hasMatch(v));
      if (!clear) continue;
      last == comma ? commas++ : dots++;
    }
    return commas > dots;
  }

  static final RegExp _noise =
      RegExp(r"[\s\u00A0\u202F\u2009'’`]|[\p{L}\p{Sc}]\.?", unicode: true);
  static final RegExp _plainNumber = RegExp(r'^\d[\d.,]*$|^[.,]\d+$');

  /// "1.234,56 €", "$ 1,234.56", "(12.50)", "12,50-", "−3" and so on.
  static double? parseAmount(String raw, {required bool decimalComma}) {
    if (raw.isEmpty || raw.length > 40 || !raw.contains(_digits)) return null;
    // Letters are allowed as a currency, not in the middle of a code.
    if (RegExp(r'\d\p{L}+\d|\p{L}{6,}', unicode: true).hasMatch(raw)) {
      return null;
    }
    String text = raw.replaceAll(_noise, '');
    bool negative = false;
    if (text.startsWith('(') && text.endsWith(')')) {
      negative = true;
      text = text.substring(1, text.length - 1);
    }
    if (text.startsWith(RegExp('[-−–]'))) {
      negative = true;
      text = text.substring(1);
    } else if (text.endsWith('-') || text.endsWith('−')) {
      negative = true;
      text = text.substring(0, text.length - 1);
    } else if (text.startsWith('+')) {
      text = text.substring(1);
    }
    if (!_plainNumber.hasMatch(text)) return null;

    final int comma = text.lastIndexOf(',');
    final int dot = text.lastIndexOf('.');
    String? decimal;
    if (comma >= 0 && dot >= 0) {
      decimal = comma > dot ? ',' : '.';
    } else if (comma >= 0 || dot >= 0) {
      final String mark = comma >= 0 ? ',' : '.';
      final int at = math.max(comma, dot);
      final bool repeated = text.indexOf(mark) != at;
      final bool threeDigits = text.length - at == 4 && !text.startsWith('0');
      if (!repeated && (!threeDigits || (mark == ',') == decimalComma)) {
        decimal = mark;
      }
      // "1.234" with no other clue is one thousand two hundred thirty-four.
      if (!repeated && threeDigits && mark == '.' && !decimalComma) {
        decimal = null;
      }
    }
    if (decimal != null) {
      final int at = text.lastIndexOf(decimal);
      text = '${text.substring(0, at).replaceAll(RegExp('[.,]'), '')}'
          '.${text.substring(at + 1)}';
    } else {
      text = text.replaceAll(RegExp('[.,]'), '');
    }
    final double? value = double.tryParse(text.startsWith('.') ? '0$text' : text);
    return value == null ? null : (negative ? -value : value);
  }

  /// Exposed for tests.
  static DateTime? parseDate(String raw, {bool monthFirst = false}) =>
      _DateReader(false).parse(raw, monthFirst: monthFirst);
}

class _Header {
  const _Header(this.titles, this.columns, this.firstRow);

  final List<String> titles;
  final Map<ImportField, int> columns;

  /// Where the data starts.
  final int firstRow;

  bool get complete =>
      columns.containsKey(ImportField.date) &&
      (columns.containsKey(ImportField.amount) ||
          columns.containsKey(ImportField.income) ||
          columns.containsKey(ImportField.expense));
}

class _DateReader {
  _DateReader(this.date1904);

  final bool date1904;
  final Map<(String, bool), DateTime?> _seen = <(String, bool), DateTime?>{};

  static final RegExp _number = RegExp(r'^\d+([.,]\d+)?$');
  static final RegExp _yearFirst =
      RegExp(r'^(\d{4})\s?[-/.年]\s?(\d{1,2})\s?[-/.月]\s?(\d{1,2})');
  static final RegExp _yearLast = RegExp(
    r'^(?:\p{L}+\.?,?\s+)?(\d{1,2})\s?[-/.]\s?(\d{1,2})\s?[-/.]\s?(\d{4}|\d{2})(?!\d)',
    unicode: true,
  );
  static final RegExp _token = RegExp(r'\d+|\p{L}+', unicode: true);

  /// Names and abbreviations of months in the languages of the app.
  static final Map<String, int> _months = () {
    final Map<String, int> out = <String, int>{};
    dateTimeSymbolMap().forEach((dynamic locale, dynamic value) {
      if (!const <String>{
        'it', 'en', 'es', 'fr', 'de', 'ro', 'ru', 'pt', 'nl', 'pl', 'uk', //
        'tr', 'el',
      }.contains(locale)) {
        return;
      }
      final DateSymbols s = value as DateSymbols;
      for (final List<String> names in <List<String>>[
        s.MONTHS,
        s.STANDALONEMONTHS,
        s.SHORTMONTHS,
        s.STANDALONESHORTMONTHS,
      ]) {
        for (int i = 0; i < 12; i++) {
          final String key = plainText(names[i]).replaceAll('.', '').trim();
          if (key.length > 1) out.putIfAbsent(key, () => i + 1);
        }
      }
    });
    return out;
  }();

  DateTime? parse(String raw, {required bool monthFirst}) {
    if (raw.isEmpty || raw.length > 60) return null;
    return _seen.putIfAbsent(
      (raw, monthFirst),
      () => _parse(raw.trim(), monthFirst),
    );
  }

  DateTime? _parse(String text, bool monthFirst) {
    if (_number.hasMatch(text)) return _fromNumber(text);
    RegExpMatch? m = _yearFirst.firstMatch(text);
    if (m != null) {
      return _day(_int(m, 1), _int(m, 2), _int(m, 3));
    }
    m = _yearLast.firstMatch(text);
    if (m != null) {
      int year = _int(m, 3);
      if (year < 100) year += 2000;
      return monthFirst
          ? _day(year, _int(m, 1), _int(m, 2))
          : _day(year, _int(m, 2), _int(m, 1));
    }

    // "5 gennaio 2024", "Mon, Jan 5, 2024", "5-Jan-24".
    int? month;
    final List<String> numbers = <String>[];
    for (final RegExpMatch t in _token.allMatches(plainText(text)).take(6)) {
      final String token = t.group(0)!;
      if (int.tryParse(token) != null) {
        if (numbers.length < 2) numbers.add(token);
      } else {
        month ??= _months[token];
      }
    }
    if (month == null || numbers.length < 2) return null;
    final bool yearFirst = numbers.first.length == 4;
    int year = int.parse(yearFirst ? numbers.first : numbers[1]);
    if (year < 100) year += 2000;
    return _day(year, month, int.parse(yearFirst ? numbers[1] : numbers.first));
  }

  static int _int(RegExpMatch m, int group) => int.parse(m.group(group)!);

  static DateTime? _day(int year, int month, int day) {
    if (year < 1970 || year > 2100 || month < 1 || month > 12 || day < 1) {
      return null;
    }
    final DateTime d = DateTime(year, month, day);
    return d.month == month ? d : null;
  }

  /// Days counted by Excel, compact dates (20240131) and Unix times.
  DateTime? _fromNumber(String text) {
    final double value = double.parse(text.replaceFirst(',', '.'));
    if (text.length == 8 && !text.contains(RegExp('[.,]'))) {
      return _day(
            int.parse(text.substring(0, 4)),
            int.parse(text.substring(4, 6)),
            int.parse(text.substring(6)),
          ) ??
          _day(
            int.parse(text.substring(4)),
            int.parse(text.substring(2, 4)),
            int.parse(text.substring(0, 2)),
          );
    }
    if (value >= 20000 && value < 75000) {
      return DateTime(1899, 12, 30 + value.floor() + (date1904 ? 1462 : 0));
    }
    if (value >= 1e9 && value < 4.2e9) {
      final DateTime d =
          DateTime.fromMillisecondsSinceEpoch((value * 1000).round());
      return DateTime(d.year, d.month, d.day);
    }
    if (value >= 1e12 && value < 4.2e12) {
      final DateTime d = DateTime.fromMillisecondsSinceEpoch(value.round());
      return DateTime(d.year, d.month, d.day);
    }
    return null;
  }

  /// Day or month first? A number above 12 tells. Otherwise registers are
  /// mostly in order, and do not reach far into the future.
  ({bool monthFirst, bool uncertain}) order(Iterable<String> values) {
    final List<(int, int, int)> both = <(int, int, int)>[];
    int dayFirst = 0;
    int monthFirst = 0;
    for (final String v in values) {
      final RegExpMatch? m = _yearLast.firstMatch(v);
      if (m == null) continue;
      final int a = _int(m, 1);
      final int b = _int(m, 2);
      if (a > 12) dayFirst++;
      if (b > 12) monthFirst++;
      final int y = _int(m, 3);
      both.add((a, b, y < 100 ? y + 2000 : y));
    }
    if (dayFirst != monthFirst) {
      return (monthFirst: monthFirst > dayFirst, uncertain: false);
    }
    if (both.every(((int, int, int) d) => d.$1 == d.$2)) {
      return (monthFirst: false, uncertain: false);
    }
    double disorder(bool month) {
      final DateTime limit = DateTime.now().add(const Duration(days: 2));
      int up = 0;
      int down = 0;
      int future = 0;
      int previous = -1;
      for (final (int a, int b, int y) in both) {
        final int key = y * 372 + (month ? a * 31 + b : b * 31 + a);
        if (DateTime(y, month ? a : b, month ? b : a).isAfter(limit)) future++;
        if (previous >= 0 && key > previous) up++;
        if (previous >= 0 && key < previous) down++;
        previous = key;
      }
      return math.min(up, down) + future * 2.0;
    }

    return (monthFirst: disorder(true) < disorder(false), uncertain: true);
  }
}
