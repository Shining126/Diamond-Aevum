import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';
import '../models/finance_models.dart';
import '../state/app_settings_controller.dart';
import '../state/finance_controller.dart';
import '../utils/payday_cycle.dart';
import 'app_logger.dart';
import 'native_notifications_service.dart';

/// Keeps the phone's scheduled payday notifications in step with the settings.
/// They are handed to the system in advance, so the app need not be running.
class PaydayReminderService {
  PaydayReminderService._();

  /// Local hour of the notification.
  static const int hour = 9;

  /// When a reminder that was put off comes back.
  static const int eveningHour = 20;

  /// Whether today's reminder will come back in the evening. It can also be put
  /// off from the notification, so it is read again whenever the app opens.
  static final ValueNotifier<bool> snoozed = ValueNotifier<bool>(false);

  /// How many paydays are scheduled each time: a year, renewed whenever the
  /// app is opened.
  static const int _count = 12;

  static String? _lastPlan;

  /// It is payday, and no income has been recorded today.
  static bool awaitsIncome(
    AppSettingsController settings,
    FinanceController finance,
    DateTime now,
  ) =>
      settings.paydayReminderEnabled &&
      PaydayCycle.forDate(now, settings.paydayDay).isPaydayDate(now) &&
      !finance.transactions.any(
        (FinanceTransaction t) =>
            t.kind == TransactionKind.income &&
            PaydayCycle.dateOnly(t.date) == PaydayCycle.dateOnly(now),
      );

  static Future<void> snooze(AppSettingsController settings) async {
    if (!await NativeNotificationsService.snoozePaydayReminder()) return;
    snoozed.value = true;
    // Before 9 the morning notification is still ahead: it would be one too many.
    await sync(settings);
  }

  static Future<void> cancelSnooze(AppSettingsController settings) async {
    await NativeNotificationsService.cancelPaydaySnooze();
    snoozed.value = false;
    await sync(settings);
  }

  /// Called when the app opens, and when transactions change: with the income
  /// recorded there is nothing left to remind.
  static Future<void> refreshSnooze(
    AppSettingsController settings,
    FinanceController finance, {
    DateTime? now,
  }) async {
    snoozed.value = await NativeNotificationsService.isPaydaySnoozed();
    if (snoozed.value &&
        finance.isLoaded &&
        !awaitsIncome(settings, finance, now ?? DateTime.now())) {
      await cancelSnooze(settings);
    }
  }

  /// The next paydays whose notification time is still to come.
  static List<DateTime> upcoming(DateTime now, int paydayDay) {
    final DateTime start = PaydayCycle.forDate(now, paydayDay).start;
    final bool todayStillAhead =
        start == PaydayCycle.dateOnly(now) &&
            now.hour < hour &&
            !snoozed.value;
    return <DateTime>[
      for (int i = 0; i < _count; i++)
        PaydayCycle.forDate(
          now,
          paydayDay,
          monthOffset: todayStillAhead ? i : i + 1,
        ).start,
    ];
  }

  /// Safe to call often: nothing happens unless the plan has changed.
  static Future<void> sync(
    AppSettingsController settings, {
    DateTime? now,
  }) async {
    if (!settings.isLoaded) return;
    final bool active = settings.onboardingCompleted &&
        settings.notificationsEnabled &&
        settings.paydayReminderEnabled;
    final List<String> dates = <String>[
      if (active)
        for (final DateTime d
            in upcoming(now ?? DateTime.now(), settings.paydayDay))
          d.toIso8601String().substring(0, 10),
    ];
    final AppLocalizations l10n = _texts(settings.locale);
    final Map<String, String> texts = <String, String>{
      'title': l10n.paydayReminderTitle,
      'body': l10n.paydayReminderBody,
      'snoozeLabel': l10n.paydaySnoozeAction,
      'eveningTitle': l10n.paydayEveningTitle,
      'eveningBody': l10n.paydayEveningBody,
    };

    final String plan = '${dates.join(',')}|$texts';
    if (plan == _lastPlan) return;
    _lastPlan = plan;
    final bool ok = await NativeNotificationsService.schedulePaydayReminders(
      dates: dates,
      hour: hour,
      eveningHour: eveningHour,
      texts: texts,
    );
    if (!ok) {
      if (_lastPlan == plan) _lastPlan = null;
      return;
    }
    AppLogger.instance.info(
      'NOTIFICATIONS',
      dates.isEmpty
          ? 'Payday reminders off'
          : 'Payday reminders scheduled, next ${dates.first}',
    );
  }

  /// Notifications are written in advance, outside the widget tree.
  static AppLocalizations _texts(Locale? chosen) {
    for (final Locale locale in <Locale>[
      ?chosen,
      ...PlatformDispatcher.instance.locales,
    ]) {
      if (AppLocalizations.delegate.isSupported(locale)) {
        return lookupAppLocalizations(Locale(locale.languageCode));
      }
    }
    return lookupAppLocalizations(AppLocalizations.supportedLocales.first);
  }
}
