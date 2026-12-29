import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/services/data_transfer_service.dart';
import 'package:diamond_aevum/core/services/import/import_plan.dart';
import 'package:diamond_aevum/core/services/import/import_reader.dart';
import 'package:diamond_aevum/core/services/import/import_words.dart';
import 'package:diamond_aevum/core/services/import/mini_zip.dart';
import 'package:diamond_aevum/core/services/import/table_reader.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const ImportContext _euro = ImportContext(
  currencyCode: 'EUR',
  currencySymbol: '€',
  knownCurrencies: <String>{'EUR', '€', 'USD', r'$', 'RON', 'GBP', '£'},
  decimals: 2,
);

Uint8List _utf8(String text) => Uint8List.fromList(utf8.encode(text));

/// One line per movement: "2024-01-31 -12.50 category | note".
List<String> _lines(ImportReading r) => <String>[
      for (final ImportEntry e in r.entries)
        '${e.date.toIso8601String().substring(0, 10)} '
            '${e.income == null ? '?' : e.income! ? '+' : '-'}'
            '${e.amount.toStringAsFixed(2)} ${e.category} | ${e.note}'
            '${e.foreignCurrency == null ? '' : ' [${e.foreignCurrency}]'}',
    ];

ImportReading _read(String text) {
  final ImportSource s = ImportReader.analyze(TableReader.read(_utf8(text)));
  expect(s.isUsable, isTrue, reason: 'columns: ${s.columns}');
  return ImportReader.read(s, _euro);
}

Future<FinanceController> _finance() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final FinanceController f = FinanceController();
  await f.load();
  return f;
}

Uint8List _xlsx(Map<String, List<List<Object>>> sheets) {
  String cell(Object v, String ref) => v is num
      ? '<c r="$ref" s="1"><v>$v</v></c>'
      : '<c r="$ref" t="inlineStr"><is><t>$v</t></is></c>';
  final List<String> names = sheets.keys.toList();
  return MiniZip.encode(<String, Uint8List>{
    'xl/workbook.xml': _utf8(
      '<workbook><sheets>'
      '${<String>[for (int i = 0; i < names.length; i++) '<sheet name="${names[i]}" sheetId="${i + 1}" r:id="rId${i + 1}"/>'].join()}'
      '</sheets></workbook>',
    ),
    'xl/_rels/workbook.xml.rels': _utf8(
      '<Relationships>'
      '${<String>[for (int i = 0; i < names.length; i++) '<Relationship Id="rId${i + 1}" Target="worksheets/sheet${i + 1}.xml"/>'].join()}'
      '</Relationships>',
    ),
    for (int i = 0; i < names.length; i++)
      'xl/worksheets/sheet${i + 1}.xml': _utf8(
        '<worksheet><sheetData>'
        '${<String>[for (int r = 0; r < sheets[names[i]]!.length; r++) '<row r="${r + 1}">${<String>[for (int c = 0; c < sheets[names[i]]![r].length; c++) cell(sheets[names[i]]![r][c], '${String.fromCharCode(65 + c)}${r + 1}')].join()}</row>'].join()}'
        '</sheetData></worksheet>',
      ),
  });
}

