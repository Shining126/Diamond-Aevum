import 'core/config/app_version.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/diamond_aevum_app.dart';
import 'core/services/app_logger.dart';
import 'core/state/app_settings_controller.dart';
import 'core/state/finance_controller.dart';

/// Application entrypoint: initializes Flutter bindings, enables edge-to-edge
/// system chrome, configures global error logging, preloads persisted user
/// settings and finance state, and launches [DiamondAevumApp].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      const <String>['Inter'],
      await rootBundle.loadString('assets/fonts/OFL.txt'),
    );
  });
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await AppLogger.instance.init();
  AppLogger.instance.info(
    'APP',
    'Launch Diamond-Aevum v${AppVersion.name}+${AppVersion.build} on ${defaultTargetPlatform.name}',
  );

  FlutterError.onError = (FlutterErrorDetails details) {
    AppLogger.instance.error(
      'FLUTTER',
      details.exceptionAsString(),
    );
    FlutterError.presentError(details);
  };

  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    AppLogger.instance.error('RUNTIME', error.toString());
    return false;
  };

  final AppSettingsController settings = AppSettingsController();
  final FinanceController finance = FinanceController();
  final Future<void> loading = Future.wait<void>(<Future<void>>[
    settings.load(),
    finance.load(),
  ]).then((_) {
    AppLogger.instance.info(
      'APP',
      'State loaded: onboarding=${settings.onboardingCompleted}, hasPin=${settings.hasPasscode}(${settings.passcodeLength}d), timeout=${settings.passcodeTimeoutSeconds}s, bio=${settings.biometricsEnabled}, debug=${settings.debugMode}',
    );
  });
  // A slow reading goes on behind the skeleton of the Home page.
  await Future.any<void>(<Future<void>>[
    loading,
    Future<void>.delayed(const Duration(milliseconds: 400)),
  ]);

  runApp(
    DiamondAevumApp(
      settingsController: settings,
      financeController: finance,
    ),
  );
}
