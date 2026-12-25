import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/diamond_aevum_app.dart';
import 'core/state/app_settings_controller.dart';
import 'core/state/finance_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  final AppSettingsController settings = AppSettingsController();
  final FinanceController finance = FinanceController();
  await Future.wait<void>(<Future<void>>[
    settings.load(),
    finance.load(),
  ]);

  runApp(
    DiamondAevumApp(
      settingsController: settings,
      financeController: finance,
    ),
  );
}
