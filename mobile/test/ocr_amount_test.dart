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
