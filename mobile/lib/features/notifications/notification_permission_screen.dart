import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

/// **Notifications** permission primer & management screen (displayed after
/// onboarding and on startup while notifications remain disabled unless
/// permanently dismissed via **"Don't ask again"**, as well as from *Settings → Permissions*):
/// - Staggered entrance choreography (hero, title, benefit rows, action buttons)
/// - Continuous concentric pulse rings and periodic bell chime oscillation
/// - From Settings, once notifications are on, the payday alert can be turned off
/// - Actions: **Enable notifications**, **Not now** (session-only), and **Don't ask again**.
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
    with WidgetsBindingObserver, TickerProviderStateMixin {
  bool _requesting = false;

  late final AnimationController _introCtrl;
  late final AnimationController _pulseCtrl;
  late final AnimationController _bellCtrl;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _introCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 980),
    )..forward();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();

    _bellCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();

    _syncOsStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _introCtrl.dispose();
    _pulseCtrl.dispose();
    _bellCtrl.dispose();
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
    HapticFeedback.mediumImpact();
    setState(() => _requesting = true);
    final bool granted = await NativeNotificationsService.requestPermission();
    await widget.settings.markNotificationPromptSeen(granted: granted);
    if (!mounted) return;
    setState(() => _requesting = false);
    if (!granted && widget.isModal) {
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

  void _handleNotNow() {
    if (_requesting) return;
    HapticFeedback.selectionClick();
    if (widget.isModal) {
      Navigator.of(context).pop(false);
    } else {
      widget.settings.deferNotificationPromptForSession();
    }
  }

  Future<void> _handleDontAskAgain() async {
    if (_requesting) return;
    HapticFeedback.selectionClick();
    await widget.settings.dismissNotificationPromptForever();
    if (!mounted) return;
    if (widget.isModal) {
      Navigator.of(context).pop(false);
    }
  }

  Widget _staggered({
    required double start,
    required double end,
    required Widget child,
    double slideY = 20,
  }) {
    final Animation<double> anim = CurvedAnimation(
      parent: _introCtrl,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: anim,
      child: child,
      builder: (BuildContext _, Widget? c) {
        return Opacity(
          opacity: anim.value,
          child: Transform.translate(
            offset: Offset(0, slideY * (1.0 - anim.value)),
            child: c,
          ),
        );
      },
    );
  }

  Widget _buildAnimatedHeroIcon(
    ColorScheme scheme,
    bool isEnabled,
  ) {
    final Color accent = isEnabled
        ? AppTheme.incomeColor(scheme.brightness)
        : AppTheme.paydayAmber;

    final Animation<double> heroScale = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.04, 0.48, curve: Curves.easeOutBack),
    );
    final Animation<double> heroFade = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.04, 0.34, curve: Curves.easeOut),
    );

    return FadeTransition(
      opacity: heroFade,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.72, end: 1.0).animate(heroScale),
        child: SizedBox(
          width: 148,
          height: 148,
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              // Dual continuous concentric pulse rings
              AnimatedBuilder(
                animation: _pulseCtrl,
                builder: (BuildContext _, Widget? _) {
                  return Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      _buildPulseRing(_pulseCtrl.value, accent),
                      _buildPulseRing((_pulseCtrl.value + 0.5) % 1.0, accent),
                    ],
                  );
                },
              ),

              // Central badge tile + animated bell with periodic damped oscillation
              AnimatedBuilder(
                animation: _bellCtrl,
                builder: (BuildContext _, Widget? _) {
                  final double t = _bellCtrl.value;
                  double angle = 0;
                  double liftY = 0;
                  double badgeScale = 1.0;

                  if (!isEnabled && t < 0.42) {
                    final double local = t / 0.42; // 0..1
                    final double decay = 1.0 - local;
                    angle = math.sin(local * math.pi * 4.0) * 0.24 * decay;
                    liftY = -math.sin(local * math.pi) * 3.5;
                    badgeScale = 1.0 + math.sin(local * math.pi) * 0.22;
                  }

                  return Transform.translate(
                    offset: Offset(0, liftY),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: <Widget>[
                        Container(
                          width: 90,
                          height: 90,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.42),
                              width: 1.3,
                            ),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: accent.withValues(alpha: 0.20),
                                blurRadius: 24,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 360),
                            transitionBuilder:
                                (Widget child, Animation<double> anim) =>
                                    ScaleTransition(
                              scale: anim,
                              child: FadeTransition(
                                opacity: anim,
                                child: child,
                              ),
                            ),
                            child: Transform.rotate(
                              key: ValueKey<bool>(isEnabled),
                              angle: angle,
                              alignment: Alignment.topCenter,
                              child: Icon(
                                isEnabled
                                    ? PixiiIcons.checkCircle
                                    : PixiiIcons.bellFill,
                                size: 40,
                                color: accent,
                              ),
                            ),
                          ),
                        ),
                        if (!isEnabled)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: Transform.scale(
                              scale: badgeScale,
                              child: Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: accent,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: scheme.surface,
                                    width: 2.5,
                                  ),
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                      color: accent.withValues(alpha: 0.45),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  '1',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    height: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPulseRing(double progress, Color accent) {
    final double eased = Curves.easeOut.transform(progress);
    final double size = 90.0 + eased * 58.0;
    final double opacity = (1.0 - eased) * 0.24;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: accent.withValues(alpha: opacity),
          width: 1.6,
        ),
        color: accent.withValues(alpha: opacity * 0.28),
      ),
    );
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
                          _staggered(
                            start: 0.0,
                            end: 0.28,
                            slideY: -10,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                EditorialEyebrow(l10n.notificationsEyebrow),
                                if (widget.isModal)
                                  IconButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                    icon: Icon(PixiiIcons.close, size: 18),
                                    style: IconButton.styleFrom(
                                      backgroundColor:
                                          scheme.surfaceContainerHigh,
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Column(
                              children: <Widget>[
                                _buildAnimatedHeroIcon(scheme, isEnabled),
                                const SizedBox(height: 12),

                                if (isEnabled) ...<Widget>[
                                  _staggered(
                                    start: 0.16,
                                    end: 0.46,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.incomeColor(
                                          scheme.brightness,
                                        ).withValues(alpha: 0.14),
                                        borderRadius:
                                            BorderRadius.circular(999),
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
                                  ),
                                  const SizedBox(height: 12),
                                ],

                                _staggered(
                                  start: 0.18,
                                  end: 0.54,
                                  slideY: 18,
                                  child: Column(
                                    children: <Widget>[
                                      Text(
                                        l10n.notificationsTitle,
                                        textAlign: TextAlign.center,
                                        style:
                                            textTheme.headlineSmall?.copyWith(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: -0.8,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 330,
                                        ),
                                        child: Text(
                                          l10n.notificationsSubtitle,
                                          textAlign: TextAlign.center,
                                          style: textTheme.bodyMedium?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 24),

                                _staggered(
                                  start: 0.30,
                                  end: 0.66,
                                  slideY: 22,
                                  child: AppleGroupedCard(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    child: Column(
                                      children: <Widget>[
                                        _staggered(
                                          start: 0.36,
                                          end: 0.68,
                                          slideY: 14,
                                          child: isEnabled && widget.isModal
                                              ? _PaydayAlertSwitch(
                                                  settings: widget.settings,
                                                )
                                              : _NotificationBenefitRow(
                                                  icon: PixiiIcons.payday,
                                                  color: AppTheme.paydayAmber,
                                                  text: l10n
                                                      .notificationsBenefitPayday,
                                                ),
                                        ),
                                        const SizedBox(height: 14),
                                        _staggered(
                                          start: 0.46,
                                          end: 0.78,
                                          slideY: 14,
                                          child: _NotificationBenefitRow(
                                            icon: PixiiIcons.receiptScan,
                                            color: scheme.onSurface,
                                            text: l10n
                                                .notificationsBenefitReceipt,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          _staggered(
                            start: 0.62,
                            end: 1.0,
                            slideY: 24,
                            child: isEnabled
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: <Widget>[
                                      OutlinedButton(
                                        onPressed:
                                            _handleOpenNotificationSettings,
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor:
                                              AppTheme.expenseColor(
                                            scheme.brightness,
                                          ),
                                          side: BorderSide(
                                            color: AppTheme.expenseColor(
                                              scheme.brightness,
                                            ).withValues(alpha: 0.45),
                                          ),
                                        ),
                                        child: Text(
                                          l10n.notificationsDisableButton,
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: <Widget>[
                                      FilledButton(
                                        onPressed:
                                            _requesting ? null : _handleAllow,
                                        child: _requesting
                                            ? SizedBox(
                                                width: 18,
                                                height: 18,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: scheme.onPrimary,
                                                ),
                                              )
                                            : Text(
                                                l10n.notificationsAllowButton,
                                              ),
                                      ),
                                      const SizedBox(height: 8),
                                      OutlinedButton(
                                        onPressed:
                                            _requesting ? null : _handleNotNow,
                                        child: Text(
                                          l10n.notificationsLaterButton,
                                        ),
                                      ),
                                      if (!widget.isModal) ...<Widget>[
                                        const SizedBox(height: 4),
                                        TextButton(
                                          onPressed: _requesting
                                              ? null
                                              : _handleDontAskAgain,
                                          style: TextButton.styleFrom(
                                            foregroundColor:
                                                scheme.onSurfaceVariant,
                                          ),
                                          child: Text(
                                            l10n
                                                .notificationsDontAskAgainButton,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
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

/// The payday alert, on by default.
class _PaydayAlertSwitch extends StatelessWidget {
  const _PaydayAlertSwitch({required this.settings});

  final AppSettingsController settings;

  void _set(bool enabled) {
    HapticFeedback.selectionClick();
    settings.setPaydayReminderEnabled(enabled);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return MergeSemantics(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _set(!settings.paydayReminderEnabled),
        child: Row(
          children: <Widget>[
            Expanded(
              child: _NotificationBenefitRow(
                icon: PixiiIcons.payday,
                color: AppTheme.paydayAmber,
                text: l10n.paydayReminderRow,
                detail: l10n.paydayReminderRowSub,
              ),
            ),
            const SizedBox(width: 10),
            Switch.adaptive(
              value: settings.paydayReminderEnabled,
              onChanged: _set,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationBenefitRow extends StatelessWidget {
  const _NotificationBenefitRow({
    required this.icon,
    required this.color,
    required this.text,
    this.detail,
  });

  final IconData icon;
  final Color color;
  final String text;
  final String? detail;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                text,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.38,
                  fontWeight: detail == null ? null : FontWeight.w600,
                  color: scheme.onSurface,
                ),
              ),
              if (detail != null)
                Text(
                  detail!,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.35,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
