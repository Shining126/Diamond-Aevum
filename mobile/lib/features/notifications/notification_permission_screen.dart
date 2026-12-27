import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

/// Schermata gestione **Notifiche** (usata sia al termine del wizard sia da
/// *Impostazioni → Autorizzazioni*):
/// - Se non attive: spiega i vantaggi e richiama il prompt nativo OS (oppure
///   apre le impostazioni di sistema se il permesso era già stato negato).
/// - Se già attive: mostra il badge **Notifiche attive** e, premendo
///   **Disattiva notifiche**, porta direttamente nella sezione Notifiche
///   delle impostazioni di sistema (iOS & Android), aggiornando lo stato al rientro.
class NotificationPermissionScreen extends StatefulWidget {
  const NotificationPermissionScreen({
    super.key,
    required this.settings,
    this.isModal = false,
  });

  final AppSettingsController settings;
  final bool isModal;

  @override
  State<NotificationPermissionScreen> createState() =>
      _NotificationPermissionScreenState();
}

class _NotificationPermissionScreenState
    extends State<NotificationPermissionScreen>
    with WidgetsBindingObserver {
  bool _requesting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _syncOsStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncOsStatus();
    }
  }

  Future<void> _syncOsStatus() async {
    final bool enabled = await NativeNotificationsService.getStatus();
    if (!mounted) return;
    if (enabled != widget.settings.notificationsEnabled) {
      await widget.settings.setNotificationsEnabled(enabled);
      if (mounted) setState(() {});
    }
  }

  Future<void> _handleAllow() async {
    if (_requesting) return;
    HapticFeedback.selectionClick();
    setState(() => _requesting = true);
    final bool granted = await NativeNotificationsService.requestPermission();
    await widget.settings.markNotificationPromptSeen(granted: granted);
    if (!mounted) return;
    setState(() => _requesting = false);
    if (!granted && widget.isModal) {
      // Se il sistema ha già bloccato il prompt (negato in precedenza),
      // porta direttamente l'utente alle impostazioni notifiche del dispositivo.
      await NativePermissionsService.openNotificationSettings();
      return;
    }
    if (widget.isModal) {
      Navigator.of(context).pop(granted);
    }
  }

  Future<void> _handleOpenNotificationSettings() async {
    HapticFeedback.selectionClick();
    await NativePermissionsService.openNotificationSettings();
  }

  Future<void> _handleNotNow() async {
    if (_requesting) return;
    HapticFeedback.selectionClick();
    await widget.settings.markNotificationPromptSeen(
      granted: widget.settings.notificationsEnabled,
    );
    if (!mounted) return;
    if (widget.isModal) {
      Navigator.of(context).pop(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: widget.settings,
      builder: (BuildContext context, Widget? _) {
        final bool isEnabled = widget.settings.notificationsEnabled;

        return Scaffold(
          body: PremiumBackdrop(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 40,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              EditorialEyebrow(l10n.notificationsEyebrow),
                              if (widget.isModal)
                                IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(PixiiIcons.close, size: 18),
                                  style: IconButton.styleFrom(
                                    backgroundColor:
                                        scheme.surfaceContainerHigh,
                                  ),
                                ),
                            ],
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 28),
                            child: Column(
                              children: <Widget>[
                                Container(
                                  width: 84,
                                  height: 84,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: scheme.surfaceContainerHigh,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                      color: isEnabled
                                          ? AppTheme.incomeColor(
                                              scheme.brightness,
                                            ).withValues(alpha: 0.45)
                                          : scheme.outlineVariant,
                                      width: isEnabled ? 1.4 : 0.8,
                                    ),
                                  ),
                                  child: Icon(
                                    isEnabled
                                        ? PixiiIcons.checkCircle
                                        : PixiiIcons.bellFill,
                                    size: 36,
                                    color: isEnabled
                                        ? AppTheme.incomeColor(
                                            scheme.brightness,
                                          )
                                        : AppTheme.paydayAmber,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                if (isEnabled) ...<Widget>[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.incomeColor(
                                        scheme.brightness,
                                      ).withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      l10n.notificationsActiveBadge,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.incomeColor(
                                          scheme.brightness,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                ],
                                Text(
                                  l10n.notificationsTitle,
                                  textAlign: TextAlign.center,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.8,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 330),
                                  child: Text(
                                    l10n.notificationsSubtitle,
                                    textAlign: TextAlign.center,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 26),
                                AppleGroupedCard(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Column(
                                    children: <Widget>[
                                      _NotificationBenefitRow(
                                        icon: PixiiIcons.payday,
                                        color: AppTheme.paydayAmber,
                                        text: l10n.notificationsBenefitPayday,
                                      ),
                                      const SizedBox(height: 14),
                                      _NotificationBenefitRow(
                                        icon: PixiiIcons.calendar,
                                        color: scheme.onSurface,
                                        text: l10n.notificationsBenefitCalendar,
                                      ),
                                      const SizedBox(height: 14),
                                      _NotificationBenefitRow(
                                        icon: PixiiIcons.finance,
                                        color: scheme.onSurface,
                                        text: l10n.notificationsBenefitCycle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (isEnabled)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                OutlinedButton(
                                  onPressed: _handleOpenNotificationSettings,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppTheme.expenseColor(
                                      scheme.brightness,
                                    ),
                                    side: BorderSide(
                                      color: AppTheme.expenseColor(
                                        scheme.brightness,
                                      ).withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Text(l10n.notificationsDisableButton),
                                ),
                              ],
                            )
                          else
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                FilledButton(
                                  onPressed: _requesting ? null : _handleAllow,
                                  child: _requesting
                                      ? SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: scheme.onPrimary,
                                          ),
                                        )
                                      : Text(l10n.notificationsAllowButton),
                                ),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: _requesting ? null : _handleNotNow,
                                  child: Text(l10n.notificationsLaterButton),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NotificationBenefitRow extends StatelessWidget {
  const _NotificationBenefitRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.11),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 17, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.38,
              color: scheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
