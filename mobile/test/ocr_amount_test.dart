import 'package:diamond_aevum/core/services/gemini_receipt_service.dart';
import 'package:diamond_aevum/core/services/ocr_receipt_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Rows as ML Kit really returned them for sample receipts.
void main() {
  double? amount(List<String> rows) =>
      OcrReceiptService.parseVisualRows(rows).amount;

  test('a space or a letter inside the total does not hide it', () {
    expect(
      amount(<String>[
        'OSSO BUCO 10% 7,60',
        'TOTALE COMPLESSIVO EUR 19, 39',
        'di cui IVA 1,76',
        'cONTANTE 20,00',
        'RESTO 0,61',
      ]),
      19.39,
    );
    expect(
      amount(<String>[
        'TOTALE COMPLESSIVO EUR 11O, 20',
        'di cui IVA 17,01',
        'PAGAMENTO ELETTRONICO 110, 20',
      ]),
      110.20,
    );
    expect(amount(<String>['TOTALE EUR 1.437 ,99', 'di cui IVA 130,73']), 1437.99);
  });

  test('an unreadable total is not replaced by the VAT or the cash given', () {
    expect(
      amount(<String>[
        'TOTALE COMPLESSIVO EUR',
        'di cui IVA 17,01',
        'PAGAMENTO ELETTRONICO 110,20',
      ]),
      110.20,
    );
    expect(
      amount(<String>['CAFFE 1,20', 'TOTALE COMPLESSIVO', 'CONTANTE 5,00']),
      isNot(5.00),
    );
  });

  test('a total on its own row is still paired with its label', () {
    expect(amount(<String>['TOTALE COMPLESSIVO', '16,60', 'di cui IVA 1,92']), 16.60);
  });

  group('small print with a VAT table under the total', () {
    // Copied from a real receipt.
    const List<String> receipt = <String>[
      '#DT Trans.:114 CASSA01',
      'Qta Prodotti IVA TOTALE',
      '1 McMenu L Crispy Bacon 10% 9.60',
      '1 COCA ZERO 0,5L 22% 0.01',
      'Sconto: -2.27',
      '1 McMenu L Crispy Bacon 10% 9.60',
      '1 Tote Bag 22% 2.33',
      '1 Sundae Fiordilatte 10% 1.75',
      'OUT Totale EURO 25.81',
      'Pagamento Carta di Credito 25.81',
      'Importo pagato 25.81',
      'IVA% TOTALE IVA',
      'INCL. IVA: 10.00% 17.65 1.61',
      'INCL. IVA: 22.00% 8.16 1.48',
      '27/12/2026 19:35 DOC.N: 2685-0114',
    ];
    List<String> with_(Map<String, String> changes) => <String>[
          for (final String row in receipt) changes[row] ?? row,
        ];

    test('read well', () => expect(amount(receipt), 25.81));

    test('labels misread', () {
      expect(
        amount(with_(<String, String>{
          'OUT Totale EURO 25.81': 'OUT T0ta1e EUR0 25.81',
          'Pagamento Carta di Credito 25.81': 'Paganento Carta di Cred 25.81',
          'Importo pagato 25.81': 'Importo pagato',
        })),
        25.81,
      );
    });

    test('one amount misread, the other two agree', () {
      expect(
        amount(with_(<String, String>{'Importo pagato 25.81': 'Importo pagato 26.81'})),
        25.81,
      );
    });

    test('no total readable: the VAT table adds up to it', () {
      final Map<String, String> none = <String, String>{
        'OUT Totale EURO 25.81': 'OUT Totale EURO',
        'Pagamento Carta di Credito 25.81': 'Pagamento Carta di Credito',
        'Importo pagato 25.81': 'Importo pagato',
      };
      expect(amount(with_(none)), 25.81);
      // A misread table is not trusted, and its VAT is never the answer.
      final double? wrong = amount(with_(<String, String>{
        ...none,
        'INCL. IVA: 22.00% 8.16 1.48': 'INCL. IVA: 22.00% 6.16 1.48',
      }));
      expect(wrong, isNot(anyOf(1.61, 1.48, 23.81)));
    });
  });

  test('VAT rows are told from totals that include VAT', () {
    expect(amount(<String>['TOTALE IVA INCLUSA 12,50', 'TOTALE IVA 2,25']), 12.50);
    expect(amount(<String>['TOTALE EUR 12,50 IVA INCL.', 'IVA 22% 2,25']), 12.50);
  });

  test('a single misread digit in the year is repaired, others are not', () {
    DateTime? date(String row) {
      final ReceiptScanData data =
          OcrReceiptService.parseVisualRows(<String>[row]);
      return data.date;
    }

    final int year = DateTime.now().year;
    final String y = '$year';
    final DateTime expected = DateTime(year, 12, 17);
    expect(date('17-12-$y 15:31'), expected);
    expect(date('17-12-${y[0]}8${y.substring(2)} 15:31'), expected);
    expect(date('17-12-${y[0]}e${y.substring(2)} 15:31'), expected);
    expect(date('i7-12-$y 15:51'), expected);
    expect(date('17-12-8888 15:31'), isNull);
  });
}
