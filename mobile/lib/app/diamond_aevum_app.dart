import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/services/app_logger.dart';
import '../core/services/native_calendar_service.dart';
import '../core/services/native_file_service.dart';
import '../core/services/native_notifications_service.dart';
import '../core/services/native_permissions_service.dart';
import '../core/services/native_security_service.dart';
import '../core/state/app_settings_controller.dart';
import '../core/state/finance_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/notifications/notification_permission_screen.dart';
import '../features/onboarding/onboarding_wizard_screen.dart';
import '../features/security/app_lock_screen.dart';
import '../features/shell/main_shell.dart';
import '../l10n/app_localizations.dart';

/// Osservatore globale delle route: permette a `MainShell` di nascondere
/// istantaneamente la `UITabBar` nativa iOS Liquid Glass ogni volta che viene
/// aperto un modal bottom sheet, un picker, un dialog o una schermata sopra.
final RouteObserver<ModalRoute<void>> appRouteObserver =
    RouteObserver<ModalRoute<void>>();

/// Root widget di **Diamond-Aevum v0.1.0**:
/// - 9 temi Chiari + 9 temi Scuri in cache statica (cambio istantaneo zero lag)
/// - Gestione blocco PIN / Face ID / Touch ID all'avvio e al ritorno dal background
/// - Ascolto shake nativo per nascondere/mostrare gli importi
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

class _DiamondAevumAppState extends State<DiamondAevumApp>
    with WidgetsBindingObserver {
  late final AppSettingsController _settings;
  late final FinanceController _finance;
  late final bool _ownsSettings;
  late final bool _ownsFinance;

  bool _locked = false;
  bool _initialLockEvaluated = false;
  bool? _lastPrivacyShieldState;
  DateTime? _backgroundedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ownsSettings = widget.settingsController == null;
    _ownsFinance = widget.financeController == null;
    _settings = widget.settingsController ?? AppSettingsController();
    _finance = widget.financeController ?? FinanceController();
    _settings.addListener(_onSettingsChanged);
    if (!_settings.isLoaded) {
      _settings.load();
    } else {
      _evaluateInitialLock();
    }
    if (!_finance.isLoaded) _finance.load();
    NativeSecurityService.addShakeListener(_handleShake);
  }

  void _onSettingsChanged() {
    if (_settings.isLoaded && !_initialLockEvaluated) {
      _evaluateInitialLock();
    }
    _syncPrivacyShield();
  }

  void _syncPrivacyShield() {
    if (!_settings.isLoaded) return;
    final bool shouldShield = _settings.onboardingCompleted &&
        _settings.hasPasscode &&
        _settings.passcodeTimeoutSeconds == 0;
    if (_lastPrivacyShieldState != shouldShield) {
      _lastPrivacyShieldState = shouldShield;
      NativeSecurityService.setPrivacyShieldEnabled(shouldShield);
    }
  }

  void _evaluateInitialLock() {
    _initialLockEvaluated = true;
    _syncPrivacyShield();
    _syncStartupNotificationStatus();
    if (_settings.onboardingCompleted && _settings.hasPasscode && !_locked) {
      if (mounted) {
        setState(() => _locked = true);
      } else {
        _locked = true;
      }
    }
  }

  Future<void> _syncStartupNotificationStatus() async {
    final bool osEnabled = await NativeNotificationsService.getStatus();
    if (!mounted) return;
    if (osEnabled != _settings.notificationsEnabled) {
      await _settings.setNotificationsEnabled(osEnabled);
    }
  }

  void _handleShake() {
    if (!_settings.isLoaded || !_settings.onboardingCompleted) return;
    if (_locked || !_settings.shakeToHideEnabled) return;
    HapticFeedback.heavyImpact();
    _settings.toggleAmountsHidden();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_settings.onboardingCompleted || !_settings.hasPasscode) return;
    if (NativeSecurityService.isAuthenticating ||
        NativeFileService.isExternalFlowActive ||
        NativePermissionsService.isRequestingPermission ||
        NativeCalendarService.isRequestingPermission) {
      return;
    }

    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      if (_settings.passcodeTimeoutSeconds == 0 && !_locked) {
        _backgroundedAt ??= DateTime.now();
        AppLogger.instance.info(
          'SECURITY',
          'App locked immediately on ${state.name}',
        );
        setState(() => _locked = true);
      }
    } else if (state == AppLifecycleState.paused) {
      _backgroundedAt = DateTime.now();
      if (_settings.passcodeTimeoutSeconds == 0 && !_locked) {
        AppLogger.instance.info('SECURITY', 'App locked immediately on pause');
        setState(() => _locked = true);
      }
    } else if (state == AppLifecycleState.resumed) {
      final DateTime? pausedAt = _backgroundedAt;
      _backgroundedAt = null;
      if (pausedAt != null) {
        final int elapsedSec = DateTime.now().difference(pausedAt).inSeconds;
        if (_settings.passcodeTimeoutSeconds == 0 ||
            elapsedSec >= _settings.passcodeTimeoutSeconds) {
          AppLogger.instance.info(
            'SECURITY',
            'App locked on resume (elapsed=${elapsedSec}s, timeout=${_settings.passcodeTimeoutSeconds}s)',
          );
          if (!_locked) setState(() => _locked = true);
        }
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    NativeSecurityService.removeShakeListener(_handleShake);
    _settings.removeListener(_onSettingsChanged);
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
        final bool showLock = ready &&
            _settings.onboardingCompleted &&
            _settings.hasPasscode &&
            _locked;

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
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 460),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (Widget child, Animation<double> animation) {
              final Animation<Offset> slide = Tween<Offset>(
                begin: const Offset(0, 0.045),
                end: Offset.zero,
              ).animate(animation);
              final Animation<double> scale = Tween<double>(
                begin: 0.965,
                end: 1.0,
              ).animate(animation);
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: slide,
                  child: ScaleTransition(
                    scale: scale,
                    child: child,
                  ),
                ),
              );
            },
            child: !ready
                ? const Scaffold(
                    key: ValueKey<String>('boot-loader'),
                    body: Center(child: CircularProgressIndicator()),
                  )
                : showLock
                    ? AppLockScreen(
                        key: const ValueKey<String>('app-lock'),
                        settings: _settings,
                        onUnlocked: () => setState(() => _locked = false),
                      )
                    : !_settings.onboardingCompleted
                        ? OnboardingWizardScreen(
                            key: const ValueKey<String>('onboarding-wizard'),
                            settings: _settings,
                            finance: _finance,
                          )
                        : _settings.shouldShowNotificationPrompt
                            ? NotificationPermissionScreen(
                                key: const ValueKey<String>(
                                  'notification-primer',
                                ),
                                settings: _settings,
                              )
                            : MainShell(
                                key: const ValueKey<String>('main-shell'),
                                settings: _settings,
                                finance: _finance,
                              ),
          ),
        );
      },
    );
  }
}
