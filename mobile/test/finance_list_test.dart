import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/features/finance/finance_tab.dart';
import 'package:diamond_aevum/features/home/home_tab.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const int payday = 14;
  late AppSettingsController settings;
  late FinanceController finance;

  Future<void> load(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 9000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'payday_day': payday,
    });
    settings = AppSettingsController();
    finance = FinanceController();
    await settings.load();
    await finance.load();
  }

  Future<void> show(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: child),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> add(
    DateTime date,
    String note, {
    String category = 'exp_shopping',
    TransactionKind kind = TransactionKind.expense,
    double amount = 1,
  }) =>
      finance.addTransaction(
        kind: kind,
        categoryId: category,
        amount: amount,
        date: date,
        note: note,
      );

  Widget tab(DateTime day) => FinanceTab(
        settings: settings,
        finance: finance,
        cycleOffset:
            PaydayCycle.offsetFor(day, payday, now: DateTime.now()),
        onCycleOffsetChanged: (_) {},
      );

  testWidgets('days are separated, with the year only around its change',
      (WidgetTester tester) async {
    await load(tester);
    await add(DateTime(2026, 12, 20), 'a');
    await add(DateTime(2026, 12, 31, 9), 'b', kind: TransactionKind.income);
    await add(DateTime(2026, 12, 31, 18), 'c');
    await add(DateTime(2027, 1, 2), 'd');
    await add(DateTime(2027, 1, 5), 'e');
    await show(tester, tab(DateTime(2026, 12, 20)));

    for (final String day in <String>[
      '5 gennaio',
      '2 gennaio 2027',
      '31 dicembre 2026',
      '20 dicembre',
    ]) {
      expect(find.text(day), findsOneWidget, reason: day);
    }
    // Income and expenses together, without a filter.
    expect(find.text('Tutti'), findsNothing);
    expect(find.text('b'), findsOneWidget);
    expect(find.text('c'), findsOneWidget);
    expect(find.text('Mostra altro'), findsNothing);
  });

  testWidgets('fifty transactions at a time, the button only when needed',
      (WidgetTester tester) async {
    await load(tester);
    final DateTime day = DateTime(2026, 12, 20);
    for (int i = 0; i < 50; i++) {
      await add(day, 'mov$i');
    }
    await show(tester, tab(day));
    expect(find.textContaining('mov'), findsNWidgets(50));
    expect(find.text('Mostra altro'), findsNothing);

    for (int i = 50; i < 120; i++) {
      await add(day, 'mov$i');
    }
    await show(tester, const SizedBox());
    await show(tester, tab(day));
    expect(find.textContaining('mov'), findsNWidgets(50));
    await tester.tap(find.text('Mostra altro'));
    await tester.pump();
    expect(find.textContaining('mov'), findsNWidgets(100));
    await tester.tap(find.text('Mostra altro'));
    await tester.pump();
    expect(find.textContaining('mov'), findsNWidgets(120));
    expect(find.text('Mostra altro'), findsNothing);
  });

  testWidgets('a saved transaction past the first fifty is still shown',
      (WidgetTester tester) async {
    await load(tester);
    final DateTime recent = DateTime(2026, 12, 28);
    for (int i = 0; i < 60; i++) {
      await add(recent, 'mov$i');
    }
    await add(DateTime(2026, 12, 15), 'vecchio');
    await show(tester, tab(recent));
    expect(find.text('vecchio'), findsNothing);

    await tester.tap(find.text('Mostra altro'));
    await tester.pump();
    await tester.tap(find.text('vecchio'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Salva'));
    await tester.tap(find.text('Salva'));
    await tester.pumpAndSettle();
    expect(find.text('vecchio'), findsOneWidget);
    expect(find.text('15 dicembre'), findsOneWidget);
  });

  testWidgets('home shows the last three categories used, once each',
      (WidgetTester tester) async {
    await load(tester);
    final DateTime now = DateTime.now();
    DateTime ago(int minutes) => now.subtract(Duration(minutes: minutes));
    final List<String> ids = finance.categories
        .where((FinanceCategory c) => c.kind == TransactionKind.expense)
        .take(4)
        .map((FinanceCategory c) => c.id)
        .toList();
    await add(ago(1), 'x', category: ids[0], amount: 10);
    await add(ago(2), 'x', category: ids[0], amount: 5.5);
    await add(ago(3), 'x', category: ids[1], amount: 20);
    await add(ago(4), 'x', category: ids[2], amount: 30);
    await add(ago(5), 'x', category: ids[3], amount: 40);
    await show(
      tester,
      HomeTab(settings: settings, finance: finance, onNavigateToTab: (_) {}),
    );
    expect(find.text('−15.50 €'), findsOneWidget);
    expect(find.textContaining('2 movimenti · '), findsOneWidget);
    expect(find.textContaining('1 movimento · '), findsNWidgets(2));
    expect(find.text('−40.00 €'), findsNothing);
  });
}
