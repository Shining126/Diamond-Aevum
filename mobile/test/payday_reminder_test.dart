import 'package:diamond_aevum/core/services/payday_reminder_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/features/home/widgets/payday_card.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:diamond_aevum/l10n/app_localizations_it.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel = MethodChannel('diamond_aevum/notifications');
  final List<Map<Object?, Object?>> plans = <Map<Object?, Object?>>[];

  bool snoozedOnPhone = false;

  setUp(() {
    plans.clear();
    snoozedOnPhone = false;
    PaydayReminderService.snoozed.value = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      if (call.method == 'schedulePaydayReminders') {
        plans.add(call.arguments as Map<Object?, Object?>);
      }
      switch (call.method) {
        case 'snoozePaydayReminder':
          snoozedOnPhone = true;
        case 'cancelPaydaySnooze':
          snoozedOnPhone = false;
        case 'isPaydaySnoozed':
          return snoozedOnPhone;
      }
      return true;
    });
  });
  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  test('a year of paydays, with short months and today only before 9', () {
    List<DateTime> from(DateTime now, int day) =>
        PaydayReminderService.upcoming(now, day);

    expect(from(DateTime(2026, 12, 29), 15).first, DateTime(2027, 1, 15));
    expect(from(DateTime(2026, 12, 29), 15).length, 12);
    expect(from(DateTime(2027, 1, 15, 8), 15).first, DateTime(2027, 1, 15));
    expect(from(DateTime(2027, 1, 15, 9), 15).first, DateTime(2027, 2, 15));
    expect(
      from(DateTime(2027, 1, 31, 12), 31).take(3),
      <DateTime>[
        DateTime(2027, 2, 28),
        DateTime(2027, 3, 31),
        DateTime(2027, 4, 30),
      ],
    );
  });

  test('the phone follows the settings, without needless calls', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'onboarding_completed_v3': true,
      'payday_day': 27,
      'app_locale_code': 'it',
    });
    final AppSettingsController s = AppSettingsController();
    await s.load();
    final DateTime now = DateTime(2026, 12, 29, 10);
    Future<void> sync() => PaydayReminderService.sync(s, now: now);

    await sync();
    expect(plans.last['dates'], isEmpty, reason: 'notifications not allowed');

    await s.setNotificationsEnabled(true);
    await sync();
    expect((plans.last['dates']! as List<Object?>).first, '2027-01-27');
    expect(plans.last['hour'], 9);
    expect(plans.last['eveningHour'], 20);
    expect(
      plans.last['texts'],
      <String, String>{
        'title': 'Oggi è il giorno dello stipendio',
        'body': AppLocalizationsIt().paydayReminderBody,
        'snoozeLabel': 'Ricordamelo stasera',
        'eveningTitle': AppLocalizationsIt().paydayEveningTitle,
        'eveningBody': AppLocalizationsIt().paydayEveningBody,
      },
    );
    final int calls = plans.length;
    await sync();
    expect(plans.length, calls);

    await s.updateIncomeSetup(paydayDay: 10);
    await sync();
    expect((plans.last['dates']! as List<Object?>).first, '2027-01-10');

    await s.setPaydayReminderEnabled(false);
    await sync();
    expect(plans.last['dates'], isEmpty);
  });

  Future<(AppSettingsController, FinanceController)> payday27() async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'onboarding_completed_v3': true,
      'payday_day': 27,
      'app_locale_code': 'it',
    });
    final AppSettingsController s = AppSettingsController();
    final FinanceController f = FinanceController();
    await s.load();
    await f.load();
    await s.setNotificationsEnabled(true);
    return (s, f);
  }

  Future<void> addIncome(FinanceController f, DateTime date) =>
      f.addTransaction(
        kind: TransactionKind.income,
        amount: 1500,
        categoryId: f.categories
            .firstWhere(
              (FinanceCategory c) => c.kind == TransactionKind.income,
            )
            .id,
        date: date,
      );

  test('put off before 9, today is no longer in the plan', () {
    final DateTime early = DateTime(2027, 1, 27, 8);
    expect(PaydayReminderService.upcoming(early, 27).first,
        DateTime(2027, 1, 27));
    PaydayReminderService.snoozed.value = true;
    expect(PaydayReminderService.upcoming(early, 27).first,
        DateTime(2027, 2, 27));
  });

  test('put off from the notification, forgotten once the income is there',
      () async {
    final (AppSettingsController s, FinanceController f) = await payday27();
    final DateTime now = DateTime(2027, 1, 27, 11);
    snoozedOnPhone = true;
    await PaydayReminderService.refreshSnooze(s, f, now: now);
    expect(PaydayReminderService.snoozed.value, isTrue);

    await addIncome(f, now);
    await PaydayReminderService.refreshSnooze(s, f, now: now);
    expect(PaydayReminderService.snoozed.value, isFalse);
    expect(snoozedOnPhone, isFalse, reason: 'no reminder in the evening');
  });

  testWidgets('the card on Home puts the reminder off and back', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (AppSettingsController s, FinanceController f) = await payday27();
    Future<void> show(DateTime now) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: ListenableBuilder(
              listenable: Listenable.merge(<Listenable>[s, f]),
              builder: (_, _) => PaydayCard(settings: s, finance: f, now: now),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    final Finder title = find.text('Oggi è il giorno dello stipendio');
    final Finder later = find.text('Ricordamelo stasera');
    await show(DateTime(2027, 1, 26, 10));
    expect(title, findsNothing, reason: 'not payday');

    await show(DateTime(2027, 1, 27, 21));
    expect(title, findsOneWidget);
    expect(later, findsNothing, reason: 'the evening has already come');

    await show(DateTime(2027, 1, 27, 10));
    await tester.tap(later);
    await tester.pumpAndSettle();
    expect(snoozedOnPhone, isTrue);
    expect(later, findsNothing);
    expect(find.text(AppLocalizationsIt().paydaySnoozedLabel), findsOneWidget);
    await tester.tap(find.text('Annulla'));
    await tester.pumpAndSettle();
    expect(snoozedOnPhone, isFalse);
    expect(later, findsOneWidget);

    await addIncome(f, DateTime(2027, 1, 27, 10));
    await tester.pumpAndSettle();
    expect(title, findsNothing, reason: 'income recorded');
  });
}
