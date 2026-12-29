import 'package:diamond_aevum/core/models/currencies.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/utils/amount_input_formatter.dart';
import 'package:diamond_aevum/core/widgets/currency_picker.dart';
import 'package:diamond_aevum/core/widgets/income_amount_slider.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(() => currencyDecimals = 2);

  List<String> codes(String query, [String lang = 'it']) =>
      searchCurrencies(query, lang).map((AppCurrency c) => c.code).toList();

  test('every currency has names, countries and a flag in each language', () {
    expect(kCurrencies.length, greaterThan(150));
    for (final AppCurrency c in kCurrencies) {
      expect(c.flag.runes.length, 2, reason: c.code);
      for (final String lang in <String>['it', 'en', 'es']) {
        expect(c.name(lang), isNotEmpty);
        expect(c.countryNames(lang), isNotEmpty);
      }
    }
    expect(resolveCurrency(code: 'EUR').flag, '🇪🇺');
    expect(resolveCurrency(code: 'JPY').flag, '🇯🇵');
  });

  test('search by code, symbol, name, country and without accents', () {
    expect(codes('usd').first, 'USD');
    expect(codes('€').first, 'EUR');
    expect(codes('yen').first, 'JPY');
    expect(codes('Giappone'), <String>['JPY']);
    expect(codes('Francia'), contains('EUR'));
    expect(codes('peru'), contains('PEN'));
    expect(codes('Japan'), contains('JPY'), reason: 'English works too');
    expect(codes('Japón', 'es'), <String>['JPY']);
    expect(codes('zzz'), isEmpty);
    expect(codes('').length, kCurrencies.length);
  });

  test('symbols saved by older versions keep their currency', () async {
    for (final (String symbol, String code) in <(String, String)>[
      ('€', 'EUR'), (r'$', 'USD'), ('£', 'GBP'), ('CHF', 'CHF'), //
    ]) {
      SharedPreferences.setMockInitialValues(
        <String, Object>{'currency_symbol': symbol},
      );
      final AppSettingsController s = AppSettingsController();
      await s.load();
      expect(s.currency.code, code);
    }
  });

  test('currencies sharing a symbol stay apart after a restart', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController s = AppSettingsController();
    await s.load();
    expect(s.currency.code, 'EUR');
    await s.updateIncomeSetup(currencyCode: 'CAD');
    final AppSettingsController again = AppSettingsController();
    await again.load();
    expect(again.currency.code, 'CAD');
    expect(again.currencySymbol, r'$');
  });

  test('amounts follow the decimals of the currency', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController s = AppSettingsController();
    await s.load();
    TextEditingValue type(String text) =>
        const EuroAmountInputFormatter().formatEditUpdate(
          TextEditingValue.empty,
          TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: text.length),
          ),
        );
    expect(formatAmount(1500), '1500.00');
    expect(type('12,345').text, '12,34');
    await s.updateIncomeSetup(currencyCode: 'JPY');
    expect(formatAmount(1500), '1500');
    expect(type('1500,5').text, isNot(contains(',')));
    expect(formatEuroAmountInput(1500), '1.500');
    await s.updateIncomeSetup(currencyCode: 'KWD');
    expect(formatAmount(1.5), '1.500');
    expect(type('12,345').text, '12,345');
  });

  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(body: child),
        ),
      );

  testWidgets('the picker searches and returns the choice', (
    WidgetTester tester,
  ) async {
    AppCurrency? picked;
    await pump(
      tester,
      Builder(
        builder: (BuildContext context) => TextButton(
          onPressed: () async => picked = await showCurrencyPicker(
            context: context,
            selected: resolveCurrency(code: 'EUR'),
          ),
          child: const Text('apri'),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    expect(find.text('PIÙ COMUNI'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'messico');
    await tester.pumpAndSettle();
    expect(find.text('🇲🇽'), findsOneWidget);
    await tester.tap(find.text('Peso messicano'));
    await tester.pumpAndSettle();
    expect(picked?.code, 'MXN');
  });

  test('the income slider covers about 6,000 euros in every currency', () {
    for (final AppCurrency c in kCurrencies) {
      expect(c.incomeMax / c.perEuro, closeTo(6000, 310), reason: c.code);
      expect(c.incomeStep / c.perEuro, inInclusiveRange(28, 76), reason: c.code);
      final double steps = c.incomeMax / c.incomeStep;
      expect(steps, closeTo(steps.roundToDouble(), 1e-6), reason: c.code);
      expect(c.incomeMax, c.incomeMax.roundToDouble(), reason: c.code);
      expect(c.incomeStep, greaterThanOrEqualTo(1), reason: c.code);
    }
    final AppCurrency euro = resolveCurrency(code: 'EUR');
    expect((euro.incomeMax, euro.incomeStep), (6000, 50));
  });

  testWidgets('plus and typing go beyond the end of the slider', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final String code in <String>['EUR', 'IRR']) {
      final AppCurrency currency = resolveCurrency(code: code);
      double value = currency.incomeMax;
      await pump(
        tester,
        StatefulBuilder(
          builder: (_, StateSetter set) => IncomeAmountSlider(
            key: ValueKey<String>(code),
            value: value,
            currency: currency,
            onChanged: (double v) => set(() => value = v),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      if (code == 'EUR') {
        expect(value, 6050);
        expect(tester.widget<Slider>(find.byType(Slider)).value, 6000);
        await tester.tap(find.text('6.050 €'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField), '12500');
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
        expect(value, 12500);
      }
    }
  });
}
