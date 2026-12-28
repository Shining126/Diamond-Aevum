import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_security_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/biometric_icon.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../l10n/app_localizations.dart';

/// Supported inactivity timeout intervals (in seconds) before re-locking the app.
const List<int> kPasscodeTimeoutOptions = <int>[
  0, // Immediately upon leaving the app
  60, // 1 minute
  120, // 2 minutes
  300, // 5 minutes
  600, // 10 minutes
  1200, // 20 minutes
  1800, // 30 minutes
];

String formatPasscodeTimeoutLabel(AppLocalizations l10n, int seconds) {
  return switch (seconds) {
    0 => l10n.securityTimeoutImmediate,
    60 => l10n.securityTimeout1Min,
    120 => l10n.securityTimeoutMinutes(2),
    300 => l10n.securityTimeoutMinutes(5),
    600 => l10n.securityTimeoutMinutes(10),
    1200 => l10n.securityTimeoutMinutes(20),
    1800 => l10n.securityTimeoutMinutes(30),
    _ => l10n.securityTimeoutImmediate,
  };
}

/// Full-screen lock view supporting 4-digit and 6-digit passcodes, automatic
/// Face ID / Touch ID / Fingerprint unlock on launch and foreground resume,
/// and a temporary cooldown timer after repeated failed attempts.
class AppLockScreen extends StatefulWidget {
  const AppLockScreen({
    super.key,
    required this.settings,
    required this.onUnlocked,
  });

  final AppSettingsController settings;
  final VoidCallback onUnlocked;

