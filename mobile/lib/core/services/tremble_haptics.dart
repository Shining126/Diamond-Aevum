import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Pulses of the opening animation. Android's ready-made effects do not grow in
/// a reliable order from phone to phone, so there the strength is set directly.
class TrembleHaptics {
  TrembleHaptics._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/haptics');

  /// [strength] from 0 to 1.
  static Future<void> pulse(double strength) async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        final bool? done = await _channel.invokeMethod<bool>(
          'pulse',
          <String, Object>{'strength': strength.clamp(0.0, 1.0)},
        );
        if (done ?? false) return;
      } on MissingPluginException {
        // Falls back to the standard effect.
      } on PlatformException {
        // Same.
      }
    }
    await HapticFeedback.mediumImpact();
  }
}
