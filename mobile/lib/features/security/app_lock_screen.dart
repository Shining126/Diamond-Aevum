import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_security_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../l10n/app_localizations.dart';

/// Intervalli supportati per richiedere nuovamente il codice di accesso (in secondi).
const List<int> kPasscodeTimeoutOptions = <int>[
  0, // Appena uscito
  60, // 1 minuto
  120, // 2 minuti
  300, // 5 minuti
  600, // 10 minuti
  1200, // 20 minuti
  1800, // 30 minuti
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

/// Schermata di sblocco a schermo intero con **PIN a 4 o 6 cifre** + **Face ID / Touch ID / Biometria**.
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

class _AppLockScreenState extends State<AppLockScreen> {
  String _entered = '';
  bool _error = false;
  DeviceSecurityCapabilities _caps = DeviceSecurityCapabilities.unsupported;
  bool _autoBiometricTried = false;

  int get _pinLength => widget.settings.passcodeLength;

  @override
  void initState() {
    super.initState();
    _initCapabilities();
  }

  Future<void> _initCapabilities() async {
    final DeviceSecurityCapabilities caps =
        await NativeSecurityService.getCapabilities();
    if (!mounted) return;
    setState(() => _caps = caps);
    if (!_autoBiometricTried &&
        widget.settings.biometricsEnabled &&
        caps.biometricsAvailable) {
      _autoBiometricTried = true;
      await _triggerBiometrics();
    }
  }

  Future<void> _triggerBiometrics() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool ok = await NativeSecurityService.authenticate(
      reason: l10n.securityBiometricReason,
      cancelLabel: l10n.commonCancel,
    );
    if (ok && mounted) {
      widget.onUnlocked();
    }
  }

  void _onDigit(String d) {
    if (_entered.length >= _pinLength) return;
    HapticFeedback.lightImpact();
    setState(() {
      _error = false;
      _entered += d;
    });
    if (_entered.length == _pinLength) {
      if (widget.settings.verifyPasscode(_entered)) {
        widget.onUnlocked();
      } else {
        HapticFeedback.heavyImpact();
        setState(() => _error = true);
        Future<void>.delayed(const Duration(milliseconds: 360), () {
          if (mounted) {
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
                    const SizedBox(height: 18),
                    const DiamondAevumLogo(size: 62, showSurfaceTile: true),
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
                    const SizedBox(height: 22),
                    _PinDots(
                      length: _pinLength,
                      filledCount: _entered.length,
                      isError: _error,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 20,
                      child: _error
                          ? Text(
                              l10n.securityPinWrong,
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

                _PinKeypad(
                  onDigit: _onDigit,
                  onBackspace: _onBackspace,
                  leftActionIcon: showBioBtn ? PixiiIcons.biometric : null,
                  onLeftAction: showBioBtn ? _triggerBiometrics : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Foglio modale obbligatorio per **verificare il codice attuale** prima di
/// rimuovere o modificare il codice di accesso.
Future<bool> showPasscodeVerifySheet({
  required BuildContext context,
  required AppSettingsController settings,
  String? titleOverride,
}) async {
  final bool? verified = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) => _PasscodeVerifySheet(
      settings: settings,
      titleOverride: titleOverride,
    ),
  );
  return verified ?? false;
}

class _PasscodeVerifySheet extends StatefulWidget {
  const _PasscodeVerifySheet({
    required this.settings,
    this.titleOverride,
  });

  final AppSettingsController settings;
  final String? titleOverride;

  @override
  State<_PasscodeVerifySheet> createState() => _PasscodeVerifySheetState();
}

class _PasscodeVerifySheetState extends State<_PasscodeVerifySheet> {
  String _entered = '';
  bool _error = false;

  int get _pinLength => widget.settings.passcodeLength;

  void _onDigit(String d) {
    if (_entered.length >= _pinLength) return;
    HapticFeedback.lightImpact();
    setState(() {
      _error = false;
      _entered += d;
    });
    if (_entered.length == _pinLength) {
      if (widget.settings.verifyPasscode(_entered)) {
        Navigator.of(context).pop(true);
      } else {
        HapticFeedback.heavyImpact();
        setState(() => _error = true);
        Future<void>.delayed(const Duration(milliseconds: 360), () {
          if (mounted) {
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

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 6, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            EditorialEyebrow(l10n.securitySectionTitle),
            const SizedBox(height: 6),
            Text(
              widget.titleOverride ?? l10n.securityVerifyCurrentPinTitle,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 18),
            _PinDots(
              length: _pinLength,
              filledCount: _entered.length,
              isError: _error,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 18,
              child: _error
                  ? Text(
                      l10n.securityPinWrong,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.expenseColor(scheme.brightness),
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 12),
            _PinKeypad(
              onDigit: _onDigit,
              onBackspace: _onBackspace,
              compact: true,
            ),
          ],
        ),
      ),
    );
  }
}

/// Foglio modale a 2 step per impostare o modificare il codice di accesso
/// scegliendo tra **4 cifre** o **6 cifre**.
Future<String?> showPasscodeSetupSheet({
  required BuildContext context,
  String? titleOverride,
  int initialLength = 4,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) => _PasscodeSetupSheet(
      titleOverride: titleOverride,
      initialLength: initialLength,
    ),
  );
}

class _PasscodeSetupSheet extends StatefulWidget {
  const _PasscodeSetupSheet({
    this.titleOverride,
    this.initialLength = 4,
  });

  final String? titleOverride;
  final int initialLength;

  @override
  State<_PasscodeSetupSheet> createState() => _PasscodeSetupSheetState();
}

class _PasscodeSetupSheetState extends State<_PasscodeSetupSheet> {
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
    HapticFeedback.lightImpact();
    setState(() {
      _mismatch = false;
      _current += d;
    });
    if (_current.length == _pinLength) {
      if (!_confirming) {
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

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 6, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            EditorialEyebrow(l10n.securitySectionTitle),
            const SizedBox(height: 6),
            Text(
              _confirming
                  ? l10n.securityConfirmPinTitle
                  : (widget.titleOverride ??
                      l10n.securityCreatePinDynamic(_pinLength)),
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
            ),
            if (!_confirming) ...<Widget>[
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 260),
                child: AppleSegmentedControl<int>(
                  values: const <int>[4, 6],
                  selected: _pinLength,
                  labelBuilder: (int len) => l10n.securityPinDigitsOption(len),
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
            const SizedBox(height: 18),
            _PinDots(
              length: _pinLength,
              filledCount: _current.length,
              isError: _mismatch,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 18,
              child: _mismatch
                  ? Text(
                      l10n.securityPinMismatch,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.expenseColor(scheme.brightness),
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 10),
            _PinKeypad(
              onDigit: _onDigit,
              onBackspace: _onBackspace,
              compact: true,
            ),
          ],
        ),
      ),
    );
  }
}

/// Foglio per scegliere dopo quanto tempo richiedere nuovamente il codice di accesso.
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
    this.leftActionIcon,
    this.onLeftAction,
    this.compact = false,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final IconData? leftActionIcon;
  final VoidCallback? onLeftAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final double keySize = compact ? 64 : 74;
    final double gap = compact ? 12 : 16;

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
                fontSize: compact ? 24 : 27,
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
              ),
            ),
          ),
        ),
      );
    }

    Widget actionButton(IconData? icon, VoidCallback? onTap) {
      if (icon == null || onTap == null) {
        return SizedBox(width: keySize, height: keySize);
      }
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: keySize,
          height: keySize,
          alignment: Alignment.center,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: Icon(icon, size: 24, color: scheme.onSurface),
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
            SizedBox(width: gap),
            digitButton('2'),
            SizedBox(width: gap),
            digitButton('3'),
          ],
        ),
        SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            digitButton('4'),
            SizedBox(width: gap),
            digitButton('5'),
            SizedBox(width: gap),
            digitButton('6'),
          ],
        ),
        SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            digitButton('7'),
            SizedBox(width: gap),
            digitButton('8'),
            SizedBox(width: gap),
            digitButton('9'),
          ],
        ),
        SizedBox(height: gap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            actionButton(leftActionIcon, onLeftAction),
            SizedBox(width: gap),
            digitButton('0'),
            SizedBox(width: gap),
            actionButton(PixiiIcons.backspace, onBackspace),
          ],
        ),
      ],
    );
  }
}
