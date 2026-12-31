import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/budget/budget_limits_screen.dart';
import 'package:diamond_aevum/features/budget/budget_tab.dart';
import 'package:diamond_aevum/features/budget/widgets/category_breakdown_card.dart';
import 'package:diamond_aevum/features/budget/widgets/category_limit_row.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppSettingsController s;
  late FinanceController f;

  Future<void> load(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // The cycle starts today, so that today is always in it and yesterday not.
    SharedPreferences.setMockInitialValues(<String, Object>{
      'payday_day': DateTime.now().day,
    });
    s = AppSettingsController();
    f = FinanceController();
    await s.load();
    await f.load();
  }

  Future<void> add(String category, double amount, {bool income = false}) =>
      f.addTransaction(
        kind: income ? TransactionKind.income : TransactionKind.expense,
        categoryId: category,
        amount: amount,
        date: DateTime.now(),
      );

  Future<void> show(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: page,
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder row(String category) => find.ancestor(
        of: find.text(category),
        matching: find.byType(CategoryLimitRow),
      );

  group('limits', () {
    testWidgets('spent, left and over the limit', (WidgetTester tester) async {
      await load(tester);
      await add('exp_groceries', 50);
      await add('exp_home', 30);
      await f.setCategoryBudget('exp_groceries', 200);
      await show(tester, BudgetLimitsScreen(settings: s, finance: f));
      // Home has no limit, so it does not count in the total.
      expect(find.text('Rimanenti 150.00 €'), findsOneWidget);
      expect(find.text('25%'), findsNWidgets(2));
      expect(
        find.descendant(of: row('Casa'), matching: find.textContaining('30.00')),
        findsOneWidget,
      );

      await add('exp_groceries', 170);
      await tester.pumpAndSettle();
      expect(find.text('Budget superato di 20.00 €'), findsOneWidget);
      expect(find.text('110%'), findsNWidgets(2));
    });

    testWidgets('the one closest to its limit comes first', (
      WidgetTester tester,
    ) async {
      await load(tester);
      await add('exp_groceries', 50);
      await add('exp_fuel', 40);
      await add('exp_home', 500);
      await f.setCategoryBudget('exp_groceries', 200);
      await f.setCategoryBudget('exp_fuel', 50);
      await show(tester, BudgetLimitsScreen(settings: s, finance: f));
      expect(
        tester
            .widgetList<CategoryLimitRow>(find.byType(CategoryLimitRow))
            .take(3)
            .map((CategoryLimitRow r) => r.category.id),
        <String>['exp_fuel', 'exp_groceries', 'exp_home'],
      );
    });

    testWidgets('set and removed from the row', (WidgetTester tester) async {
      await load(tester);
      await show(tester, BudgetLimitsScreen(settings: s, finance: f));
      await tester.tap(find.text('Spesa'));
      await tester.pumpAndSettle();
      expect(find.text('Rimuovi limite'), findsNothing);
      await tester.tap(find.text('300 €'));
      await tester.tap(find.text('Salva'));
      await tester.pumpAndSettle();
      expect(f.budgetForCategory('exp_groceries'), 300);

      await tester.tap(find.text('Spesa'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rimuovi limite'));
      await tester.pumpAndSettle();
      expect(f.budgetForCategory('exp_groceries'), isNull);
    });

    testWidgets('no amount is readable while they are hidden', (
      WidgetTester tester,
    ) async {
      await load(tester);
      await add('exp_groceries', 50);
      await add('exp_home', 30);
      await f.setCategoryBudget('exp_groceries', 200);
      await s.setAmountsHidden(true);
      await show(tester, BudgetLimitsScreen(settings: s, finance: f));
      expect(find.text('Rimanenti •••• €'), findsOneWidget);
      expect(
        find.textContaining(RegExp(r'\d+(\.\d+)? €'), findRichText: true),
        findsNothing,
      );
    });
  });

  testWidgets('the chart shows both sides or only one', (
    WidgetTester tester,
  ) async {
    await load(tester);
    await add('inc_salary', 1000, income: true);
    await add('exp_groceries', 100);
    await add('exp_home', 300);
    await show(
      tester,
      Scaffold(
        body: BudgetTab(
          settings: s,
          finance: f,
          cycleOffset: 0,
          onCycleOffsetChanged: (_) {},
        ),
      ),
    );
    List<List<String>> shown() => <List<String>>[
          for (final CategoryBreakdownCard c in tester
              .widgetList<CategoryBreakdownCard>(
                find.byType(CategoryBreakdownCard),
              ))
            <String>[for (final MapEntry<String, double> e in c.entries) e.key],
        ];
    const List<String> income = <String>['inc_salary'];
    const List<String> expenses = <String>['exp_home', 'exp_groceries'];
    expect(shown(), <List<String>>[income, expenses]);
    expect(find.text('+600 €'), findsOneWidget);
    expect(find.text('60%'), findsOneWidget, reason: 'saved');

    await tester.tap(find.text('Uscite'));
    await tester.pumpAndSettle();
    expect(shown(), <List<String>>[expenses]);
    await tester.tap(find.text('Entrate'));
    await tester.pumpAndSettle();
    expect(shown(), <List<String>>[income]);
  });
}
