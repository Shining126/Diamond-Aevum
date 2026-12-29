import 'package:flutter/services.dart';

/// Shows Apple's own alert (`UIAlertController`), which iOS 26 draws in Liquid
/// Glass and earlier versions in their own style. iOS only.
class NativeAlertService {
  NativeAlertService._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/alerts');

  /// Completes with `true` once the alert is closed, or with `false` right away
  /// if it could not be shown, so that the caller can use a Flutter dialog.
  static Future<bool> show({
    required String title,
    required String message,
    required String button,
    required bool dark,
  }) async {
    try {
      return await _channel.invokeMethod<bool>(
            'show',
            <String, Object>{
              'title': title,
              'message': message,
              'button': button,
              'dark': dark,
            },
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
