import 'package:flutter/services.dart';

/// Lightweight zero-dependency bridge to native OS notification permissions and banners:
/// - **iOS**: `UNUserNotificationCenter.requestAuthorization`
/// - **Android**: `POST_NOTIFICATIONS` runtime permission (API 33+)
class NativeNotificationsService {
  NativeNotificationsService._();

  static const MethodChannel _channel =
      MethodChannel('diamond_aevum/notifications');

  /// Triggers the native OS notification permission dialog and returns `true` if granted.
  static Future<bool> requestPermission() async {
    try {
      final bool? granted =
          await _channel.invokeMethod<bool>('requestPermission');
      return granted ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Reads the current notification authorization state from the operating system.
  static Future<bool> getStatus() async {
    try {
      final bool? enabled = await _channel.invokeMethod<bool>('getStatus');
      return enabled ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Replaces the scheduled payday notifications; no [dates] removes them.
  /// Dates are local days written as `yyyy-MM-dd`.
  static Future<bool> schedulePaydayReminders({
    required List<String> dates,
    required int hour,
    required int eveningHour,
    required Map<String, String> texts,
  }) async {
    try {
      return await _channel.invokeMethod<bool>(
            'schedulePaydayReminders',
            <String, Object>{
              'dates': dates,
              'hour': hour,
              'eveningHour': eveningHour,
              'texts': texts,
            },
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Puts the payday reminder off until the evening.
  static Future<bool> snoozePaydayReminder() => _ask('snoozePaydayReminder');

  static Future<bool> cancelPaydaySnooze() => _ask('cancelPaydaySnooze');

  static Future<bool> isPaydaySnoozed() => _ask('isPaydaySnoozed');

  static Future<bool> _ask(String method) async {
    try {
      return await _channel.invokeMethod<bool>(method) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Posts an immediate local notification (e.g. when background AI receipt scanning completes).
  static Future<void> showLocalNotification({
    required String title,
    required String body,
  }) async {
    try {
      await _channel.invokeMethod<bool>(
        'showLocalNotification',
        <String, Object>{
          'title': title,
          'body': body,
        },
      );
    } on MissingPluginException {
      // Ignored in test environments.
    } on PlatformException {
      // Ignored if notifications are suppressed by the OS.
    }
  }
}
