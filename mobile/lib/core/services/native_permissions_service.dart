import 'package:flutter/services.dart';

import 'app_logger.dart';

/// Native platform bridge for **Camera** and **Photo Gallery** runtime permissions
/// and system settings deep links on iOS and Android.
class NativePermissionsService {
  NativePermissionsService._();

  static const MethodChannel _channel =
      MethodChannel('diamond_aevum/permissions');
  static int _activePrompts = 0;

  static bool get isRequestingPermission => _activePrompts > 0;

  static Future<bool> getCameraStatus() async {
    try {
      return await _channel.invokeMethod<bool>('getCameraStatus') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'PERMISSIONS',
        'getCameraStatus error: ${e.code} ${e.message}',
      );
      return false;
    }
  }

  static Future<bool> requestCameraPermission() async {
    _activePrompts++;
    try {
      final bool granted =
          await _channel.invokeMethod<bool>('requestCameraPermission') ?? false;
      AppLogger.instance.info(
        'PERMISSIONS',
        'Camera permission request -> granted=$granted',
      );
      return granted;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'PERMISSIONS',
        'requestCameraPermission error: ${e.code} ${e.message}',
      );
      return false;
    } finally {
      _activePrompts--;
    }
  }

  static Future<bool> getGalleryStatus() async {
    try {
      return await _channel.invokeMethod<bool>('getGalleryStatus') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'PERMISSIONS',
        'getGalleryStatus error: ${e.code} ${e.message}',
      );
      return false;
    }
  }

  static Future<bool> requestGalleryPermission() async {
    _activePrompts++;
    try {
      final bool granted =
          await _channel.invokeMethod<bool>('requestGalleryPermission') ??
              false;
      AppLogger.instance.info(
        'PERMISSIONS',
        'Gallery permission request -> granted=$granted',
      );
      return granted;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'PERMISSIONS',
        'requestGalleryPermission error: ${e.code} ${e.message}',
      );
      return false;
    } finally {
      _activePrompts--;
    }
  }

  static Future<void> openNotificationSettings() async {
    try {
      AppLogger.instance.info('PERMISSIONS', 'Opening OS notification settings');
      await _channel.invokeMethod<bool>('openNotificationSettings');
    } on MissingPluginException {
      // Ignored in test environments.
    } on PlatformException {
      // Ignored if settings intent cannot be resolved.
    }
  }

  static Future<void> openAppSettings() async {
    try {
      AppLogger.instance.info('PERMISSIONS', 'Opening OS app settings');
      await _channel.invokeMethod<bool>('openAppSettings');
    } on MissingPluginException {
      // Ignored in test environments.
    } on PlatformException {
      // Ignored if settings intent cannot be resolved.
    }
  }
}
