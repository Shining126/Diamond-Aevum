import 'package:flutter/services.dart';

/// Bridge leggero senza dipendenze esterne verso i permessi notifiche nativi:
/// - **iOS**: `UNUserNotificationCenter.requestAuthorization`
/// - **Android**: `POST_NOTIFICATIONS` runtime permission (API 33+)
class NativeNotificationsService {
  NativeNotificationsService._();

  static const MethodChannel _channel =
      MethodChannel('diamond_aevum/notifications');

  /// Apre il prompt di sistema nativo (iOS / Android) e restituisce `true` se concesso.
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

  /// Legge lo stato attuale del permesso notifiche dal sistema operativo.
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

  /// Mostra una notifica locale nativa immediata (es. fine scansione scontrino AI).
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
      // Ignora su test
    } on PlatformException {
      // Ignora
    }
  }
}
