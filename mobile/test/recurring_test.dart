import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/models/recurring_payment.dart';
import 'package:diamond_aevum/core/services/home_widget_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/theme/app_theme.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/features/recurring/recurring_screen.dart';
import 'package:diamond_aevum/features/shell/main_shell.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Far in the future, so that nothing is due while the test prepares the data.
final DateTime _start = DateTime(2090, 1, 31);

RecurringPayment _rent({
  RepeatEvery every = RepeatEvery.month,
  DateTime? first,
  double amount = 500,
}) =>
    RecurringPayment(
      id: 'rec_1',
      kind: TransactionKind.expense,
      categoryId: 'exp_home',
      amount: amount,
      note: 'Affitto',
      every: every,
      first: first ?? _start,
    );

Future<FinanceController> _finance([List<RecurringPayment>? payments]) async {
  final FinanceController f = FinanceController();
  await f.load();
  for (final RecurringPayment p in payments ?? <RecurringPayment>[]) {
    await f.saveRecurring(p);
  }
  return f;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{
        'onboarding_completed_v3': true,
        'app_locale_code': 'it',
        'payday_day': 15,
      }));

  test('the dates of each repetition', () {
    List<String> dates(RepeatEvery every) => <String>[
          for (int i = 0; i < 4; i++)
            _rent(every: every)
                .occurrence(i)
                .toIso8601String()
                .substring(2, 10),
        ];
    expect(dates(RepeatEvery.week),
        <String>['90-01-31', '90-02-07', '90-02-14', '90-02-21']);
    expect(dates(RepeatEvery.month),
        <String>['90-01-31', '90-02-28', '90-03-31', '90-04-30']);
    expect(dates(RepeatEvery.twoMonths),
        <String>['90-01-31', '90-03-31', '90-05-31', '90-07-31']);
    expect(dates(RepeatEvery.threeMonths),
        <String>['90-01-31', '90-04-30', '90-07-31', '90-10-31']);
    expect(dates(RepeatEvery.year),
        <String>['90-01-31', '91-01-31', '92-01-31', '93-01-31']);
  });

  test('a payment becomes a transaction on its day, only once', () async {
    FinanceController f = await _finance(<RecurringPayment>[_rent()]);
    expect(f.transactions, isEmpty);
    await f.registerDueRecurring(now: DateTime(2090, 1, 30, 23));
    expect(f.transactions, isEmpty);

    await f.registerDueRecurring(now: DateTime(2090, 1, 31, 8));
    await f.registerDueRecurring(now: DateTime(2090, 1, 31, 9));
    expect(f.transactions.single.date, DateTime(2090, 1, 31));
    expect(f.transactions.single.note, 'Affitto');
    expect(f.transactions.single.signedAmount, -500);

    // Deleted by hand: it does not come back, not even after a restart.
    await f.deleteTransaction(f.transactions.single.id);
    f = await _finance();
    await f.registerDueRecurring(now: DateTime(2090, 2, 1));
    expect(f.transactions, isEmpty);

    // The app stayed closed for two months.
    await f.registerDueRecurring(now: DateTime(2090, 4, 2));
    expect(
      f.transactions.map((FinanceTransaction t) => t.date),
      <DateTime>[DateTime(2090, 3, 31), DateTime(2090, 2, 28)],
    );
    expect(f.recurring.single.next, DateTime(2090, 4, 30));

    await f.deleteRecurring('rec_1');
    expect(f.transactions, hasLength(2));
    await f.eraseAllData();
    expect((await _finance()).recurring, isEmpty);
  });

  test('what is still to pay before payday', () async {
    final FinanceController f = await _finance(<RecurringPayment>[
      _rent(every: RepeatEvery.week, amount: 10),
    ]);
    // 15 January - 14 February: 31 January, 7 and 14 February.
    final PaydayCycle cycle = PaydayCycle.forDate(_start, 15);
    expect(f.upcomingExpensesIn(cycle, DateTime(2090, 1, 20)), 30);
    expect(f.upcomingExpensesIn(cycle, DateTime(2090, 2, 7)), 10);
  });

  group('the widget', () {
    Future<(AppSettingsController, FinanceController)> open() async {
      final AppSettingsController s = AppSettingsController();
      await s.load();
      final FinanceController f = await _finance(<RecurringPayment>[_rent()]);
      await f.addTransaction(
        kind: TransactionKind.income,
        categoryId: 'inc_salary',
        amount: 1200,
        date: DateTime(2090, 1, 15),
      );
      return (s, f);
    }

    test('knows the next days in advance', () async {
      final (AppSettingsController s, FinanceController f) = await open();
      final Map<String, Object> data =
          HomeWidgetService.snapshot(s, f, DateTime(2090, 1, 29, 22));
      final List<Map<String, Object>> days =
          (data['days']! as List<Object>).cast<Map<String, Object>>();
      expect(days, hasLength(HomeWidgetService.days));
      expect(days[0]['d'], '2090-01-29');
      expect(days[0]['amount'], startsWith('1'));
      expect(days[0]['upcoming'], contains('500'));
      expect(days[0]['payday'], contains('17'));
      expect(days[0]['period'], '15 gen – 14 feb');
      expect(days[0]['income'], startsWith('+1'));
      expect(days[0]['expense'], startsWith('−0'));
      expect(days[0]['progress'], 45);
      // The rent is paid on the 31st, and the new period starts on the 15th.
      expect(days[2]['d'], '2090-01-31');
      expect(days[2]['amount'], startsWith('700'));
      expect(days[2]['upcoming'], '');
      expect(days[2]['expense'], startsWith('−500'));
      expect(days[17]['d'], '2090-02-15');
      expect(days[17]['progress'], 0);
      expect(days[17]['amount'], startsWith('0'));
    });

    test('shows no amount with a passcode, unless asked to', () async {
      final (AppSettingsController s, FinanceController f) = await open();
      String text() =>
          HomeWidgetService.snapshot(s, f, DateTime(2090, 1, 29)).toString();
      expect(text(), contains('200'));
      await s.setPasscode('1234');
      expect(text(), isNot(contains('200')));
      expect(text(), isNot(contains('500')));
      await s.setShowWidgetAmounts(true);
      expect(text(), contains('200'));
      await s.toggleAmountsHidden();
      expect(text(), isNot(contains('200')));
    });

    testWidgets('is refreshed as soon as the app opens', (
      WidgetTester tester,
    ) async {
      final List<String> sent = <String>[];
      const MethodChannel channel = MethodChannel('diamond_aevum/widget');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (MethodCall call) async {
          sent.add((call.arguments as Map<Object?, Object?>)['data']! as String);
          return null;
        },
      );
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null));
      // As in main(): everything is loaded before the app is built.
      final (AppSettingsController s, FinanceController f) = await open();
      await s.setUsageCounting(false);
      await s.dismissNotificationPromptForever();
      await tester.pumpWidget(
        DiamondAevumApp(settingsController: s, financeController: f),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(sent, hasLength(1));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });

    test('has the colours of the theme chosen in the app', () async {
      final (AppSettingsController s, FinanceController f) = await open();
      String surface(String mode) =>
          ((HomeWidgetService.snapshot(s, f, _start)['colors']!
              as Map<String, Object>)[mode]! as Map<String, String>)['surface']!;
      expect(surface('light'), isNot(surface('dark')));
      final String before = surface('dark');
      await s.setDarkThemeId(AppTheme.darkPresets[3].id);
      expect(surface('dark'), isNot(before));
      await s.setThemeMode(ThemeMode.dark);
      expect(surface('light'), surface('dark'));
    });

    testWidgets('"Add" opens the form, once and not behind the lock', (
      WidgetTester tester,
    ) async {
      final (AppSettingsController s, FinanceController f) = await open();
      Future<void> show({required bool covered}) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('it'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: MainShell(settings: s, finance: f, covered: covered),
          ),
        );
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));
      }

      HomeWidgetService.addRequested.value = DateTime.now();
      await show(covered: true);
      expect(find.byType(BottomSheet), findsNothing);
      await show(covered: false);
      expect(find.byType(BottomSheet), findsOneWidget);
      HomeWidgetService.addRequested.value = DateTime.now();
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(BottomSheet), findsOneWidget);
      HomeWidgetService.addRequested.value =
          DateTime.now().subtract(const Duration(minutes: 5));
      expect(HomeWidgetService.consumeAddRequest(), isFalse);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });

    test('is empty before the setup and after deleting everything', () async {
      final (AppSettingsController s, FinanceController f) = await open();
      await s.eraseAllData();
      expect(
        HomeWidgetService.snapshot(s, f, _start)['days'],
        isEmpty,
      );
    });
  });

  testWidgets('a payment is created, changed and deleted', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final AppSettingsController s = AppSettingsController();
    await s.load();
    final FinanceController f = await _finance();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        theme: AppTheme.light,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: RecurringScreen(settings: s, finance: f),
      ),
    );
    await tester.tap(find.text('Aggiungi'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '9,99');
    await tester.enterText(find.byType(TextField).last, 'Musica');
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await tester.pumpAndSettle();
    expect(f.recurring, isEmpty, reason: 'the category is missing');
    await tester.tap(find.text('Spesa'));
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await tester.pumpAndSettle();
    // Today's is recorded at once.
    expect(f.transactions.single.amount, 9.99);
    expect(f.recurring.single.registered, 1);
    final DateTime next = f.recurring.single.next;

    await tester.tap(find.text('Musica'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '12');
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await tester.pumpAndSettle();
    expect(f.recurring.single.amount, 12);
    expect(f.recurring.single.next, next);
    expect(f.transactions, hasLength(1));

    await tester.tap(find.text('Musica'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Elimina'));
    await tester.tap(find.text('Elimina'));
    await tester.pumpAndSettle();
    expect(f.recurring, isEmpty);
    expect(f.transactions, hasLength(1));
  });
}
