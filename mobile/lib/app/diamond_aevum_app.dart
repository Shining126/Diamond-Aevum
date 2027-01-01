import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/widgets/app_toast.dart';
import '../core/icons/pixii_icons.dart';
import '../core/services/app_logger.dart';
import '../core/services/home_widget_service.dart';
import '../core/services/native_calendar_service.dart';
import '../core/services/native_file_service.dart';
import '../core/services/native_notifications_service.dart';
import '../core/services/native_permissions_service.dart';
import '../core/services/native_security_service.dart';
import '../core/services/payday_reminder_service.dart';
import '../core/services/site_service.dart';
import '../core/state/app_settings_controller.dart';
import '../core/state/finance_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/notifications/notification_permission_screen.dart';
import '../features/onboarding/onboarding_wizard_screen.dart';
import '../features/onboarding/usage_count_screen.dart';
import '../features/security/app_lock_screen.dart';
import '../features/settings/widgets/data_erase_overlay.dart';
import '../features/shell/main_shell.dart';
import '../features/shell/widgets/shell_skeleton.dart';
import '../l10n/app_localizations.dart';
import 'app_route_observer.dart';

/// Root application widget for **Diamond-Aevum**:
/// - Pre-built static cache of 9 Light + 9 Dark editorial themes (zero-lag switching)
/// - App-level passcode & Face ID / Touch ID / Fingerprint lock on startup and resume
/// - Native accelerometer shake listener for instant monetary privacy masking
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
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late final AppSettingsController _settings;
  late final FinanceController _finance;
  late final bool _ownsSettings;
  late final bool _ownsFinance;

  bool _locked = false;

  /// `1` = lock screen fully shown. It appears at once, so nothing can be read
  /// on resume, and only fades away when unlocking.
  late final AnimationController _lockVisibility = AnimationController(
    vsync: this,
    duration: Duration.zero,
    reverseDuration: const Duration(milliseconds: 420),
  )..addStatusListener((AnimationStatus status) {
      // The iOS tab bar comes back only once the lock screen is gone.
      if (status.isDismissed && mounted) setState(() {});
    });

  /// Changes at every lock, so each one starts from an empty keypad.
  int _lockGeneration = 0;

  /// Until the first unlock no user data is built behind the lock screen.
  bool _contentAllowed = false;
  bool _eraseRunning = false;
  bool _financeReady = false;

  /// The page that takes the skeleton's place fades in without moving.
  bool _skeletonShown = false;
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
    _finance.addListener(_onFinanceChanged);
    if (!_settings.isLoaded) {
      _settings.load();
    } else {
      _evaluateInitialLock();
    }
    _financeReady = _finance.isLoaded;
    if (!_financeReady) _finance.load();
    NativeSecurityService.addShakeListener(_handleShake);
    HomeWidgetService.listen();
  }

  void _onSettingsChanged() {
    if (_settings.isLoaded && !_initialLockEvaluated) {
      _evaluateInitialLock();
    }
    _syncPrivacyShield();
    PaydayReminderService.sync(_settings);
    HomeWidgetService.sync(_settings, _finance);
  }

  Future<void> _refreshPayday() async {
    await PaydayReminderService.refreshSnooze(_settings, _finance);
    await PaydayReminderService.sync(_settings);
  }

  void _onFinanceChanged() {
    if (!_financeReady && _finance.isLoaded) {
      setState(() => _financeReady = true);
    }
    HomeWidgetService.sync(_settings, _finance);
    if (PaydayReminderService.snoozed.value) {
      PaydayReminderService.refreshSnooze(_settings, _finance);
    }
  }

  void _setLocked(bool locked) {
    if (_locked == locked) return;
    void apply() {
      _locked = locked;
      if (locked) {
        _lockGeneration++;
        _lockVisibility.value = 1;
      } else {
        _contentAllowed = true;
        _lockVisibility.reverse();
      }
    }

    mounted ? setState(apply) : apply();
  }

  /// While locked, Android's back button must not reach the pages underneath.
  /// This observer is registered before the Navigator's, so it is asked first.
  @override
  Future<bool> didPopRoute() async => _locked || _eraseRunning;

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
    _refreshPayday();
    SiteService.countUsage(_settings);
    HomeWidgetService.sync(_settings, _finance);
    if (_settings.onboardingCompleted && _settings.hasPasscode) {
      _setLocked(true);
    } else {
      _contentAllowed = true;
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
    final OverlayState? overlay = appRouteObserver.navigator?.overlay;
    if (overlay == null) return;
    final AppLocalizations l10n = AppLocalizations.of(overlay.context);
    final bool hidden = _settings.amountsHidden;
    showOverlayToast(
      overlay,
      hidden ? l10n.amountsHiddenToast : l10n.amountsShownToast,
      icon: hidden ? PixiiIcons.eyeSlash : PixiiIcons.eye,
      duration: const Duration(milliseconds: 1600),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPayday();
      if (_settings.isLoaded) SiteService.countUsage(_settings);
      if (_finance.isLoaded) _finance.registerDueRecurring();
      HomeWidgetService.sync(_settings, _finance);
    }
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
        _setLocked(true);
      }
    } else if (state == AppLifecycleState.paused) {
      _backgroundedAt = DateTime.now();
      if (_settings.passcodeTimeoutSeconds == 0 && !_locked) {
        AppLogger.instance.info('SECURITY', 'App locked immediately on pause');
        _setLocked(true);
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
          _setLocked(true);
        }
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    NativeSecurityService.removeShakeListener(_handleShake);
    _settings.removeListener(_onSettingsChanged);
    _finance.removeListener(_onFinanceChanged);
    _lockVisibility.dispose();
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
        final bool contentHidden = ready && (_eraseRunning || !_contentAllowed);
        final bool showSkeleton = !contentHidden &&
            !(ready && _financeReady) &&
            _settings.isAppearanceLoaded &&
            _settings.onboardingCompleted;
        if (showSkeleton) _skeletonShown = true;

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
              child: DataEraseOverlay(
                onRunningChanged: (bool running) =>
                    setState(() => _eraseRunning = running),
                child: _buildWithLock(
                  locked: showLock,
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            );
          },
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 460),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (Widget child, Animation<double> animation) {
              if (_skeletonShown) {
                return FadeTransition(opacity: animation, child: child);
              }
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
            child: showSkeleton
                ? const ShellSkeleton(key: ValueKey<String>('skeleton'))
                : !contentHidden && !(ready && _financeReady)
                ? const Scaffold(
                    key: ValueKey<String>('boot-loader'),
                    body: Center(child: CircularProgressIndicator()),
                  )
                : contentHidden
                    ? const Scaffold(key: ValueKey<String>('blank'))
                    : !_settings.onboardingCompleted
                        ? OnboardingWizardScreen(
                            key: const ValueKey<String>('onboarding-wizard'),
                            settings: _settings,
                            finance: _finance,
                          )
                        // Set up before this question was part of the wizard.
                        : _settings.usageCounting == null
                            ? UsageCountScreen(
                                key: const ValueKey<String>('usage-count'),
                                settings: _settings,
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
                                covered: showLock ||
                                    !_lockVisibility.isDismissed,
                              ),
          ),
        );
      },
    );
  }

  /// The lock sits above the Navigator: sheets, dialogs and pages left open
  /// stay underneath it, untouched and unreachable until the app is unlocked.
  Widget _buildWithLock({required bool locked, required Widget child}) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ExcludeFocus(
          excluding: locked,
          child: ExcludeSemantics(
            excluding: locked,
            child: IgnorePointer(ignoring: locked, child: child),
          ),
        ),
        if (locked || !_lockVisibility.isDismissed)
          IgnorePointer(
            ignoring: !locked,
            child: FadeTransition(
              opacity: _lockVisibility,
              child: AppLockScreen(
                key: ValueKey<int>(_lockGeneration),
                settings: _settings,
                onUnlocked: () => _setLocked(false),
              ),
            ),
          ),
      ],
    );
  }
}
