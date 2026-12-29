import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/widgets/diamond_aevum_logo_3d.dart';
import 'package:diamond_aevum/core/models/currencies.dart';
import 'package:diamond_aevum/core/widgets/income_amount_slider.dart';
import 'package:diamond_aevum/features/onboarding/widgets/first_launch_intro.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppSettingsController> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final AppSettingsController settings = AppSettingsController();
  final FinanceController finance = FinanceController();
  await settings.load();
  await finance.load();
  await tester.pumpWidget(
    DiamondAevumApp(settingsController: settings, financeController: finance),
  );
  await tester.pump(const Duration(milliseconds: 400));
  return settings;
}

void main() {
  testWidgets('intro plays to the end once, then never again', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(
      <String, Object>{'app_locale_code': 'it'},
    );
    final AppSettingsController settings = await _pumpApp(tester);
    expect(find.byType(FirstLaunchIntro), findsOneWidget);
    for (int i = 0; i < 118; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(FirstLaunchIntro), findsNothing);
    expect(find.byType(DiamondAevumLogo3D), findsOneWidget);
    expect(settings.introSeen, isTrue);

    await tester.pumpWidget(const SizedBox());
    await _pumpApp(tester);
    expect(find.byType(FirstLaunchIntro), findsNothing);
  });

  testWidgets('closing the app midway does not replay the intro', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(
      <String, Object>{'app_locale_code': 'it'},
    );
    await _pumpApp(tester);
    expect(find.byType(FirstLaunchIntro), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await _pumpApp(tester);
    expect(find.byType(FirstLaunchIntro), findsNothing);
    expect(find.text('Inizia configurazione'), findsOneWidget);
  });

  test('reopening the wizard after an update is not a first launch', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    await settings.completeOnboarding();
    await settings.restartOnboarding();
    expect(settings.introSeen, isTrue);
  });

  testWidgets('debug preview plays above the page and closes itself', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => FirstLaunchIntro.preview(context),
            child: const Text('play'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('play'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(FirstLaunchIntro), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(FirstLaunchIntro), findsNothing);
    expect(find.text('play'), findsOneWidget);
  });

  testWidgets('a tap skips the intro', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(
      <String, Object>{'app_locale_code': 'it'},
    );
    final AppSettingsController settings = await _pumpApp(tester);
    await tester.tapAt(const Offset(200, 400));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.byType(FirstLaunchIntro), findsNothing);
    expect(settings.introSeen, isTrue);
    await tester.tap(find.text('Inizia configurazione'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Come ti chiami?'), findsOneWidget);

    // Every step starts at the top, even when its content is short.
    await tester.enterText(find.byType(TextField).at(0), 'Ada');
    await tester.enterText(find.byType(TextField).at(1), 'Rossi');
    await tester.pump();
    await tester.tap(find.text('Continua'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.getTopLeft(find.text('Come ti identifichi?')).dy, lessThan(260));
  });

  testWidgets('3D icon spins, stops while held, and follows the finger', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Center(child: DiamondAevumLogo3D())),
    );
    final DiamondAevumLogo3DState icon =
        tester.state(find.byType(DiamondAevumLogo3D));
    Future<double> yawAfter(int frames) async {
      for (int i = 0; i < frames; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      return icon.yaw;
    }

    final double start = await yawAfter(1);
    expect(await yawAfter(20), isNot(start));

    final TestGesture finger =
        await tester.startGesture(tester.getCenter(find.byWidget(icon.widget)));
    final double held = icon.yaw;
    expect(await yawAfter(30), held);
    await finger.moveBy(const Offset(40, 0));
    expect(icon.yaw, greaterThan(held));
    await finger.up();
    final double released = icon.yaw;
    expect(await yawAfter(20), isNot(released));
  });

  testWidgets('income presets light up only when tapped', (
    WidgetTester tester,
  ) async {
    double value = 950;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) =>
                IncomeAmountSlider(
              value: value,
                  currency: resolveCurrency(code: 'EUR'),
              onChanged: (double v) => setState(() => value = v),
            ),
          ),
        ),
      ),
    );
    bool lit(String label) =>
        tester.widget<Text>(find.text(label)).style!.fontWeight ==
        FontWeight.w700;

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(value, 1000);
    expect(lit('1.000'), isFalse);

    await tester.tap(find.text('1.000'));
    await tester.pump();
    expect(lit('1.000'), isTrue);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(lit('1.000'), isFalse);
    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump();
    expect(value, 1000);
    expect(lit('1.000'), isFalse);
  });
}
