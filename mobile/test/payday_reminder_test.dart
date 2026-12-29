import 'package:diamond_aevum/core/services/payday_reminder_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel = MethodChannel('diamond_aevum/notifications');
  final List<Map<Object?, Object?>> plans = <Map<Object?, Object?>>[];

  setUp(() {
    plans.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      if (call.method == 'schedulePaydayReminders') {
        plans.add(call.arguments as Map<Object?, Object?>);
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
    expect(plans.last['title'], 'Oggi è il giorno dello stipendio');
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
}
