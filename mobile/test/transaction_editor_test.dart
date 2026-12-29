import 'dart:convert';

import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/features/finance/widgets/transaction_editor_sheet.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late FinanceController finance;

  Future<void> open(WidgetTester tester, {Size size = const Size(412, 915)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'receipt_ocr_enabled_v1': true,
      'perm_gallery_asked_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    finance = FinanceController();
    await settings.load();
    await finance.load();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => showTransactionEditorSheet(
              context: context,
              finance: finance,
              settings: settings,
              currencySymbol: '€',
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    // Categories are built lazily while the row scrolls.
    final Finder row = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );
    if (find.text(text).evaluate().isEmpty && row.evaluate().isNotEmpty) {
      await tester.scrollUntilVisible(find.text(text), 70, scrollable: row);
    }
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('one step, and the switch changes type, sign and categories',
      (WidgetTester tester) async {
    await open(tester);
    expect(find.text('Scansiona scontrino'), findsOneWidget);
    expect(find.text('Spesa'), findsOneWidget);
    expect(find.text('− '), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '12,50');
    await tapText(tester, 'Acquisti');

    await tapText(tester, '+ Entrata');
    expect(find.text('Scansiona scontrino'), findsNothing);
    expect(find.text('Spesa'), findsNothing);
    expect(find.text('+ '), findsOneWidget);
    expect(find.text('12,50'), findsOneWidget);

    await tapText(tester, '− Uscita');
    expect(find.text('Scansiona scontrino'), findsOneWidget);
    await tapText(tester, '+ Entrata');
    await tapText(tester, 'Rimborsi');
    await tapText(tester, 'Salva');

    final FinanceTransaction saved = finance.transactions.single;
    expect(saved.kind, TransactionKind.income);
    expect(saved.categoryId, 'inc_refunds');
    expect(saved.amount, 12.5);
  });

  testWidgets('sign and currency are visible before typing',
      (WidgetTester tester) async {
    await open(tester);
    double opacity(String text) => tester
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.text(text),
            matching: find.byType(AnimatedOpacity),
          ).first,
        )
        .opacity;
    expect(opacity('− '), 1);
    expect(opacity('€'), 1);
    await tapText(tester, '+ Entrata');
    expect(opacity('+ '), 1);
  });

  testWidgets('nothing is saved until a category is chosen, then it is kept',
      (WidgetTester tester) async {
    await open(tester);
    await tester.enterText(find.byType(TextField).first, '5');
    await tapText(tester, 'Salva');
    expect(finance.transactions, isEmpty);
    expect(find.text('Scegli una categoria'), findsOneWidget);

    await tapText(tester, 'Salute');
    await tapText(tester, '+ Entrata');
    await tapText(tester, '− Uscita');
    await tapText(tester, 'Salva');
    expect(finance.transactions.single.categoryId, 'exp_health');
  });

  testWidgets('the date picker ends today', (WidgetTester tester) async {
    await open(tester);
    await tapText(tester, 'Data');
    final DatePickerDialog dialog =
        tester.widget(find.byType(DatePickerDialog));
    expect(dialog.lastDate, PaydayCycle.dateOnly(DateTime.now()));
  });

  testWidgets('note and date stay visible above the keyboard',
      (WidgetTester tester) async {
    await open(tester);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField).first);
    await tester.pumpAndSettle();
    for (final String text in <String>['Nota (Opzionale)', 'Data']) {
      expect(tester.getRect(find.text(text)).bottom, lessThan(915 - 300));
    }
  });

  testWidgets('fits narrow phones', (WidgetTester tester) async {
    await open(tester, size: const Size(320, 568));
    await tapText(tester, '+ Entrata');
    await tapText(tester, 'Premio Assicurativo');
    expect(tester.takeException(), isNull);
  });

  test('both types have twelve categories, all with a translation', () {
    final List<FinanceCategory> all = FinanceCategory.defaults();
    int count(TransactionKind k) =>
        all.where((FinanceCategory c) => c.kind == k).length;
    expect(count(TransactionKind.income), 12);
    expect(count(TransactionKind.expense), 12);
    final AppLocalizations en =
        lookupAppLocalizations(const Locale('en'));
    expect(
      all.firstWhere((FinanceCategory c) => c.id == 'inc_sales').localizedName(en),
      'Sales',
    );
  });

  test('new categories come first, then the most used', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController c = FinanceController();
    await c.load();
    final DateTime now = DateTime.now();
    Future<void> use(String id, int times, {int daysAgo = 1}) async {
      for (int i = 0; i < times; i++) {
        await c.addTransaction(
          kind: TransactionKind.expense,
          categoryId: id,
          amount: 1,
          date: PaydayCycle.addDays(now, -daysAgo),
        );
      }
    }

    await use('exp_fuel', 3);
    await use('exp_health', 2);
    await use('exp_study', 9, daysAgo: 200);
    List<String> ids({DateTime? at}) => c
        .categoriesForPicking(TransactionKind.expense, now: at)
        .map((FinanceCategory e) => e.id)
        .toList();
    expect(ids().take(4),
        <String>['exp_fuel', 'exp_health', 'exp_groceries', 'exp_home']);

    await c.addCategory(
      name: 'Gatto',
      kind: TransactionKind.expense,
      iconKey: 'pet',
      colorValue: 0xFF22C55E,
    );
    expect(c.categoryById(ids().first)!.name, 'Gatto');
    expect(ids()[1], 'exp_fuel');
    expect(ids(), hasLength(13));
    // After a month it is ordered by use, like the others.
    expect(ids(at: PaydayCycle.addDays(now, 31)).first, 'exp_fuel');
  });

  test('saved lists get the new categories once, and deletions stay', () async {
    final List<FinanceCategory> old = FinanceCategory.defaults()
        .where((FinanceCategory c) => !<String>{
              'inc_refunds',
              'inc_sales',
              'inc_investments',
              'inc_bonus',
              'inc_rent',
              'exp_groceries',
              'exp_home',
            }.contains(c.id))
        .toList();
    SharedPreferences.setMockInitialValues(<String, Object>{
      'finance_categories_v3': jsonEncode(
        old.map((FinanceCategory c) => c.toJson()).toList(),
      ),
    });
    final FinanceController first = FinanceController();
    await first.load();
    expect(first.categoriesByKind(TransactionKind.income), hasLength(12));
    expect(first.categoriesByKind(TransactionKind.expense), hasLength(12));

    await first.deleteCategory('inc_sales');
    final FinanceController second = FinanceController();
    await second.load();
    expect(second.categoryById('inc_sales'), isNull);
    expect(second.categoriesByKind(TransactionKind.income), hasLength(11));
  });
}
