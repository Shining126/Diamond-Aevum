import 'package:diamond_aevum/core/services/gemini_receipt_service.dart';
import 'package:diamond_aevum/core/services/native_file_service.dart';
import 'package:diamond_aevum/core/services/ocr_receipt_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// What ML Kit read from the photo of a real receipt in small print, mistakes
/// included: left, top, right, bottom and text of each piece.
const List<(double, double, double, double, String)> _pieces =
    <(double, double, double, double, String)>[
  (0.3867, 0.2165, 0.5769, 0.2280, 'Via Castlina 1583/1bi'),
  (0.4373, 0.2265, 0.5378, 0.2350, '00133 ROMA'),
  (0.3067, 0.2430, 0.6631, 0.2600, 'DOCUMENTO COMMERCIALE'),
  (0.2987, 0.2845, 0.4062, 0.2945, 'ia Prudotti'),
  (0.3227, 0.2935, 0.5173, 0.3025, '1 MMeru CCispy Bacon'),
  (0.3351, 0.3010, 0.4738, 0.3130, '1Cispy Mcbacon'),
  (0.3173, 0.3315, 0.3742, 0.3390, 'Sconto:'),
  (0.3351, 0.3105, 0.4702, 0.3215, '1 COCA ZERO 0,5L'),
  (0.3858, 0.2605, 0.5911, 0.2685, 'di vendi ta o prestazi one'),
  (0.3422, 0.3205, 0.4622, 0.3310, '1 Patate Grandi'),
  (0.4204, 0.1930, 0.4676, 0.2090, '309'),
  (0.3876, 0.2765, 0.5067, 0.2875, '#DT Tr ans 114'),
  (0.3244, 0.3390, 0.5191, 0.3495, '1 McMenu L Crispy Bac on'),
  (0.3351, 0.3490, 0.4756, 0.3585, '1 Crispy McBacon'),
  (0.3227, 0.3790, 0.3769, 0.3865, 'Sconto:'),
  (0.3440, 0.3590, 0.4729, 0.3685, '1 C0CA ZERO 0,5L'),
  (0.3369, 0.3695, 0.4640, 0.3775, '1 Patate Grandi'),
  (0.3200, 0.3865, 0.4036, 0.3960, '1 Tote Bag'),
  (0.3191, 0.4055, 0.3760, 0.4135, 'Sconto:'),
  (0.3191, 0.3965, 0.4391, 0.4055, '2 Cheeseburger'),
  (0.3209, 0.4145, 0.4356, 0.4225, '1 Busta nanic1'),
  (0.3271, 0.4230, 0.4916, 0.4320, '1 HM 4 McNugye ts Pat'),
  (0.3413, 0.4320, 0.4987, 0.4415, '1 HIM 4Nuggets Patat'),
  (0.3431, 0.4425, 0.4036, 0.4505, '1 Box HM'),
  (0.3636, 0.4515, 0.4818, 0.4595, 'Cqua Frizzante'),
  (0.3422, 0.4615, 0.4089, 0.4700, '1 Actimel'),
  (0.3369, 0.4700, 0.4204, 0.4785, '1 Sorpresa'),
  (0.3200, 0.4800, 0.4916, 0.4875, '1 Sundae Fiordilatte'),
  (0.3031, 0.4875, 0.4293, 0.4975, '3UT Totale EURO'),
  (0.3004, 0.5240, 0.3760, 0.5345, 'IN IVA'),
  (0.3013, 0.5330, 0.3298, 0.5445, 'TNCL'),
  (0.2996, 0.4980, 0.5271, 0.5075, 'agamento Car ta di Cred1 to'),
  (0.3573, 0.5330, 0.3813, 0.5440, 'IVA:'),
  (0.3022, 0.5065, 0.4204, 0.5160, 'Impor to pagato'),
  (0.4764, 0.5175, 0.5093, 0.5245, 'IVAX'),
  (0.4596, 0.5270, 0.5084, 0.5340, '10.00%'),
  (0.4578, 0.5360, 0.5084, 0.5435, '22.00%'),
  (0.5360, 0.2765, 0.5920, 0.2860, 'C4SSAO1'),
  (0.5733, 0.2875, 0.5964, 0.2940, 'IVA'),
  (0.5742, 0.2960, 0.5964, 0.3025, '10%'),
  (0.5742, 0.3045, 0.5964, 0.3120, '102'),
  (0.5733, 0.3140, 0.5973, 0.3215, '22%'),
  (0.5751, 0.3235, 0.5973, 0.3305, '10%'),
  (0.5751, 0.3420, 0.5973, 0.3490, '10%'),
  (0.5733, 0.3510, 0.5956, 0.3585, '10%'),
  (0.5716, 0.3600, 0.5973, 0.3680, '22%'),
  (0.5724, 0.3695, 0.5947, 0.3770, '10%'),
  (0.5707, 0.3885, 0.5956, 0.3960, '22%'),
  (0.5716, 0.3980, 0.5956, 0.4050, '10%'),
  (0.5707, 0.4160, 0.5956, 0.4235, '22%'),
  (0.5724, 0.4255, 0.5964, 0.4325, '10%'),
  (0.5724, 0.4345, 0.5964, 0.4415, '10%'),
  (0.5724, 0.4440, 0.5947, 0.4500, '22%'),
  (0.5724, 0.4525, 0.5956, 0.4600, '22%'),
  (0.5724, 0.4620, 0.5938, 0.4690, '10%'),
  (0.5724, 0.4710, 0.5956, 0.4785, '22%'),
  (0.5733, 0.4805, 0.5982, 0.4880, '10%'),
  (0.5493, 0.5175, 0.5982, 0.5255, 'T0TALE'),
  (0.5573, 0.5275, 0.5973, 0.5345, '17.65'),
  (0.5644, 0.5365, 0.5982, 0.5445, '8.16'),
  (0.3147, 0.5435, 0.4551, 0.5530, '27/12/2026 19:35'),
  (0.6516, 0.3325, 0.6853, 0.3425, '227'),
  (0.6516, 0.3415, 0.6844, 0.3490, '9.60'),
  (0.6489, 0.3605, 0.6818, 0.3675, '0 01'),
  (0.6524, 0.3795, 0.6818, 0.3855, '227'),
  (0.6507, 0.3985, 0.6836, 0.4045, '39U'),
  (0.6444, 0.4065, 0.6844, 0.4135, '-380'),
  (0.6507, 0.4160, 0.6844, 0.4230, '0 15'),
  (0.6507, 0.4255, 0.6844, 0.4320, '4.90'),
  (0.6444, 0.4905, 0.6853, 0.4975, '25.81'),
  (0.6436, 0.4970, 0.6844, 0.5065, '25 81'),
  (0.6444, 0.5075, 0.6827, 0.5165, '25 81'),
  (0.6782, 0.5180, 0.6818, 0.5255, 'V'),
  (0.6551, 0.5275, 0.6871, 0.5350, '1.61'),
  (0.6560, 0.5375, 0.6880, 0.5445, '1.48'),
  (0.2969, 0.5995, 0.6773, 0.6125, 'Sal che trami te 1 OR Code Sottostante o 11'),
];

ReceiptScanData _read({double scale = 1, bool Function(String text)? without}) =>
    OcrReceiptService.parseOcrPayload(
      NativeOcrPayload(
        engine: 'test',
        rawText: '',
        lines: <OcrTextLine>[
          for (final (double l, double t, double r, double b, String text)
              in _pieces)
            if (!(without?.call(text) ?? false))
              OcrTextLine(
                text: text,
                left: l,
                top: t * scale,
                right: r,
                bottom: b * scale,
              ),
        ],
      ),
    );

void main() {
  test('total, date and time; no invented shop', () {
    final ReceiptScanData data = _read();
    expect(data.amount, 25.81);
    expect(data.date, DateTime(2026, 12, 27));
    expect(data.time, '19:35');
    expect(data.merchant, isNull);
  });

  test('farther away, the rows are not mixed with the ones around', () {
    for (final double scale in <double>[0.8, 0.6, 0.45, 0.3]) {
      expect(_read(scale: scale).amount, 25.81, reason: 'scale $scale');
    }
  });

  test('a lost decimal point does not hide the amount paid', () {
    expect(_read(without: (String t) => t == '25.81').amount, 25.81);
  });
}
