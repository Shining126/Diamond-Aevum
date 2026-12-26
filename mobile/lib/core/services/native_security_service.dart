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

  /// `true` se il dispositivo ha hardware biometrico (es. sensore impronte Pixel,
  /// Face ID o Touch ID), anche qualora l'utente non abbia ancora registrato
  /// un'impronta nelle impostazioni di sistema.
  final bool biometricsSupported;

  /// `true` se la biometria è presente E pronta all'uso (almeno un'impronta/volto registrato).
  final bool biometricsAvailable;

  /// `true` se risulta registrata almeno una credenziale biometrica.
  final bool biometricsEnrolled;

  /// `'faceId' | 'touchId' | 'fingerprint' | 'biometric' | 'none'`
  final String biometryType;

  /// Codice diagnostico nativo (es. `BIOMETRIC_SUCCESS`, `BIOMETRIC_ERROR_NONE_ENROLLED`).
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

/// Bridge nativo verso biometria (Face ID / Touch ID / Android BiometricPrompt)
/// e rilevamento shake (UIWindow.motionEnded su iOS, Accelerometer su Android).
class NativeSecurityService {
  NativeSecurityService._();

  static const MethodChannel _channel =
      MethodChannel('diamond_aevum/security');
  static final List<VoidCallback> _shakeListeners = <VoidCallback>[];
  static bool _handlerRegistered = false;
  static int _activeAuthCount = 0;

  /// `true` mentre è attivo il prompt di sistema Face ID / Touch ID / BiometricPrompt.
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
      // Ignora su piattaforme di test
    } on PlatformException {
      // Ignora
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