  @override
  State<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends State<AppLockScreen>
    with WidgetsBindingObserver {
  String _entered = '';
  bool _error = false;
  int _failedAttempts = 0;
  int _cooldownSeconds = 0;
  Timer? _cooldownTimer;
  DeviceSecurityCapabilities _caps = DeviceSecurityCapabilities.unsupported;
  bool _capsLoaded = false;
  bool _promptedThisForeground = false;
  bool _bioInFlight = false;

  int get _pinLength => widget.settings.passcodeLength;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadCapsAndPromptIfForeground();
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      _promptedThisForeground = false;
    } else if (state == AppLifecycleState.resumed) {
      _scheduleAutoBiometricPrompt();
    }
  }

  Future<void> _loadCapsAndPromptIfForeground() async {
    final DeviceSecurityCapabilities caps =
        await NativeSecurityService.getCapabilities();
    if (!mounted) return;
    setState(() {
      _caps = caps;
      _capsLoaded = true;
    });
    _scheduleAutoBiometricPrompt();
  }

  void _scheduleAutoBiometricPrompt() {
    if (!_capsLoaded || _promptedThisForeground || _bioInFlight) return;
    if (!widget.settings.biometricsEnabled || !_caps.biometricsAvailable) return;

    final AppLifecycleState? life = WidgetsBinding.instance.lifecycleState;
    if (life != null && life != AppLifecycleState.resumed) {
      // App is still transitioning out; wait for `resumed` before prompting biometrics.
      return;
    }

    _promptedThisForeground = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future<void>.delayed(const Duration(milliseconds: 260), () {
        if (!mounted || _bioInFlight) return;
        final AppLifecycleState? currentLife =
            WidgetsBinding.instance.lifecycleState;
        if (currentLife != null && currentLife != AppLifecycleState.resumed) {
          _promptedThisForeground = false;
          return;
        }
        _triggerBiometrics();
      });
    });
  }

  Future<void> _triggerBiometrics() async {
    if (_bioInFlight || !mounted) return;
    _bioInFlight = true;
    try {
      final AppLocalizations l10n = AppLocalizations.of(context);
      final bool ok = await NativeSecurityService.authenticate(
        reason: l10n.securityBiometricReason,
        cancelLabel: l10n.commonCancel,
      );
      if (ok && mounted) {
        widget.onUnlocked();
      }
    } finally {
      _bioInFlight = false;
    }
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    setState(() {
      _cooldownSeconds = seconds;
      _entered = '';
      _error = true;
    });
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_cooldownSeconds <= 1) {
        timer.cancel();
        setState(() {
          _cooldownSeconds = 0;
          _error = false;
        });
      } else {
        setState(() => _cooldownSeconds -= 1);
      }
    });
  }

  void _onDigit(String d) {
    if (_cooldownSeconds > 0 || _entered.length >= _pinLength) return;
    HapticFeedback.selectionClick();
    setState(() {
      _error = false;
      _entered += d;
    });
    if (_entered.length == _pinLength) {
      if (widget.settings.verifyPasscode(_entered)) {
        _failedAttempts = 0;
        HapticFeedback.mediumImpact();
        widget.onUnlocked();
      } else {
        _failedAttempts += 1;
        HapticFeedback.heavyImpact();
        if (_failedAttempts >= 5) {
          _failedAttempts = 0;
          _startCooldown(30);
          return;
        }
        setState(() => _error = true);
        Future<void>.delayed(const Duration(milliseconds: 360), () {
          if (mounted && _cooldownSeconds == 0) {
            setState(() {
              _entered = '';
              _error = false;
            });
          }
        });
      }
    }
  }

  void _onBackspace() {
    if (_entered.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _error = false;
      _entered = _entered.substring(0, _entered.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool showBioBtn =
        widget.settings.biometricsEnabled && _caps.biometricsAvailable;

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    const SizedBox(height: 22),
                    const DiamondAevumLogo(size: 64, showSurfaceTile: true),
                    const SizedBox(height: 22),
                    EditorialEyebrow(l10n.securitySectionTitle),
                    const SizedBox(height: 6),
                    Text(
                      l10n.securityEnterPinTitle,
                      style: textTheme.headlineSmall?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _PinDots(
                      length: _pinLength,
                      filledCount: _entered.length,
                      isError: _error,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 20,
                      child: _cooldownSeconds > 0
                          ? Text(
                              '${l10n.securityPinWrong} (${_cooldownSeconds}s)',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.expenseColor(scheme.brightness),
                              ),
                            )
                          : _error
                              ? Text(
                                  l10n.securityPinWrong,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        AppTheme.expenseColor(scheme.brightness),
                                  ),
                                )
                              : null,
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PinKeypad(
                    onDigit: _onDigit,
                    onBackspace: _onBackspace,
                    leftActionWidget: showBioBtn
                        ? BiometricIcon(
                            biometryType: _caps.biometryType,
                            size: 28,
                            color: scheme.onSurface,
                          )
                        : null,
                    onLeftAction: showBioBtn ? _triggerBiometrics : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-screen verification dialog required before changing or removing an active passcode.
Future<bool> showPasscodeVerifySheet({
  required BuildContext context,
  required AppSettingsController settings,
  String? titleOverride,
}) async {
  final bool? verified =
      await Navigator.of(context, rootNavigator: true).push<bool>(
    MaterialPageRoute<bool>(
      fullscreenDialog: true,
      builder: (_) => _PasscodeVerifyScreen(
        settings: settings,
        titleOverride: titleOverride,
      ),
    ),
  );
  return verified ?? false;
}

class _PasscodeVerifyScreen extends StatefulWidget {
  const _PasscodeVerifyScreen({
    required this.settings,
    this.titleOverride,
  });

  final AppSettingsController settings;
  final String? titleOverride;

  @override
  State<_PasscodeVerifyScreen> createState() => _PasscodeVerifyScreenState();
}

class _PasscodeVerifyScreenState extends State<_PasscodeVerifyScreen> {
  String _entered = '';
  bool _error = false;
  int _failedAttempts = 0;
  int _cooldownSeconds = 0;
  Timer? _cooldownTimer;

  int get _pinLength => widget.settings.passcodeLength;

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    setState(() {
      _cooldownSeconds = seconds;
      _entered = '';
      _error = true;
    });
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_cooldownSeconds <= 1) {
        timer.cancel();
        setState(() {
          _cooldownSeconds = 0;
          _error = false;
        });
      } else {
        setState(() => _cooldownSeconds -= 1);
      }
    });
  }

  void _onDigit(String d) {
    if (_cooldownSeconds > 0 || _entered.length >= _pinLength) return;
    HapticFeedback.selectionClick();
    setState(() {
      _error = false;
      _entered += d;
    });
    if (_entered.length == _pinLength) {
      if (widget.settings.verifyPasscode(_entered)) {
        _failedAttempts = 0;
        HapticFeedback.mediumImpact();
        Navigator.of(context).pop(true);
      } else {
        _failedAttempts += 1;
        HapticFeedback.heavyImpact();
        if (_failedAttempts >= 5) {
          _failedAttempts = 0;
          _startCooldown(30);
          return;
        }
        setState(() => _error = true);
        Future<void>.delayed(const Duration(milliseconds: 360), () {
          if (mounted && _cooldownSeconds == 0) {
            setState(() {
              _entered = '';
              _error = false;
            });
          }
        });
      }
    }
  }

  void _onBackspace() {
    if (_entered.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _error = false;
      _entered = _entered.substring(0, _entered.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        icon: Icon(PixiiIcons.close, size: 20),
                        style: IconButton.styleFrom(
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const DiamondAevumLogo(size: 56, showSurfaceTile: true),
                    const SizedBox(height: 20),
                    EditorialEyebrow(l10n.securitySectionTitle),
                    const SizedBox(height: 6),
                    Text(
                      widget.titleOverride ?? l10n.securityVerifyCurrentPinTitle,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _PinDots(
                      length: _pinLength,
                      filledCount: _entered.length,
                      isError: _error,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 20,
                      child: _cooldownSeconds > 0
                          ? Text(
                              '${l10n.securityPinWrong} (${_cooldownSeconds}s)',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.expenseColor(scheme.brightness),
                              ),
                            )
                          : _error
                              ? Text(
                                  l10n.securityPinWrong,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        AppTheme.expenseColor(scheme.brightness),
                                  ),
                                )
                              : null,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _PinKeypad(
                    onDigit: _onDigit,
                    onBackspace: _onBackspace,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-screen two-step setup screen for creating or updating a 4-digit or 6-digit passcode.
Future<String?> showPasscodeSetupSheet({
  required BuildContext context,
  String? titleOverride,
  int initialLength = 4,
}) {
  return Navigator.of(context, rootNavigator: true).push<String>(
    MaterialPageRoute<String>(
      fullscreenDialog: true,
      builder: (_) => _PasscodeSetupScreen(
        titleOverride: titleOverride,
        initialLength: initialLength,
      ),
    ),
  );
}

class _PasscodeSetupScreen extends StatefulWidget {
  const _PasscodeSetupScreen({
    this.titleOverride,
    this.initialLength = 4,
  });

  final String? titleOverride;
  final int initialLength;

  @override
  State<_PasscodeSetupScreen> createState() => _PasscodeSetupScreenState();
}

class _PasscodeSetupScreenState extends State<_PasscodeSetupScreen> {
  late int _pinLength;
  String _firstPin = '';
  String _current = '';
  bool _confirming = false;
  bool _mismatch = false;

  @override
  void initState() {
    super.initState();
    _pinLength = widget.initialLength == 6 ? 6 : 4;
  }

  void _onDigit(String d) {
    if (_current.length >= _pinLength) return;
    HapticFeedback.selectionClick();
    setState(() {
      _mismatch = false;
      _current += d;
    });
    if (_current.length == _pinLength) {
      if (!_confirming) {
        HapticFeedback.mediumImpact();
        Future<void>.delayed(const Duration(milliseconds: 160), () {
          if (!mounted) return;
          setState(() {
            _firstPin = _current;
            _current = '';
            _confirming = true;
          });
        });
      } else {
        if (_current == _firstPin) {
          HapticFeedback.mediumImpact();
          Navigator.of(context).pop(_current);
        } else {
          HapticFeedback.heavyImpact();
          setState(() => _mismatch = true);
          Future<void>.delayed(const Duration(milliseconds: 360), () {
            if (!mounted) return;
            setState(() {
              _current = '';
              _mismatch = false;
            });
          });
        }
      }
    }
  }

  void _onBackspace() {
    if (_current.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _mismatch = false;
      _current = _current.substring(0, _current.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(PixiiIcons.close, size: 20),
                        style: IconButton.styleFrom(
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const DiamondAevumLogo(size: 56, showSurfaceTile: true),
                    const SizedBox(height: 18),
                    EditorialEyebrow(l10n.securitySectionTitle),
                    const SizedBox(height: 6),
                    Text(
                      _confirming
                          ? l10n.securityConfirmPinTitle
                          : (widget.titleOverride ??
                              l10n.securityCreatePinDynamic(_pinLength)),
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.6,
                      ),
                    ),
                    if (!_confirming) ...<Widget>[
                      const SizedBox(height: 16),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 260),
                        child: AppleSegmentedControl<int>(
                          values: const <int>[4, 6],
                          selected: _pinLength,
                          labelBuilder: (int len) =>
                              l10n.securityPinDigitsOption(len),
                          onChanged: (int len) {
                            if (len == _pinLength) return;
                            setState(() {
                              _pinLength = len;
                              _current = '';
                              _firstPin = '';
                              _mismatch = false;
                            });
                          },
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    _PinDots(
                      length: _pinLength,
                      filledCount: _current.length,
                      isError: _mismatch,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 20,
                      child: _mismatch
                          ? Text(
                              l10n.securityPinMismatch,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.expenseColor(scheme.brightness),
                              ),
                            )
                          : null,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _PinKeypad(
                    onDigit: _onDigit,
                    onBackspace: _onBackspace,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet for selecting the inactivity timeout before re-requiring the passcode.
Future<int?> showPasscodeTimeoutSheet({
  required BuildContext context,
  required int currentSeconds,
}) {
  final AppLocalizations l10n = AppLocalizations.of(context);
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                EditorialEyebrow(l10n.securitySectionTitle),
                const SizedBox(height: 4),
                Text(
                  l10n.securityTimeoutRow,
                  style: Theme.of(sheetCtx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),
                for (final int sec in kPasscodeTimeoutOptions)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    title: Text(
                      formatPasscodeTimeoutLabel(l10n, sec),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: currentSeconds == sec
                        ? Icon(PixiiIcons.check, color: scheme.primary)
                        : null,
                    onTap: () => Navigator.of(sheetCtx).pop(sec),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _PinDots extends StatelessWidget {
  const _PinDots({
    required this.length,
    required this.filledCount,
    required this.isError,
  });

  final int length;
  final int filledCount;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color activeColor =
        isError ? AppTheme.expenseColor(scheme.brightness) : scheme.primary;
    final double spacing = length == 6 ? 7 : 10;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(length, (int i) {
        final bool filled = i < filledCount;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 13,
          height: 13,
          margin: EdgeInsets.symmetric(horizontal: spacing),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled ? activeColor : Colors.transparent,
            border: Border.all(
              color: isError
                  ? activeColor
                  : filled
                      ? activeColor
                      : scheme.outline,
              width: 1.8,
            ),
          ),
        );
      }),
    );
  }
}

class _PinKeypad extends StatelessWidget {
  const _PinKeypad({
    required this.onDigit,
    required this.onBackspace,
    this.leftActionWidget,
    this.onLeftAction,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final Widget? leftActionWidget;
  final VoidCallback? onLeftAction;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    const double keySize = 74;
    const double gap = 16;

    Widget digitButton(String label) {
      return GestureDetector(
        onTap: () => onDigit(label),
        child: Container(
          width: keySize,
          height: keySize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            shape: BoxShape.circle,
          ),
          child: Text(
            label,
            style: tabularAmountStyle(
              TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
              ),
            ),
          ),
        ),
      );
    }

    Widget actionButton(Widget? child, VoidCallback? onTap) {
      if (child == null || onTap == null) {
        return const SizedBox(width: keySize, height: keySize);
      }
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: keySize,
          height: keySize,
          alignment: Alignment.center,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: child,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            digitButton('1'),
            const SizedBox(width: gap),
            digitButton('2'),
            const SizedBox(width: gap),
            digitButton('3'),
          ],
        ),
        const SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            digitButton('4'),
            const SizedBox(width: gap),
            digitButton('5'),
            const SizedBox(width: gap),
            digitButton('6'),
          ],
        ),
        const SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            digitButton('7'),
            const SizedBox(width: gap),
            digitButton('8'),
            const SizedBox(width: gap),
            digitButton('9'),
          ],
        ),
        const SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            actionButton(leftActionWidget, onLeftAction),
            const SizedBox(width: gap),
            digitButton('0'),
            const SizedBox(width: gap),
            actionButton(
              Icon(PixiiIcons.backspace, size: 24, color: scheme.onSurface),
              onBackspace,
            ),
          ],
        ),
      ],
    );
  }
}
