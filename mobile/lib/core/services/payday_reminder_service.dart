import 'dart:async';
import 'dart:ui';

import '../../l10n/app_localizations.dart';
import '../state/app_settings_controller.dart';
import '../utils/payday_cycle.dart';
import 'app_logger.dart';
import 'native_notifications_service.dart';

/// Keeps the phone's scheduled payday notifications in step with the settings.
/// They are handed to the system in advance, so the app need not be running.
class PaydayReminderService {
  PaydayReminderService._();

  /// Local hour of the notification.
  static const int hour = 9;

  /// How many paydays are scheduled each time: a year, renewed whenever the
  /// app is opened.
  static const int _count = 12;

  static String? _lastPlan;

  /// The next paydays whose notification time is still to come.
  static List<DateTime> upcoming(DateTime now, int paydayDay) {
    final DateTime start = PaydayCycle.forDate(now, paydayDay).start;
    final bool todayStillAhead =
        start == PaydayCycle.dateOnly(now) && now.hour < hour;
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
    final String title = l10n.paydayReminderTitle;
    final String body = l10n.paydayReminderBody;

    final String plan = '${dates.join(',')}|$title|$body';
    if (plan == _lastPlan) return;
    _lastPlan = plan;
    final bool ok = await NativeNotificationsService.schedulePaydayReminders(
      dates: dates,
      hour: hour,
      title: title,
      body: body,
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
