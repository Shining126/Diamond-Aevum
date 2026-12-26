import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/state/app_settings_controller.dart';
import '../core/state/finance_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/notifications/notification_permission_screen.dart';
import '../features/onboarding/onboarding_wizard_screen.dart';
import '../features/shell/main_shell.dart';
import '../l10n/app_localizations.dart';

/// Osservatore globale delle route: permette a `MainShell` di nascondere
/// istantaneamente la `UITabBar` nativa iOS Liquid Glass ogni volta che viene
/// aperto un modal bottom sheet, un picker, un dialog o una schermata sopra.
final RouteObserver<ModalRoute<void>> appRouteObserver =
    RouteObserver<ModalRoute<void>>();

/// Root widget di **Diamond-Aevum v0.0.3**:
/// - Usa temi statici in cache (`AppTheme.light` / `AppTheme.dark`) con font **Inter**
/// - `themeAnimationDuration: Duration.zero` per cambio istantaneo Chiaro/Scuro senza lag
/// - Ascolta solo `_settings` a livello di `MaterialApp` (le modifiche ai dati finanziari
///   aggiornano solo `MainShell` senza ricostruire l'albero principale).
class DiamondAevumApp extends StatefulWidget {
  const DiamondAevumApp({
    super.key,
    this.settingsController,
    this.financeController,
  });

  final AppSettingsController? settingsController;
  final FinanceController? financeController;

  @override
  State<DiamondAevumApp> createState() => _DiamondAevumAppState();
}

class _DiamondAevumAppState extends State<DiamondAevumApp> {
  late final AppSettingsController _settings;
  late final FinanceController _finance;
  late final bool _ownsSettings;
  late final bool _ownsFinance;

  @override
  void initState() {
    super.initState();
    _ownsSettings = widget.settingsController == null;
    _ownsFinance = widget.financeController == null;
    _settings = widget.settingsController ?? AppSettingsController();
    _finance = widget.financeController ?? FinanceController();
    if (!_settings.isLoaded) _settings.load();
    if (!_finance.isLoaded) _finance.load();
  }

  @override
  void dispose() {
    if (_ownsSettings) _settings.dispose();
    if (_ownsFinance) _finance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _settings,
      builder: (BuildContext context, Widget? _) {
        final bool ready = _settings.isLoaded;

        return MaterialApp(
          title: 'Diamond Aevum',
          debugShowCheckedModeBanner: false,
          navigatorObservers: <NavigatorObserver>[appRouteObserver],
          locale: _settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          themeMode: _settings.themeMode,
          theme: AppTheme.lightFor(_settings.lightThemeId),
          darkTheme: AppTheme.darkFor(_settings.darkThemeId),
          themeAnimationDuration: Duration.zero,
          builder: (BuildContext context, Widget? child) {
            final Brightness brightness = Theme.of(context).brightness;
            final SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: Colors.transparent,
              statusBarIconBrightness: brightness == Brightness.dark
                  ? Brightness.light
                  : Brightness.dark,
              systemNavigationBarIconBrightness: brightness == Brightness.dark
                  ? Brightness.light
                  : Brightness.dark,
            );
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: overlayStyle,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: !ready
              ? const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                )
              : !_settings.onboardingCompleted
                  ? OnboardingWizardScreen(
                      key: const ValueKey<String>('onboarding-wizard'),
                      settings: _settings,
                      finance: _finance,
                    )
                  : !_settings.notificationPromptSeen
                      ? NotificationPermissionScreen(
                          key: const ValueKey<String>('notification-primer'),
                          settings: _settings,
                        )
                      : MainShell(
                          key: const ValueKey<String>('main-shell'),
                          settings: _settings,
                          finance: _finance,
                        ),
        );
      },
    );
  }
}
