import 'package:diamond_aevum/core/icons/pixii_icons.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/settings/settings_tab.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final Finder field = find.byType(TextField);
  final Finder close = find.byKey(const ValueKey<String>('search-close'));

  bool focused(WidgetTester tester) =>
      tester.widget<TextField>(field).focusNode!.hasFocus;

  Future<void> open(WidgetTester tester, {String text = ''}) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController s = AppSettingsController();
    final FinanceController f = FinanceController();
    await s.load();
    await f.load();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: SettingsTab(settings: s, finance: f)),
      ),
    );
    await tester.pumpAndSettle();
    expect(close, findsNothing);
    final double below = tester.getTopLeft(find.text('PROFILO')).dy;
    await tester.tap(field);
    if (text.isNotEmpty) await tester.enterText(field, text);
    await tester.pumpAndSettle();
    expect(focused(tester), isTrue);
    expect(close, findsOneWidget);
    if (text.isEmpty) {
      expect(tester.getTopLeft(find.text('PROFILO')).dy, below);
    }
  }

  void expectClosed(WidgetTester tester) {
    expect(focused(tester), isFalse);
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    expect(close, findsNothing);
    expect(find.text('Giorno dello stipendio'), findsOneWidget);
  }

  testWidgets('the X leaves the search and clears it', (
    WidgetTester tester,
  ) async {
    await open(tester, text: 'lingua');
    expect(find.text('Giorno dello stipendio'), findsNothing);
    await tester.tap(close);
    await tester.pumpAndSettle();
    expectClosed(tester);
  });

  testWidgets('the personal server is hidden until it works', (
    WidgetTester tester,
  ) async {
    await open(tester, text: 'server personale');
    expect(find.text('Account & Server personale'), findsNothing);
    await tester.enterText(field, 'calendari');
    await tester.pumpAndSettle();
    expect(find.textContaining('Calendari'), findsWidgets);
  });

  testWidgets('going back leaves the search first', (
    WidgetTester tester,
  ) async {
    await open(tester);
    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expectClosed(tester);
  });

  testWidgets('scrolling closes the keyboard and keeps the text', (
    WidgetTester tester,
  ) async {
    await open(tester, text: 'a');
    await tester.drag(find.byType(ListView), const Offset(0, -80));
    await tester.pumpAndSettle();
    expect(focused(tester), isFalse);
    expect(tester.widget<TextField>(field).controller!.text, 'a');
    expect(close, findsOneWidget);
  });

  testWidgets(
    'the drag from the edge, only as far as needed',
    (WidgetTester tester) async {
      await open(tester);
      final Finder arrow = find.byIcon(PixiiIcons.chevronLeft);

      await tester.dragFrom(const Offset(4, 420), const Offset(45, 0));
      await tester.pumpAndSettle();
      expect(focused(tester), isTrue, reason: 'too short');

      await tester.dragFrom(const Offset(200, 420), const Offset(150, 0));
      await tester.pumpAndSettle();
      expect(focused(tester), isTrue, reason: 'not from the edge');

      final TestGesture finger =
          await tester.startGesture(const Offset(4, 420));
      await finger.moveBy(const Offset(40, 0));
      await finger.moveBy(const Offset(70, 0));
      await tester.pump();
      expect(arrow, findsOneWidget);
      await finger.up();
      await tester.pumpAndSettle();
      expect(arrow, findsNothing);
      expectClosed(tester);
      expect(find.byKey(const ValueKey<String>('edge-back')), findsNothing);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );
}
