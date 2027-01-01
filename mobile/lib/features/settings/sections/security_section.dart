import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/app_logger.dart';
import '../../../core/services/native_security_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/biometric_icon.dart';
import '../../../l10n/app_localizations.dart';
import '../../security/app_lock_screen.dart';
import 'settings_page.dart';

/// Passcode, biometrics and hidden amounts. [onCapabilities] receives what the
/// phone supports when it is checked again.
List<Widget> securitySection(
  SettingsPage page, {
  required DeviceSecurityCapabilities capabilities,
  required ValueChanged<DeviceSecurityCapabilities> onCapabilities,
}) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  void toggleBiometrics(bool enable) => _toggleBiometrics(
    context,
    settings,
    enable: enable,
    onCapabilities: onCapabilities,
  );

  return page.section(
    title: l10n.securitySectionTitle,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.securityPasscodeRow,
          'PIN',
          if (settings.hasPasscode)
            l10n.securityPinDigitsOption(settings.passcodeLength),
        ],
        builder: (bool div) => AppleListRow(
          icon: settings.hasPasscode ? PixiiIcons.lockShield : PixiiIcons.lock,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.securityPasscodeRow,
          trailingText: settings.hasPasscode
              ? l10n.securityPinDigitsOption(settings.passcodeLength)
              : l10n.settingsNotificationsOff,
          onTap: () => _showPasscodeSheet(context, settings),
          showDivider: div,
        ),
      ),
      if (settings.hasPasscode)
        (
          keywords: <String?>[
            l10n.securityTimeoutRow,
            formatPasscodeTimeoutLabel(l10n, settings.passcodeTimeoutSeconds),
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.clock,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.securityTimeoutRow,
            trailingText: formatPasscodeTimeoutLabel(
              l10n,
              settings.passcodeTimeoutSeconds,
            ),
            onTap: () async {
              final int? picked = await showPasscodeTimeoutSheet(
                context: context,
                currentSeconds: settings.passcodeTimeoutSeconds,
              );
              if (picked != null) {
                await settings.setPasscodeTimeoutSeconds(picked);
              }
            },
            showDivider: div,
          ),
        ),
      if (settings.hasPasscode)
        (
          keywords: <String?>[
            l10n.securityNotifDetailsRow,
            l10n.securityNotifDetailsSub,
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.bell,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.securityNotifDetailsRow,
            subtitle: l10n.securityNotifDetailsSub,
            trailing: Switch.adaptive(
              value: settings.showNotificationDetails,
              onChanged: (bool v) {
                HapticFeedback.selectionClick();
                settings.setShowNotificationDetails(v);
              },
            ),
            onTap: () => settings.setShowNotificationDetails(
              !settings.showNotificationDetails,
            ),
            showDivider: div,
          ),
        ),
      if (settings.hasPasscode)
        (
          keywords: <String?>[
            l10n.securityWidgetRow,
            l10n.securityWidgetSub,
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.home,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.securityWidgetRow,
            subtitle: l10n.securityWidgetSub,
            trailing: Switch.adaptive(
              value: settings.showWidgetAmounts,
              onChanged: (bool v) {
                HapticFeedback.selectionClick();
                settings.setShowWidgetAmounts(v);
              },
            ),
            onTap: () => settings.setShowWidgetAmounts(
              !settings.showWidgetAmounts,
            ),
            showDivider: div,
          ),
        ),
      if (capabilities.biometricsSupported || capabilities.biometricsAvailable)
        (
          keywords: <String?>[
            _biometricLabel(l10n, capabilities.biometryType),
            l10n.securityBiometricSub,
            'Face ID',
            'Touch ID',
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.biometric,
            leadingIcon: BiometricIcon(
              biometryType: capabilities.biometryType,
              size: 19,
              color: scheme.onSurface,
            ),
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: _biometricLabel(l10n, capabilities.biometryType),
            subtitle: l10n.securityBiometricSub,
            trailing: Switch.adaptive(
              value: settings.biometricsEnabled,
              onChanged: (bool v) {
                HapticFeedback.selectionClick();
                toggleBiometrics(v);
              },
            ),
            onTap: () => toggleBiometrics(!settings.biometricsEnabled),
            showDivider: div,
          ),
        ),
      if (capabilities.shakeSupported)
        (
          keywords: <String?>[
            l10n.securityShakeToHideRow,
            l10n.securityShakeToHideSub,
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.eyeSlash,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.securityShakeToHideRow,
            subtitle: l10n.securityShakeToHideSub,
            trailing: Switch.adaptive(
              value: settings.shakeToHideEnabled,
              onChanged: (bool v) {
                HapticFeedback.selectionClick();
                settings.setShakeToHideEnabled(v);
              },
            ),
            onTap: () =>
                settings.setShakeToHideEnabled(!settings.shakeToHideEnabled),
            showDivider: div,
          ),
        ),
      (
        keywords: <String?>[
          l10n.securityHideAmountsRow,
          l10n.securityHideAmountsSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: settings.amountsHidden ? PixiiIcons.eyeSlash : PixiiIcons.eye,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.securityHideAmountsRow,
          subtitle: l10n.securityHideAmountsSub,
          trailing: Switch.adaptive(
            value: settings.amountsHidden,
            onChanged: (bool v) {
              HapticFeedback.selectionClick();
              settings.setAmountsHidden(v);
            },
          ),
          onTap: settings.toggleAmountsHidden,
          showDivider: div,
        ),
      ),
    ],
  );
}

