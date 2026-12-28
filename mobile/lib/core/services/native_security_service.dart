import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'app_logger.dart';

class DeviceSecurityCapabilities {
  const DeviceSecurityCapabilities({
    required this.biometricsSupported,
    required this.biometricsAvailable,
    required this.biometricsEnrolled,
    required this.biometryType,
    required this.biometricStatus,
    required this.shakeSupported,
  });

  /// `true` when the device includes biometric hardware (fingerprint sensor,
  /// Face ID, or Touch ID), even if no biometric credential is enrolled yet.
  final bool biometricsSupported;

  /// `true` when biometric hardware is present and at least one credential is enrolled.
  final bool biometricsAvailable;

  /// `true` when at least one biometric credential is registered on the device.
  final bool biometricsEnrolled;

  /// `'faceId' | 'touchId' | 'fingerprint' | 'biometric' | 'none'`
  final String biometryType;

  /// Native diagnostic status code (e.g. `BIOMETRIC_SUCCESS`, `BIOMETRIC_ERROR_NONE_ENROLLED`).
  final String biometricStatus;

  final bool shakeSupported;

  static const DeviceSecurityCapabilities unsupported =
      DeviceSecurityCapabilities(
    biometricsSupported: false,
    biometricsAvailable: false,
    biometricsEnrolled: false,
    biometryType: 'none',
    biometricStatus: 'UNSUPPORTED',
    shakeSupported: false,
  );
}

/// Native bridge for biometric authentication (Face ID, Touch ID, Android BiometricPrompt),
/// device shake gestures, privacy shields, and hardware-backed secret storage
/// (Android Keystore AES-256-GCM / iOS Keychain).
class NativeSecurityService {
  NativeSecurityService._();

  static const MethodChannel _channel =
      MethodChannel('diamond_aevum/security');
  static final List<VoidCallback> _shakeListeners = <VoidCallback>[];
  static bool _handlerRegistered = false;
  static int _activeAuthCount = 0;

  /// `true` while an OS biometric authentication dialog is actively displayed.
  static bool get isAuthenticating => _activeAuthCount > 0;

  static void _ensureHandler() {
    if (_handlerRegistered) return;
    _handlerRegistered = true;
    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'onShake') {
        AppLogger.instance.info('SECURITY', 'Device shake detected');
        for (final VoidCallback cb in List<VoidCallback>.from(_shakeListeners)) {
          cb();
        }
      }
    });
  }

  static void addShakeListener(VoidCallback callback) {
    _ensureHandler();
    if (!_shakeListeners.contains(callback)) {
      _shakeListeners.add(callback);
    }
  }

  static void removeShakeListener(VoidCallback callback) {
    _shakeListeners.remove(callback);
  }

  static Future<DeviceSecurityCapabilities> getCapabilities() async {
    try {
      final Map<Object?, Object?>? raw =
          await _channel.invokeMapMethod<Object?, Object?>('getCapabilities');
      if (raw == null) return DeviceSecurityCapabilities.unsupported;
      final bool available = raw['biometricsAvailable'] as bool? ?? false;
      final bool supported =
          raw['biometricsSupported'] as bool? ?? available;
      final bool enrolled =
          raw['biometricsEnrolled'] as bool? ?? available;
      final String type = raw['biometryType'] as String? ?? 'none';
      final String status =
          raw['biometricStatus'] as String? ?? (available ? 'OK' : 'UNAVAILABLE');
      final bool shake = raw['shakeSupported'] as bool? ?? false;

      AppLogger.instance.info(
        'BIOMETRICS',
        'Capabilities: supported=$supported, available=$available, enrolled=$enrolled, type=$type, status=$status, shake=$shake',
      );
      return DeviceSecurityCapabilities(
        biometricsSupported: supported,
        biometricsAvailable: available,
        biometricsEnrolled: enrolled,
        biometryType: type,
        biometricStatus: status,
        shakeSupported: shake,
      );
    } on MissingPluginException {
      return DeviceSecurityCapabilities.unsupported;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'BIOMETRICS',
        'getCapabilities PlatformException: ${e.code} ${e.message}',
      );
      return DeviceSecurityCapabilities.unsupported;
    }
  }

  static Future<void> setPrivacyShieldEnabled(bool enabled) async {
    try {
      await _channel.invokeMethod<void>(
        'setPrivacyShieldEnabled',
        <String, Object>{'enabled': enabled},
      );
    } on MissingPluginException {
      // Ignored in headless test environments without native platform channels.
    } on PlatformException {
      // Ignored if window flags cannot be updated.
    }
  }

  /// Lets tests that mock the security channel exercise secure storage calls.
  @visibleForTesting
  static bool secureStorageEnabledInTests = false;

  static bool get _isFlutterTestEnvironment =>
      !secureStorageEnabledInTests &&
      !kIsWeb &&
      Platform.environment.containsKey('FLUTTER_TEST');

  /// Reads a value from native hardware-backed storage (Android Keystore / iOS Keychain).
  /// Returns `null` if missing or when running inside the headless `flutter_tester` harness.
  static Future<String?> readSecureValue(String key) async {
    if (_isFlutterTestEnvironment) return null;
    try {
      return await _channel.invokeMethod<String>(
        'readSecureValue',
        <String, Object>{'key': key},
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Writes a value to native hardware-backed storage.
  /// Returns `true` when persisted natively, or `false` if unavailable (e.g. headless tests).
  static Future<bool> writeSecureValue(String key, String value) async {
    if (_isFlutterTestEnvironment) return false;
    try {
      final bool? ok = await _channel.invokeMethod<bool>(
        'writeSecureValue',
        <String, Object>{'key': key, 'value': value},
      );
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Deletes a value from native hardware-backed storage.
  static Future<bool> deleteSecureValue(String key) async {
    if (_isFlutterTestEnvironment) return false;
    try {
      final bool? ok = await _channel.invokeMethod<bool>(
        'deleteSecureValue',
        <String, Object>{'key': key},
      );
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> authenticate({
    required String reason,
    required String cancelLabel,
  }) async {
    _activeAuthCount++;
    try {
      AppLogger.instance.info('BIOMETRICS', 'Prompting biometric authentication');
      final bool? ok = await _channel.invokeMethod<bool>(
        'authenticate',
        <String, Object>{
          'reason': reason,
          'cancelLabel': cancelLabel,
        },
      );
      final bool success = ok ?? false;
      AppLogger.instance.info('BIOMETRICS', 'Authentication result: $success');
      return success;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'BIOMETRICS',
        'authenticate PlatformException: ${e.code} ${e.message}',
      );
      return false;
    } finally {
      _activeAuthCount--;
    }
  }
}
