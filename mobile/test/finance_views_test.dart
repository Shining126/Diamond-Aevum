import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/models/finance_view.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/features/finance/finance_tab.dart';
import 'package:diamond_aevum/features/finance/widgets/cycle_column_chart.dart';
import 'package:diamond_aevum/features/finance/widgets/cycle_days_grid.dart';
import 'package:diamond_aevum/features/finance/widgets/cycle_trend_chart.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

FinanceTransaction _tx(DateTime date, double amount) => FinanceTransaction(
      id: '$date$amount',
      kind: amount > 0 ? TransactionKind.income : TransactionKind.expense,
      categoryId: 'x',
      amount: amount.abs(),
      date: date,
    );

void main() {
  test('what is left at the end of each day', () {
    // Across the end of daylight saving time in Europe.
    final PaydayCycle c = PaydayCycle.forDate(DateTime(2026, 10, 20), 15);
    final List<FinanceTransaction> tx = <FinanceTransaction>[
      _tx(DateTime(2026, 10, 15), 100),
      _tx(DateTime(2026, 10, 17, 23), -30),
      _tx(DateTime(2026, 10, 26), -90),
    ];
    final List<double> now =
        cycleBalances(c, tx, DateTime(2026, 10, 28, 23, 30));
    expect(now.length, 14);
    expect(now.sublist(0, 3), <double>[100, 100, 70]);
    expect(now[10], 70);
    expect(now[11], -20);
    expect(now.last, -20);
    expect(cycleBalances(c, tx, DateTime(2027)).length, c.totalDays);
    expect(cycleBalances(c, tx, DateTime(2026, 10, 16)).length, 12,
        reason: 'up to the last transaction, so the end is the balance');
    expect(cycleBalances(c, const <FinanceTransaction>[], DateTime(2026, 9)),
        isEmpty);
  });

  testWidgets('the view is chosen on the page and remembered', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{'payday_day': 1});
    AppSettingsController s = AppSettingsController();
    final FinanceController f = FinanceController();
    await s.load();
    await f.load();
    expect(s.financeView, FinanceView.columns);
    final DateTime now = DateTime.now();
    final DateTime first = DateTime(now.year, now.month);
    String category(TransactionKind kind) =>
        f.categories.firstWhere((FinanceCategory c) => c.kind == kind).id;
    await f.addTransaction(
      kind: TransactionKind.income,
      categoryId: category(TransactionKind.income),
      amount: 1000,
      date: first,
    );
    await f.addTransaction(
      kind: TransactionKind.expense,
      categoryId: category(TransactionKind.expense),
      amount: 42.5,
      date: first,
    );
    int offset = 0;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: StatefulBuilder(
            builder: (_, StateSetter update) => ListenableBuilder(
              listenable: Listenable.merge(<Listenable>[s, f]),
              builder: (_, _) => FinanceTab(
                settings: s,
                finance: f,
                cycleOffset: offset,
                onCycleOffsetChanged: (int o) => update(() => offset = o),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CycleColumnChart), findsOneWidget);

    Future<void> choose(String name) async {
      await tester.tap(find.byTooltip('Vista di Finanza'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
    }

    await choose('Andamento');
    expect(find.byType(CycleTrendChart), findsOneWidget);
    expect(find.byType(CycleColumnChart), findsNothing);
    expect(find.text('Oggi'), findsOneWidget);
    expect(find.textContaining('al prossimo stipendio'), findsOneWidget);

    await choose('Giorni');
    expect(find.byType(CycleDaysGrid), findsOneWidget);
    await tester.tap(find.descendant(
      of: find.byType(CycleDaysGrid),
      matching: find.text('1'),
    ));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(CycleDaysGrid),
        matching: find.textContaining('42.50'),
      ),
      findsOneWidget,
    );

    await choose('Essenziale');
    expect(find.byType(CycleDaysGrid), findsNothing);
    expect(find.text('SALDO'), findsOneWidget);

    s = AppSettingsController();
    await s.load();
    expect(s.financeView, FinanceView.compact);
    await s.eraseAllData();
    expect(s.financeView, FinanceView.columns);
  });
}