void main() {
  group('files of other apps', () {
    test('Monefy: semicolons, decimal comma, converted amount', () {
      expect(
        _lines(_read(
          'date;account;category;amount;currency;converted amount;currency;description\n'
          '03/02/2024;Contanti;Cibo;-12,50;EUR;-12,50;EUR;pane\n'
          '25/02/2024;Carta;Stipendio;1.850,00;EUR;1.850,00;EUR;\n'
          '26/02/2024;Carta;Viaggi;-10,00;USD;-9,20;EUR;museo\n',
        )),
        <String>[
          '2024-02-03 -12.50 Cibo | pane',
          '2024-02-25 +1850.00 Stipendio | ',
          '2024-02-26 -9.20 Viaggi | museo',
        ],
      );
    });

    test('1Money: type column and transfers', () {
      final ImportReading r = _read(
        '"DATE","TYPE","FROM ACCOUNT","TO ACCOUNT / TO CATEGORY","AMOUNT","CURRENCY","AMOUNT 2","CURRENCY 2","TAGS","NOTES"\n'
        '"02/13/24","Expense","Card","Groceries","45.90","EUR","45.90","EUR","","weekly"\n'
        '"02/14/24","Transfer","Card","Cash","100","EUR","100","EUR","",""\n'
        '"02/28/24","Income","Card","Salary","2,100.00","EUR","2,100.00","EUR","",""\n',
      );
      expect(_lines(r), <String>[
        '2024-02-13 -45.90 Groceries | weekly',
        '2024-02-28 +2100.00 Salary | ',
      ]);
      expect(r.transfers, 1);
      expect(r.monthFirst, isTrue);
    });

    test('YNAB: money in and out, symbols in the amounts', () {
      expect(
        _lines(_read(
          '"Account","Flag","Date","Payee","Category Group/Category","Category Group","Category","Memo","Outflow","Inflow","Cleared"\n'
          '"Bank","","15.01.2024","Lidl","Needs: Groceries","Needs","Groceries","",32,10€,0,00€,"Cleared"\n'
              .replaceAll('32,10€,0,00€', '"32,10€","0,00€"'),
        )),
        <String>['2024-01-15 -32.10 Groceries | Lidl'],
      );
    });

    test('Revolut: states and fees', () {
      final ImportReading r = _read(
        'Type,Product,Started Date,Completed Date,Description,Amount,Fee,Currency,State,Balance\n'
        'CARD_PAYMENT,Current,2024-03-01 10:00:00,2024-03-02 09:00:00,Bar Roma,-4.50,0.00,EUR,COMPLETED,95.50\n'
        'ATM,Current,2024-03-03 10:00:00,2024-03-03 10:00:00,Cash,-50.00,1.00,EUR,COMPLETED,44.50\n'
        'CARD_PAYMENT,Current,2024-03-04 10:00:00,,Shop,-9.99,0.00,EUR,REVERTED,44.50\n'
        'TOPUP,Current,2024-03-05 10:00:00,2024-03-05 10:00:00,Top-up,20.00,0.00,EUR,COMPLETED,64.50\n',
      );
      expect(_lines(r), <String>[
        '2024-03-02 -4.50  | Bar Roma',
        '2024-03-03 -51.00  | Cash',
        '2024-03-05 +20.00  | Top-up',
      ]);
      expect(r.unfinished, 1);
    });

    test('Spendee and Wallet: type and positive or signed amounts', () {
      expect(
        _lines(_read(
          'Date,Wallet,Type,Category name,Amount,Currency,Note,Labels,Author\n'
          '2024-01-05T10:00:00+00:00,Cash,Expense,Food & Drink,-8.20,EUR,,,\n'
          '2024-01-06T10:00:00+00:00,Cash,Income,Extra Income,50.00,EUR,gift,,\n',
        )),
        <String>[
          '2024-01-05 -8.20 Food & Drink | ',
          '2024-01-06 +50.00 Extra Income | gift',
        ],
      );
    });

    test('Italian bank statement: preamble, debit and credit', () {
      expect(
        _lines(_read(
          'Conto corrente n. 12345;;;;\n'
          'Periodo dal 01/01/2024 al 31/01/2024;;;;\n'
          ';;;;\n'
          'Data contabile;Data valuta;Dare;Avere;Descrizione operazioni\n'
          '05/01/2024;05/01/2024;35,00;;PAGAMENTO POS\n'
          '27/01/2024;27/01/2024;;1.500,00;EMOLUMENTI\n',
        )),
        <String>[
          '2024-01-05 -35.00  | PAGAMENTO POS',
          '2024-01-27 +1500.00  | EMOLUMENTI',
        ],
      );
    });

    test('other languages and month names', () {
      expect(
        _lines(_read(
          'Дата;Категория;Сумма;Комментарий\n'
          '5 января 2024;Продукты;-1 250,40;магазин\n'
          '10 февраля 2024;Зарплата;90 000,00;\n',
        )),
        <String>[
          '2024-01-05 -1250.40 Продукты | магазин',
          '2024-02-10 +90000.00 Зарплата | ',
        ],
      );
      expect(
        _lines(_read(
          'Buchungstag;Verwendungszweck;Betrag\n07.03.24;Miete;-700,00\n28.03.24;Gehalt;2.400,00\n',
        )),
        <String>['2024-03-07 -700.00  | Miete', '2024-03-28 +2400.00  | Gehalt'],
      );
    });

    test('a list with no titles, and foreign currencies', () {
      expect(
        _lines(_read(
          '2024-01-05,pane e latte,-4.20\n2024-01-06,benzina,-50.00\n2024-01-07,rimborso,12.00\n',
        )),
        <String>[
          '2024-01-05 -4.20  | pane e latte',
          '2024-01-06 -50.00  | benzina',
          '2024-01-07 +12.00  | rimborso',
        ],
      );
      expect(
        _lines(_read('Date,Amount,Currency\n2024-01-05,-4.20,RON\n')),
        <String>['2024-01-05 -4.20  |  [RON]'],
      );
    });
  });

  test('Excel: date numbers, sheets per month, other first sheet', () {
    final ImportSource s = ImportReader.analyze(
      TableReader.read(
        _xlsx(<String, List<List<Object>>>{
          'Riepilogo': <List<Object>>[
            <Object>['Totale', 12],
          ],
          'Gennaio': <List<Object>>[
            <Object>['Data', 'Categoria', 'Importo', 'Nota'],
            <Object>[45296, 'Spesa', -12.345, 'a &amp; b'],
          ],
          'Febbraio': <List<Object>>[
            <Object>['Data', 'Categoria', 'Importo', 'Nota'],
            <Object>[45323.5, 'Stipendio', 1500, ''],
          ],
        }),
      ),
    );
    expect(_lines(ImportReader.read(s, _euro)), <String>[
      '2024-01-05 -12.35 Spesa | a & b',
      '2024-02-01 +1500.00 Stipendio | ',
    ]);
  });

  test('Excel: one sheet for income and one for expenses', () {
    final ImportSource s = ImportReader.analyze(
      TableReader.read(
        _xlsx(<String, List<List<Object>>>{
          'Entrate': <List<Object>>[
            <Object>['Data', 'Importo'],
            <Object>['05/01/2024', 100],
          ],
          'Uscite': <List<Object>>[
            <Object>['Data', 'Importo'],
            <Object>['06/01/2024', 20.5],
          ],
        }),
      ),
    );
    expect(_lines(ImportReader.read(s, _euro)), <String>[
      '2024-01-05 +100.00  | ',
      '2024-01-06 -20.50  | ',
    ]);
  });

  test('encodings, HTML disguised as .xls, OpenDocument, ZIP, old Excel', () {
    const String text = 'Data;Importo;Descrizione\n05/01/2024;-3,50;Caffè €\n';
    final List<int> latin = <int>[
      for (final int c in text.runes) c == 0x20AC ? 0x80 : c,
    ];
    final List<int> utf16 = <int>[
      0xFF, 0xFE, //
      for (final int c in text.codeUnits) ...<int>[c & 0xFF, c >> 8],
    ];
    const String html =
        '<html><table><tr><th>Data</th><th>Importo</th><th>Descrizione</th></tr>'
        '<tr><td>05/01/2024</td><td>-3,50</td><td>Caff&#232; &euro;</td></tr></table></html>';
    const String ods =
        '<office:spreadsheet><table:table table:name="F"><table:table-row>'
        '<table:table-cell><text:p>Data</text:p></table:table-cell><table:table-cell><text:p>Importo</text:p></table:table-cell><table:table-cell><text:p>Descrizione</text:p></table:table-cell></table:table-row>'
        '<table:table-row><table:table-cell office:value-type="date" office:date-value="2024-01-05"><text:p>05/01/24</text:p></table:table-cell>'
        '<table:table-cell office:value="-3.5"><text:p>-3,50</text:p></table:table-cell><table:table-cell><text:p>Caffè €</text:p></table:table-cell><table:table-cell table:number-columns-repeated="16000"/></table:table-row></table:table></office:spreadsheet>';
    for (final Uint8List bytes in <Uint8List>[
      Uint8List.fromList(latin),
      Uint8List.fromList(utf16),
      _utf8(html),
      MiniZip.encode(<String, Uint8List>{'content.xml': _utf8(ods)}),
      MiniZip.encode(<String, Uint8List>{'export/mov.csv': _utf8(text)}),
    ]) {
      final ImportSource s = ImportReader.analyze(TableReader.read(bytes));
      expect(
        _lines(ImportReader.read(s, _euro)),
        <String>['2024-01-05 -3.50  | Caffè €'],
      );
    }
    final List<int> cyrillic = <int>[
      for (final int c in 'Дата;Сумма\n05.01.2024;-3,50\n'.runes)
        c >= 0x410 ? c - 0x410 + 0xC0 : c,
    ];
    expect(
      ImportReader.analyze(TableReader.read(Uint8List.fromList(cyrillic)))
          .titles,
      <String>['Дата', 'Сумма'],
    );
    expect(
      () => TableReader.read(
        Uint8List.fromList(<int>[0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1, 0]),
      ),
      throwsA(
        isA<ImportFormatException>()
            .having((ImportFormatException e) => e.code, 'code', 'old_excel'),
      ),
    );
  });

  test('amounts and dates in every format', () {
    double? n(String v, {bool comma = false}) =>
        ImportReader.parseAmount(v, decimalComma: comma);
    expect(n('1.234,56 €'), 1234.56);
    expect(n(r'$1,234.56'), 1234.56);
    expect(n(r'-$5.00'), -5);
    expect(n('(12.50)'), -12.5);
    expect(n('12,50-'), -12.5);
    expect(n('−3'), -3);
    expect(n("1'234.50 CHF"), 1234.5);
    expect(n('1\u202F234,5'), 1234.5);
    expect(n('1.234'), 1234);
    expect(n('1,234'), 1234);
    expect(n('0.125'), 0.125);
    expect(n('1.234.567'), 1234567);
    expect(n('EUR 12'), 12);
    expect(n('abc'), isNull);
    expect(n('A12B34'), isNull);
    DateTime? d(String v) => ImportReader.parseDate(v);
    final DateTime day = DateTime(2024, 1, 5);
    for (final String v in <String>[
      '2024-01-05', '2024/1/5 10:30', '05/01/2024', '5.1.24', '20240105', //
      '45296', '5 gennaio 2024', 'Jan 5, 2024', 'Fri, 5 Jan 2024 10:00',
      '05-janv.-2024', '5 stycznia 2024', '5 Ιανουαρίου 2024', '5 Ocak 2024',
      '5 січня 2024', '5 ianuarie 2024', 'ven 05/01/2024', //
    ]) {
      expect(d(v), day, reason: v);
    }
    expect(d('31/02/2024'), isNull);
    expect(d('pane'), isNull);
  });

  test('categories, duplicates and repeated movements', () async {
    final FinanceController finance = await _finance();
    final ImportReading r = _read(
      'Date,Category,Amount\n'
      '2024-01-05,Groceries,-4.20\n'
      '2024-01-05,Groceries,-4.20\n'
      '2024-01-06,Lebensmittel,-7.00\n'
      '2024-01-07,Apicoltura,-9.00\n'
      '2024-01-08,Shopping,15.00\n',
    );
    final ImportPlan plan = ImportPlan.build(r, finance);
    expect(plan.transactions.length, 5);
    expect(plan.missingCategories, <String>['Apicoltura']);
    await plan.apply(finance);
    final List<String> used = <String>[
      for (final FinanceTransaction t in finance.transactions.reversed)
        finance.categoryById(t.categoryId)!.id.split('_').take(2).join('_'),
    ];
    expect(
      used..sort(),
      <Matcher>[
        equals('exp_groceries'), equals('exp_groceries'),
        equals('exp_groceries'), startsWith('imp_'), equals('inc_refunds'), //
      ],
    );
    final ImportPlan again = ImportPlan.build(r, finance);
    expect(again.transactions, isEmpty);
    expect(again.duplicates, 5);
    expect(
      ImportPlan.build(r, await _finance(), createCategories: false)
          .newCategories,
      isEmpty,
    );
  });

  // Registers of one to four years, about five movements a day.
  for (int years = 1; years <= 4; years++) {
    test('register of $years year(s), CSV and Excel', () async {
      final Random random = Random(years);
      const List<String> categories = <String>[
        'exp_groceries', 'exp_home', 'exp_leisure', 'exp_transport', //
      ];
      final List<FinanceTransaction> all = <FinanceTransaction>[];
      for (int day = 0; day < 365 * years; day++) {
        final DateTime date = DateTime(2022, 1, 1 + day);
        if (date.day == 27) {
          all.add(FinanceTransaction(
            id: 's$day',
            kind: TransactionKind.income,
            categoryId: 'inc_salary',
            amount: 1850.5,
            date: date,
            note: 'Stipendio',
          ));
        }
        for (int i = 0; i < 5; i++) {
          all.add(FinanceTransaction(
            id: 'e$day-$i',
            kind: TransactionKind.expense,
            categoryId: categories[random.nextInt(4)],
            amount: (random.nextInt(9000) + 50) / 100,
            date: date,
            note: 'Spesa n. $i, negozio "Città"',
          ));
        }
      }
      final FinanceController source = await _finance();
      await source.importTransactions(all, const <FinanceCategory>[]);

      for (final Uint8List bytes in <Uint8List>[
        DataTransferService.buildCsvBytes(
          transactions: all,
          finance: source,
          currencySymbol: '€',
        ),
        DataTransferService.buildXlsxBytes(
          transactions: all,
          finance: source,
          currencySymbol: '€',
        ),
      ]) {
        final FinanceController target = await _finance();
        final List<double> progress = <double>[];
        final Stopwatch clock = Stopwatch()..start();
        final ({ImportSource source, ImportReading? reading}) file =
            await ImportReader.open(bytes, _euro, onProgress: progress.add);
        final int reading = clock.elapsedMilliseconds;
        final ImportPlan plan = ImportPlan.build(file.reading!, target);
        await plan.apply(target);
        // ignore: avoid_print
        print('$years y: ${all.length} rows, ${bytes.length ~/ 1024} KB, '
            'read $reading ms, total ${clock.elapsedMilliseconds} ms, '
            '${progress.length} progress steps');
        expect(target.transactions.length, all.length);
        for (final TransactionKind kind in TransactionKind.values) {
          expect(
            plan.total(kind),
            closeTo(
              all
                  .where((FinanceTransaction t) => t.kind == kind)
                  .fold<double>(0, (double s, FinanceTransaction t) => s + t.amount),
              0.01,
            ),
          );
        }
        expect(progress, isNotEmpty);
        for (int i = 1; i < progress.length; i++) {
          expect(progress[i], greaterThanOrEqualTo(progress[i - 1]));
        }
        expect(clock.elapsed, lessThan(const Duration(seconds: 15)));
        // Read back from storage, and imported again: nothing is added.
        final FinanceController reopened = FinanceController();
        await reopened.load();
        expect(reopened.transactions.length, all.length);
        final ImportPlan again = ImportPlan.build(file.reading!, reopened);
        expect(again.transactions, isEmpty);
        expect(again.duplicates, all.length);
      }
    });
  }

  test('no title stands for two fields', () {
    expect(fieldForTitle('Balance'), isNull);
    expect(fieldForTitle('Amount (EUR)')?.field, ImportField.amount);
    expect(fieldForTitle('Data operazione')?.field, ImportField.date);
  });
}
