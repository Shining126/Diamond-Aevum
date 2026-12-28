import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:diamond_aevum/core/services/native_security_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';

const String _passcodeKey = 'security_passcode_hash_v1';
const String _geminiKey = 'ai_gemini_api_key_v1';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel = MethodChannel('diamond_aevum/security');
  final Map<String, String> keychain = <String, String>{};

  setUp(() {
    keychain.clear();
    NativeSecurityService.secureStorageEnabledInTests = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      final Map<Object?, Object?> args =
          call.arguments as Map<Object?, Object?>;
      final String key = args['key']! as String;
      switch (call.method) {
        case 'readSecureValue':
          return keychain[key];
        case 'writeSecureValue':
          keychain[key] = args['value']! as String;
          return true;
        case 'deleteSecureValue':
          keychain.remove(key);
          return true;
      }
      return null;
    });
  });

  tearDown(() {
    NativeSecurityService.secureStorageEnabledInTests = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  /// Loads a new controller, as happens on every app launch.
  Future<AppSettingsController> launch() async {
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    return settings;
  }

  for (final String pin in <String>['2580', '123456']) {
    test('${pin.length}-digit passcode survives restarts but not a reinstall',
        () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final AppSettingsController first = await launch();
      await first.setPasscode(pin);
      await first.setGeminiApiKey('test-key');
      expect(keychain.keys, containsAll(<String>[_passcodeKey, _geminiKey]));

      final AppSettingsController restarted = await launch();
      expect(restarted.passcodeLength, pin.length);
      expect(restarted.hasPasscode, isTrue);
      expect(restarted.verifyPasscode(pin), isTrue);
      expect(restarted.hasGeminiApiKey, isTrue);

      // Reinstall on iOS: preferences are wiped, the Keychain is not.
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final AppSettingsController reinstalled = await launch();
      expect(reinstalled.hasPasscode, isFalse);
      expect(reinstalled.hasGeminiApiKey, isFalse);
      expect(keychain, isEmpty);
    });
  }

  test('updating from 0.2.1 migrates a 6-digit passcode and API key', () async {
    // Without secure storage the controller persists to preferences, like 0.2.1.
    NativeSecurityService.secureStorageEnabledInTests = false;
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController old = await launch();
    await old.setPasscode('123456');
    await old.setGeminiApiKey('test-key');
    NativeSecurityService.secureStorageEnabledInTests = true;

    final AppSettingsController updated = await launch();
    expect(updated.passcodeLength, 6);
    expect(updated.hasPasscode, isTrue);
    expect(updated.verifyPasscode('123456'), isTrue);
    expect(updated.hasGeminiApiKey, isTrue);
    expect(keychain.keys, containsAll(<String>[_passcodeKey, _geminiKey]));
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey(_passcodeKey), isFalse);
    expect(prefs.containsKey(_geminiKey), isFalse);
  });
}