String _biometricLabel(AppLocalizations l10n, String biometryType) {
  return switch (biometryType) {
    'faceId' => 'Face ID',
    'touchId' => 'Touch ID',
    'fingerprint' => l10n.securityFingerprintLabel,
    _ => l10n.securityBiometricLabel,
  };
}

Future<void> _showPasscodeSheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  if (!settings.hasPasscode) {
    final String? pin = await showPasscodeSetupSheet(
      context: context,
      initialLength: settings.passcodeLength,
    );
    if (pin != null) {
      await settings.setPasscode(pin);
      if (context.mounted) {
        showAppToast(
          context,
          l10n.securityPasscodeSavedToast,
          icon: PixiiIcons.lockShield,
        );
      }
    }
    return;
  }

  await showModalBottomSheet<void>(
    context: context,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              EditorialEyebrow(l10n.securitySectionTitle),
              const SizedBox(height: 4),
              Text(
                l10n.securityPasscodeRow,
                style: Theme.of(sheetCtx).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () async {
                  Navigator.of(sheetCtx).pop();
                  final bool verified = await showPasscodeVerifySheet(
                    context: context,
                    settings: settings,
                    titleOverride: l10n.securityVerifyCurrentPinTitle,
                  );
                  if (!verified || !context.mounted) return;
                  final String? pin = await showPasscodeSetupSheet(
                    context: context,
                    titleOverride: l10n.securityChangePasscode,
                    initialLength: settings.passcodeLength,
                  );
                  if (pin != null) {
                    await settings.setPasscode(pin);
                    if (context.mounted) {
                      showAppToast(
                        context,
                        l10n.securityPasscodeSavedToast,
                        icon: PixiiIcons.lockShield,
                      );
                    }
                  }
                },
                child: Text(l10n.securityChangePasscode),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () async {
                  Navigator.of(sheetCtx).pop();
                  final bool verified = await showPasscodeVerifySheet(
                    context: context,
                    settings: settings,
                    titleOverride: l10n.securityVerifyToRemoveTitle,
                  );
                  if (!verified || !context.mounted) return;
                  await settings.setPasscode(null);
                  if (context.mounted) {
                    showAppToast(
                      context,
                      l10n.securityPasscodeRemovedToast,
                      icon: PixiiIcons.lock,
                    );
                  }
                },
                child: Text(
                  l10n.securityRemovePasscode,
                  style: TextStyle(
                    color: AppTheme.expenseColor(scheme.brightness),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> _toggleBiometrics(
  BuildContext context,
  AppSettingsController settings, {
  required bool enable,
  required ValueChanged<DeviceSecurityCapabilities> onCapabilities,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  if (!enable) {
    await settings.setBiometricsEnabled(false);
    AppLogger.instance.info('SECURITY', 'Biometric unlock disabled');
    return;
  }
  final DeviceSecurityCapabilities freshCaps =
      await NativeSecurityService.getCapabilities();
  if (!context.mounted) return;
  onCapabilities(freshCaps);

  if (!freshCaps.biometricsAvailable || !freshCaps.biometricsEnrolled) {
    AppLogger.instance.warn(
      'BIOMETRICS',
      'Enable requested but not enrolled/available (${freshCaps.biometricStatus})',
    );
    showAppToast(
      context,
      l10n.securityBiometricNotEnrolledToast,
      icon: PixiiIcons.biometric,
    );
    return;
  }

  if (!settings.hasPasscode) {
    final String? pin = await showPasscodeSetupSheet(
      context: context,
      initialLength: settings.passcodeLength,
    );
    if (pin == null) return;
    await settings.setPasscode(pin);
  }
  final bool ok = await NativeSecurityService.authenticate(
    reason: l10n.securityBiometricReason,
    cancelLabel: l10n.commonCancel,
  );
  if (ok) {
    await settings.setBiometricsEnabled(true);
    AppLogger.instance.info('SECURITY', 'Biometric unlock enabled');
  }
}
