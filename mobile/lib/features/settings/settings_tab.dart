import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_distribution.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/services/app_logger.dart';
import '../../core/services/data_transfer_service.dart';
import '../../core/services/native_file_service.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/services/native_security_service.dart';
import '../../core/services/update_check_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/adaptive_date_picker.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/biometric_icon.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../core/widgets/income_amount_slider.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/app_localizations.dart';
import '../budget/budget_limits_screen.dart';
import '../budget/widgets/category_manager_sheet.dart';
import '../notifications/notification_permission_screen.dart';
import '../profile/avatar_picker_sheet.dart';
import '../security/app_lock_screen.dart';
import 'debug_logs_screen.dart';
import 'widgets/data_export_sheet.dart';

/// Sezione **Impostazioni** in stile Apple InsetGrouped:
/// Profilo (con Avatar preset/galleria), Finanze, PRO, Calendario, Lingua,
/// Aspetto (9+9 temi), Autorizzazioni, Sicurezza, Avanzate (Export/Import CSV & Excel) e Info.
class SettingsTab extends StatefulWidget {
  const SettingsTab({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab>
    with WidgetsBindingObserver {
  DeviceSecurityCapabilities _securityCaps =
      DeviceSecurityCapabilities.unsupported;

  AppSettingsController get settings => widget.settings;
  FinanceController get finance => widget.finance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshNativeStates();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshNativeStates();
    }
  }

  void _refreshNativeStates() {
    NativeSecurityService.getCapabilities().then((
      DeviceSecurityCapabilities caps,
    ) {
      if (mounted) setState(() => _securityCaps = caps);
    });
    NativeNotificationsService.getStatus().then((bool granted) {
      if (granted != settings.notificationsEnabled) {
        settings.setNotificationsEnabled(granted);
      }
    });
    NativePermissionsService.getCameraStatus().then((bool granted) {
      if (granted != settings.cameraPermissionGranted) {
        settings.saveCameraPermission(granted: granted);
      }
    });
    NativePermissionsService.getGalleryStatus().then((bool granted) {
      if (granted != settings.galleryPermissionGranted) {
        settings.saveGalleryPermission(granted: granted);
      }
    });
  }

  String _languageLabel(AppLocalizations l10n, String? code) {
    return switch (code) {
      'it' => 'Italiano',
      'en' => 'English',
      'es' => 'Español',
      _ => l10n.settingsLanguageSystem,
    };
  }

  Future<void> _openProfileDialog(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextEditingController firstCtrl =
        TextEditingController(text: settings.firstName);
    final TextEditingController lastCtrl =
        TextEditingController(text: settings.lastName);
    final TextEditingController emailCtrl =
        TextEditingController(text: settings.email);
    DateTime? birth = settings.birthDate;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
        final String localeName =
            Localizations.localeOf(sheetCtx).toLanguageTag();

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 4,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    EditorialEyebrow(l10n.settingsSectionProfile),
                    const SizedBox(height: 4),
                    Text(
                      l10n.settingsEditProfile,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () async {
                          await showAvatarPickerSheet(
                            context: ctx,
                            settings: settings,
                          );
                          setLocal(() {});
                        },
                        child: Column(
                          children: <Widget>[
                            UserAvatar(settings: settings, size: 70),
                            const SizedBox(height: 6),
                            Text(
                              l10n.avatarChangePhoto,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: scheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.wizardFirstName,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: firstCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: l10n.wizardFirstNameHint,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.wizardLastName,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: lastCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: l10n.wizardLastNameHint,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.wizardEmail,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AutofillGroup(
                      child: TextField(
                        controller: emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const <String>[AutofillHints.email],
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: l10n.wizardEmailHint,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.wizardBirthDate,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: EdgeInsets.zero,
                      child: AppleListRow(
                        icon: PixiiIcons.cake,
                        iconColor: scheme.onSurface,
                        useMonochromeIcon: true,
                        title: birth != null
                            ? DateFormat.yMMMd(localeName).format(birth!)
                            : l10n.wizardBirthDateSelect,
                        onTap: () async {
                          final DateTime now = DateTime.now();
                          final DateTime? picked =
                              await showAdaptiveDatePicker(
                            context: ctx,
                            initialDate: birth ?? DateTime(now.year - 25),
                            firstDate: DateTime(1920),
                            lastDate: now,
                          );
                          if (picked != null) {
                            setLocal(() => birth = picked);
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
                        await settings.updateProfile(
                          firstName: firstCtrl.text,
                          lastName: lastCtrl.text,
                          email: emailCtrl.text,
                          birthDate: birth,
                        );
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      },
                      child: Text(l10n.commonSave),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openPaydayDialog(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    int payday = settings.paydayDay;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
        final String localeName =
            Localizations.localeOf(sheetCtx).toLanguageTag();

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            final PaydayCycle preview =
                PaydayCycle.forDate(DateTime.now(), payday);

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              EditorialEyebrow(l10n.financeCycleLabel),
                              const SizedBox(height: 4),
                              Text(
                                l10n.settingsPaydayRow,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(
                                PixiiIcons.payday,
                                size: 14,
                                color: AppTheme.paydayAmber,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '$payday',
                                style: tabularAmountStyle(
                                  const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.paydayAmber,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        children: <Widget>[
                          Icon(
                            PixiiIcons.calendar,
                            size: 16,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${l10n.wizardPaydayHelper(payday)} (${preview.formatRange(localeName)})',
                              style: TextStyle(
                                fontSize: 13,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Griglia pulita 1–31 coerente col calendario dell'app
                    GridView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: 31,
                      itemBuilder: (BuildContext _, int index) {
                        final int day = index + 1;
                        final bool selected = day == payday;
                        return GestureDetector(
                          onTap: () => setLocal(() => payday = day),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? scheme.onSurface
                                  : scheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$day',
                              style: tabularAmountStyle(
                                TextStyle(
                                  fontSize: 14,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected
                                      ? scheme.surface
                                      : scheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
                        await settings.updateIncomeSetup(paydayDay: payday);
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      },
                      child: Text(l10n.commonSave),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openEstimatedIncomeDialog(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    double incomeDraft = settings.estimatedMonthlyIncome.clamp(0, 10000);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    EditorialEyebrow(l10n.settingsSectionFinance),
                    const SizedBox(height: 4),
                    Text(
                      l10n.settingsEstimatedIncomeRow,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    IncomeAmountSlider(
                      value: incomeDraft,
                      currencySymbol: settings.currencySymbol,
                      onChanged: (double v) =>
                          setLocal(() => incomeDraft = v),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
                        HapticFeedback.selectionClick();
                        await settings.updateIncomeSetup(
                          estimatedMonthlyIncome: incomeDraft,
                        );
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      },
                      child: Text(l10n.commonSave),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openCalendarSyncSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<({String name, String subtitle, IconData icon})> providers =
        <({String name, String subtitle, IconData icon})>[
      (
        name: 'Apple Calendar (iCloud)',
        subtitle: l10n.settingsCalendarSyncComingSoon,
        icon: PixiiIcons.cloud,
      ),
      (
        name: 'Google Calendar',
        subtitle: l10n.settingsCalendarSyncComingSoon,
        icon: PixiiIcons.globe,
      ),
      (
        name: 'Microsoft Outlook',
        subtitle: l10n.settingsCalendarSyncComingSoon,
        icon: PixiiIcons.mail,
      ),
      (
        name: 'CalDAV',
        subtitle: l10n.settingsCalendarSyncComingSoon,
        icon: PixiiIcons.link,
      ),
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            EditorialEyebrow(l10n.settingsSectionCalendar),
                            const SizedBox(height: 4),
                            Text(
                              l10n.settingsCalendarSyncRow,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.settingsCalendarSyncBadge,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsCalendarSyncSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppleGroupedCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children:
                          List<Widget>.generate(providers.length, (int i) {
                        final ({
                          String name,
                          String subtitle,
                          IconData icon
                        }) p = providers[i];
                        return AppleListRow(
                          icon: p.icon,
                          iconColor: scheme.onSurface,
                          useMonochromeIcon: true,
                          title: p.name,
                          subtitle: p.subtitle,
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              l10n.settingsCalendarConnect,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          showDivider: i < providers.length - 1,
                          onTap: () {
                            showAppToast(
                              context,
                              l10n.settingsCalendarSyncPreviewNotice,
                            );
                          },
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  AppleGroupedCard(
                    tintSoft: true,
                    padding: EdgeInsets.zero,
                    child: AppleListRow(
                      icon: PixiiIcons.repeat,
                      iconColor: scheme.onSurfaceVariant,
                      useMonochromeIcon: true,
                      title: l10n.settingsCalendarTwoWaySync,
                      subtitle: l10n.settingsCalendarSyncComingSoon,
                      trailing: const Switch.adaptive(
                        value: false,
                        onChanged: null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _openProServerSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            EditorialEyebrow(l10n.settingsSectionPro),
                            const SizedBox(height: 4),
                            Text(
                              l10n.settingsProServerRow,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.settingsCalendarSyncBadge,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.paydayAmber,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsProServerSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppleGroupedCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.settingsProServerUrlLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          enabled: false,
                          decoration: InputDecoration(
                            hintText: 'https://sync.example.org',
                            prefixIcon: Icon(PixiiIcons.server, size: 18),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          l10n.settingsProServerTokenLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          enabled: false,
                          decoration: InputDecoration(
                            hintText: '••••••••••••••••',
                            prefixIcon: Icon(PixiiIcons.user, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  AppleGroupedCard(
                    tintSoft: true,
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          PixiiIcons.info,
                          size: 17,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.settingsProUnavailableNotice,
                            style: TextStyle(
                              fontSize: 13,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _openProAiReceiptsSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<({String name, String badge, String desc})> agents =
        <({String name, String badge, String desc})>[
      (
        name: 'Gemini',
        badge: l10n.settingsProAiFreeBadge,
        desc: l10n.settingsProAiGeminiDesc,
      ),
      (
        name: 'Claude',
        badge: 'API Key',
        desc: l10n.settingsProAiClaudeDesc,
      ),
      (
        name: 'ChatGPT',
        badge: 'API Key',
        desc: l10n.settingsProAiChatGptDesc,
      ),
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            EditorialEyebrow(l10n.settingsSectionPro),
                            const SizedBox(height: 4),
                            Text(
                              l10n.settingsProAiRow,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.settingsCalendarSyncBadge,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.paydayAmber,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsProAiSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppleGroupedCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: List<Widget>.generate(agents.length, (int i) {
                        final ({String name, String badge, String desc}) agent =
                            agents[i];
                        return AppleListRow(
                          icon: PixiiIcons.sparkles,
                          iconColor: scheme.onSurface,
                          useMonochromeIcon: true,
                          title: agent.name,
                          subtitle: agent.desc,
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              agent.badge,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          showDivider: i < agents.length - 1,
                          onTap: () {
                            showAppToast(
                              context,
                              l10n.settingsProUnavailableNotice,
                            );
                          },
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  AppleGroupedCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.settingsProAiApiKeyLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          enabled: false,
                          decoration: InputDecoration(
                            hintText: 'AIzaSy••••••••••••••••••••',
                            prefixIcon: Icon(PixiiIcons.receiptScan, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _paletteName(AppLocalizations l10n, String id) {
    return switch (id) {
      'default_light' => l10n.themeClassicWhite,
      'default_dark' => l10n.themeClassicDark,
      'porcelain' => l10n.themeLightPorcelain,
      'glacier' => l10n.themeLightGlacier,
      'cashmere' => l10n.themeLightCashmere,
      'rose_quartz' => l10n.themeLightRoseQuartz,
      'botanical' => l10n.themeLightBotanical,
      'bordeaux' => l10n.themeLightBordeaux,
      'peach_aqua' => l10n.themeLightPeachAqua,
      'sky_cream' => l10n.themeLightSkyCream,
      'obsidian' => l10n.themeDarkObsidian,
      'nightfall' => l10n.themeDarkNightfall,
      'pinewood' => l10n.themeDarkPinewood,
      'velvet_plum' => l10n.themeDarkVelvetPlum,
      'twilight' => l10n.themeDarkTwilight,
      'mocha_gold' => l10n.themeDarkMochaGold,
      'cobalt' => l10n.themeDarkCobalt,
      'emerald_lime' => l10n.themeDarkEmerald,
      _ => id,
    };
  }

  Widget _buildPaletteGroup({
    required BuildContext context,
    required AppLocalizations l10n,
    required String groupTitle,
    required List<AppPalettePreset> presets,
    required String? activeId,
    required ValueChanged<String> onSelect,
  }) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final int rowCount = (presets.length / 3).ceil();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          groupTitle,
          style: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Column(
          children: List<Widget>.generate(rowCount, (int rowIdx) {
            return Padding(
              padding: EdgeInsets.only(bottom: rowIdx < rowCount - 1 ? 8 : 0),
              child: Row(
                children: List<Widget>.generate(3, (int colIdx) {
                  final int index = rowIdx * 3 + colIdx;
                  if (index >= presets.length) {
                    return const Expanded(child: SizedBox.shrink());
                  }
                  final AppPalettePreset preset = presets[index];
                  final bool selected =
                      activeId != null && preset.id == activeId;

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: colIdx < 2 ? 8 : 0),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onSelect(preset.id);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? scheme.surfaceContainerHighest
                                : scheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: selected
                                  ? scheme.primary
                                  : scheme.outlineVariant,
                              width: selected ? 1.7 : 0.9,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  for (final Color c in preset.swatches)
                                    Container(
                                      width: 13,
                                      height: 13,
                                      margin: const EdgeInsets.only(right: 4),
                                      decoration: BoxDecoration(
                                        color: c,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: scheme.onSurface
                                              .withValues(alpha: 0.20),
                                          width: 0.6,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _paletteName(l10n, preset.id),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: scheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            );
          }),
        ),
      ],
    );
  }

  Future<void> _openAndroidUpdatesSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    bool checking = false;
    bool checked = false;
    bool checkFailed = false;
    RemoteVersionInfo? availableUpdate;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            final String statusText;
            final Color statusColor;
            if (availableUpdate != null) {
              statusText = l10n.settingsUpdatesFound(
                availableUpdate!.version,
                availableUpdate!.buildNumber,
              );
              statusColor = AppTheme.paydayAmber;
            } else if (checkFailed) {
              statusText = l10n.settingsUpdatesCheckError;
              statusColor = AppTheme.expenseColor(scheme.brightness);
            } else if (checked) {
              statusText = l10n.settingsUpdatesUpToDate;
              statusColor = AppTheme.incomeColor(scheme.brightness);
            } else {
              statusText = l10n.settingsUpdatesChannel;
              statusColor = scheme.onSurfaceVariant;
            }

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    EditorialEyebrow(l10n.settingsUpdatesSection),
                    const SizedBox(height: 4),
                    Text(
                      l10n.settingsUpdatesRow,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          const DiamondAevumLogo(
                            size: 44,
                            showSurfaceTile: true,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  '${l10n.appName} ${l10n.appVersionTag}',
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  statusText,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: statusColor,
                                    fontWeight: (checked ||
                                            availableUpdate != null ||
                                            checkFailed)
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    AppleGroupedCard(
                      padding: EdgeInsets.zero,
                      child: AppleListRow(
                        icon: PixiiIcons.download,
                        iconColor: scheme.onSurface,
                        useMonochromeIcon: true,
                        title: l10n.settingsUpdatesAutoCheck,
                        subtitle: l10n.settingsUpdatesAutoCheckSub,
                        trailing: Switch.adaptive(
                          value: settings.autoCheckUpdates,
                          onChanged: (bool v) async {
                            HapticFeedback.selectionClick();
                            await settings.setAutoCheckUpdates(v);
                            setLocal(() {});
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: checking
                          ? null
                          : availableUpdate != null
                              ? () {
                                  Navigator.of(sheetCtx).pop();
                                  UpdateCheckService.showUpdatePrompt(
                                    context,
                                    settings,
                                    remoteInfo: availableUpdate,
                                  );
                                }
                              : () async {
                                  HapticFeedback.selectionClick();
                                  setLocal(() {
                                    checking = true;
                                    checkFailed = false;
                                    availableUpdate = null;
                                  });
                                  final RemoteVersionInfo? remote =
                                      await UpdateCheckService
                                          .fetchRemoteVersion();
                                  if (!ctx.mounted) return;
                                  if (remote == null) {
                                    setLocal(() {
                                      checking = false;
                                      checkFailed = true;
                                    });
                                    return;
                                  }
                                  final bool newer =
                                      UpdateCheckService.isRemoteNewer(
                                    remoteVersion: remote.version,
                                    remoteBuild: remote.buildNumber,
                                  );
                                  AppLogger.instance.info(
                                    'UPDATES',
                                    'Manual check: local=${UpdateCheckService.kCurrentVersion}+${UpdateCheckService.kCurrentBuildNumber}, remote=${remote.version}+${remote.buildNumber} -> newer=$newer',
                                  );
                                  setLocal(() {
                                    checking = false;
                                    checked = true;
                                    availableUpdate = newer ? remote : null;
                                  });
                                },
                      child: checking
                          ? SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: scheme.onPrimary,
                              ),
                            )
                          : Text(
                              availableUpdate != null
                                  ? l10n.updateStandaloneDownloadAction
                                  : l10n.settingsUpdatesCheckNow,
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openPermissionManageSheet({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isEnabled,
    required Future<void> Function() onEnable,
  }) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!isEnabled) {
      await onEnable();
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                EditorialEyebrow(l10n.settingsSectionPermissions),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    Icon(icon, size: 22, color: scheme.onSurface),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.incomeColor(scheme.brightness)
                            .withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l10n.settingsNotificationsOn,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.incomeColor(scheme.brightness),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                OutlinedButton(
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    Navigator.of(sheetCtx).pop();
                    NativePermissionsService.openAppSettings();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.expenseColor(scheme.brightness),
                    side: BorderSide(
                      color: AppTheme.expenseColor(scheme.brightness)
                          .withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(l10n.permissionDisableInApp),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _biometricLabel(AppLocalizations l10n) {
    return switch (_securityCaps.biometryType) {
      'faceId' => 'Face ID',
      'touchId' => 'Touch ID',
      'fingerprint' => l10n.securityFingerprintLabel,
      _ => l10n.securityBiometricLabel,
    };
  }

  Future<void> _openPasscodeOptionsSheet(BuildContext context) async {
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
                  style: Theme.of(sheetCtx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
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

  Future<void> _toggleBiometrics(BuildContext context, bool enable) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!enable) {
      await settings.setBiometricsEnabled(false);
      AppLogger.instance.info('SECURITY', 'Biometric unlock disabled');
      return;
    }
    final DeviceSecurityCapabilities freshCaps =
        await NativeSecurityService.getCapabilities();
    if (mounted) setState(() => _securityCaps = freshCaps);
    if (!context.mounted) return;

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

  Future<void> _handleImportData(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final PickedFilePayload? picked = await NativeFileService.pickImportFile();
    if (picked == null || !context.mounted) return;
    final ImportTransactionsResult res = await DataTransferService.importBytes(
      fileName: picked.name,
      bytes: picked.bytes,
      finance: finance,
      l10n: l10n,
    );
    if (!context.mounted) return;
    if (res.importedCount > 0) {
      showAppToast(
        context,
        l10n.importSuccessMessage(res.importedCount),
        icon: PixiiIcons.check,
      );
    } else {
      showAppToast(context, l10n.importEmptyMessage);
    }
  }

  Future<void> _openLanguageSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<({String? code, String label})> options =
        <({String? code, String label})>[
      (code: null, label: l10n.settingsLanguageSystem),
      (code: 'it', label: 'Italiano'),
      (code: 'en', label: 'English'),
      (code: 'es', label: 'Español'),
    ];

    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.settingsLanguageRow,
                  style: Theme.of(sheetCtx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                for (final ({String? code, String label}) opt in options)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    title: Text(
                      opt.label,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: settings.localeCode == opt.code
                        ? Icon(PixiiIcons.check, color: scheme.primary)
                        : null,
                    onTap: () async {
                      await settings.setLocaleCode(opt.code);
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openCurrencySheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    const List<({String symbol, String code})> currencies =
        <({String symbol, String code})>[
      (symbol: '€', code: 'EUR'),
      (symbol: r'$', code: 'USD'),
      (symbol: '£', code: 'GBP'),
      (symbol: 'CHF', code: 'CHF'),
    ];
    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.settingsCurrencyRow,
                  style: Theme.of(sheetCtx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                for (final ({String symbol, String code}) cur in currencies)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    title: Text(
                      '${cur.symbol}  ${cur.code}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: settings.currencySymbol == cur.symbol
                        ? Icon(PixiiIcons.check, color: scheme.primary)
                        : null,
                    onTap: () async {
                      await settings.updateIncomeSetup(
                        currencySymbol: cur.symbol,
                      );
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool isAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
      children: <Widget>[
        EditorialEyebrow(l10n.appName),
        const SizedBox(height: 4),
        Text(
          l10n.settingsTitle,
          style: textTheme.headlineMedium?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.9,
          ),
        ),

        // Profilo
        AppleSectionHeader(title: l10n.settingsSectionProfile),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: InkWell(
            onTap: () => _openProfileDialog(context),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () => showAvatarPickerSheet(
                      context: context,
                      settings: settings,
                    ),
                    child: UserAvatar(settings: settings, size: 50),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          settings.fullName.isNotEmpty
                              ? settings.fullName
                              : settings.displayName,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (settings.email.isNotEmpty)
                          Text(
                            settings.email,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    PixiiIcons.chevronRight,
                    size: 16,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.65),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Ciclo Stipendio & Finanze
        AppleSectionHeader(title: l10n.settingsSectionFinance),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              AppleListRow(
                icon: PixiiIcons.payday,
                iconColor: AppTheme.paydayAmber,
                title: l10n.settingsPaydayRow,
                trailingText: l10n.settingsPaydayValue(settings.paydayDay),
                onTap: () => _openPaydayDialog(context),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.finance,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsEstimatedIncomeRow,
                trailingText:
                    '${settings.estimatedMonthlyIncome.round()} ${settings.currencySymbol}',
                onTap: () => _openEstimatedIncomeDialog(context),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.wallet,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsCurrencyRow,
                trailingText: settings.currencySymbol,
                onTap: () => _openCurrencySheet(context),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.budgetGoal,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.budgetPageTitle,
                trailingText: finance.categoryBudgets.isEmpty
                    ? l10n.budgetNoLimitSet
                    : '${finance.categoryBudgets.length}',
                onTap: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => BudgetLimitsScreen(
                        settings: settings,
                        finance: finance,
                      ),
                    ),
                  );
                },
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.tag,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsCategoriesRow,
                trailingText: '${finance.categories.length}',
                onTap: () => showCategoryManagerSheet(
                  context: context,
                  finance: finance,
                ),
              ),
            ],
          ),
        ),

        // PRO (prima di Calendario — solo anteprima estetica)
        AppleSectionHeader(title: l10n.settingsSectionPro),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              AppleListRow(
                icon: PixiiIcons.server,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsProServerRow,
                subtitle: l10n.settingsProServerRowSub,
                trailingText: l10n.settingsCalendarSyncBadge,
                onTap: () => _openProServerSheet(context),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.receiptScan,
                iconColor: AppTheme.paydayAmber,
                title: l10n.settingsProAiRow,
                subtitle: l10n.settingsProAiRowSub,
                trailingText: l10n.settingsCalendarSyncBadge,
                onTap: () => _openProAiReceiptsSheet(context),
              ),
            ],
          ),
        ),

        // Calendario & Sincronizzazione Account (UI preview — Android & iOS)
        AppleSectionHeader(title: l10n.settingsSectionCalendar),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.calendar,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsCalendarSyncRow,
            subtitle: l10n.settingsCalendarSyncRowSub,
            trailingText: l10n.settingsCalendarSyncBadge,
            onTap: () => _openCalendarSyncSheet(context),
          ),
        ),

        // Lingua (.arb)
        AppleSectionHeader(title: l10n.settingsSectionLanguage),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.globe,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsLanguageRow,
            trailingText: _languageLabel(l10n, settings.localeCode),
            onTap: () => _openLanguageSheet(context),
          ),
        ),

        // Aspetto: selezione diretta tra 9 Temi Chiari e 9 Temi Scuri (un solo tema attivo)
        AppleSectionHeader(title: l10n.settingsSectionAppearance),
        AppleGroupedCard(
          child: Builder(
            builder: (BuildContext ctx) {
              final bool isDarkActive =
                  Theme.of(ctx).brightness == Brightness.dark;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _buildPaletteGroup(
                    context: ctx,
                    l10n: l10n,
                    groupTitle: l10n.settingsThemesLightGroup,
                    presets: AppTheme.lightPresets,
                    activeId: isDarkActive ? null : settings.lightThemeId,
                    onSelect: settings.setLightThemeId,
                  ),
                  const SizedBox(height: 20),
                  Divider(
                    height: 0.8,
                    thickness: 0.8,
                    color: scheme.outlineVariant,
                  ),
                  const SizedBox(height: 18),
                  _buildPaletteGroup(
                    context: ctx,
                    l10n: l10n,
                    groupTitle: l10n.settingsThemesDarkGroup,
                    presets: AppTheme.darkPresets,
                    activeId: isDarkActive ? settings.darkThemeId : null,
                    onSelect: settings.setDarkThemeId,
                  ),
                ],
              );
            },
          ),
        ),

        // Autorizzazioni (Notifiche, Fotocamera e Galleria con prompt nativi OS)
        AppleSectionHeader(title: l10n.settingsSectionPermissions),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              AppleListRow(
                icon: PixiiIcons.bell,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsNotificationsRow,
                trailingText: settings.notificationsEnabled
                    ? l10n.settingsNotificationsOn
                    : l10n.settingsNotificationsOff,
                onTap: () {
                  Navigator.of(context).push<bool>(
                    MaterialPageRoute<bool>(
                      builder: (_) => NotificationPermissionScreen(
                        settings: settings,
                        isModal: true,
                      ),
                    ),
                  );
                },
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.camera,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsCameraRow,
                trailingText: settings.cameraPermissionGranted
                    ? l10n.settingsNotificationsOn
                    : l10n.settingsNotificationsOff,
                onTap: () => _openPermissionManageSheet(
                  context: context,
                  title: l10n.settingsCameraRow,
                  icon: PixiiIcons.camera,
                  isEnabled: settings.cameraPermissionGranted,
                  onEnable: () async {
                    final bool granted =
                        await NativePermissionsService.requestCameraPermission();
                    await settings.saveCameraPermission(granted: granted);
                    if (!granted) {
                      await NativePermissionsService.openAppSettings();
                    }
                    if (context.mounted) {
                      showAppToast(
                        context,
                        granted
                            ? l10n.permissionCameraGrantedToast
                            : l10n.permissionCameraDeniedToast,
                        icon: PixiiIcons.camera,
                      );
                    }
                  },
                ),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.gallery,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsGalleryRow,
                trailingText: settings.galleryPermissionGranted
                    ? l10n.settingsNotificationsOn
                    : l10n.settingsNotificationsOff,
                onTap: () => _openPermissionManageSheet(
                  context: context,
                  title: l10n.settingsGalleryRow,
                  icon: PixiiIcons.gallery,
                  isEnabled: settings.galleryPermissionGranted,
                  onEnable: () async {
                    final bool granted =
                        await NativePermissionsService.requestGalleryPermission();
                    await settings.saveGalleryPermission(granted: granted);
                    if (!granted) {
                      await NativePermissionsService.openAppSettings();
                    }
                    if (context.mounted) {
                      showAppToast(
                        context,
                        granted
                            ? l10n.permissionGalleryGrantedToast
                            : l10n.permissionGalleryDeniedToast,
                        icon: PixiiIcons.gallery,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),

        // Sicurezza (PIN 4/6 cifre, Tempo richiesta, Face ID / Touch ID / Biometria, Scuoti)
        AppleSectionHeader(title: l10n.securitySectionTitle),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              AppleListRow(
                icon: settings.hasPasscode
                    ? PixiiIcons.lockShield
                    : PixiiIcons.lock,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.securityPasscodeRow,
                trailingText: settings.hasPasscode
                    ? l10n.securityPinDigitsOption(settings.passcodeLength)
                    : l10n.settingsNotificationsOff,
                onTap: () => _openPasscodeOptionsSheet(context),
                showDivider: true,
              ),
              if (settings.hasPasscode)
                AppleListRow(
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
                  showDivider: true,
                ),
              if (_securityCaps.biometricsSupported ||
                  _securityCaps.biometricsAvailable)
                AppleListRow(
                  icon: PixiiIcons.biometric,
                  leadingIcon: BiometricIcon(
                    biometryType: _securityCaps.biometryType,
                    size: 19,
                    color: scheme.onSurface,
                  ),
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: _biometricLabel(l10n),
                  subtitle: l10n.securityBiometricSub,
                  trailing: Switch.adaptive(
                    value: settings.biometricsEnabled,
                    onChanged: (bool v) {
                      HapticFeedback.selectionClick();
                      _toggleBiometrics(context, v);
                    },
                  ),
                  onTap: () =>
                      _toggleBiometrics(context, !settings.biometricsEnabled),
                  showDivider: true,
                ),
              if (_securityCaps.shakeSupported)
                AppleListRow(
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
                  onTap: () => settings
                      .setShakeToHideEnabled(!settings.shakeToHideEnabled),
                  showDivider: true,
                ),
              AppleListRow(
                icon: settings.amountsHidden
                    ? PixiiIcons.eyeSlash
                    : PixiiIcons.eye,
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
              ),
            ],
          ),
        ),

        // Avanzate (Export/Import CSV & Excel, Aggiornamenti solo su Android Standalone + Modalità Debug)
        AppleSectionHeader(title: l10n.settingsSectionAdvanced),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              AppleListRow(
                icon: PixiiIcons.exportFile,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.exportRowTitle,
                subtitle: l10n.exportRowSub,
                onTap: () => showDataExportSheet(
                  context: context,
                  settings: settings,
                  finance: finance,
                ),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.importFile,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.importRowTitle,
                subtitle: l10n.importRowSub,
                onTap: () => _handleImportData(context),
                showDivider: true,
              ),
              if (settings.showStandaloneAndroidUpdates)
                AppleListRow(
                  icon: PixiiIcons.download,
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: l10n.settingsUpdatesRow,
                  subtitle: l10n.settingsUpdatesRowSub,
                  trailingText: l10n.appVersionTag,
                  onTap: () => _openAndroidUpdatesSheet(context),
                  showDivider: true,
                ),
              AppleListRow(
                icon: PixiiIcons.info,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsDebugMode,
                subtitle: l10n.settingsDebugModeSub,
                trailing: Switch.adaptive(
                  value: settings.debugMode,
                  onChanged: (bool v) {
                    HapticFeedback.selectionClick();
                    settings.setDebugMode(v);
                  },
                ),
                onTap: () => settings.setDebugMode(!settings.debugMode),
              ),
            ],
          ),
        ),

        // Strumenti di test visibili SOLO quando Modalità Debug è attiva
        if (settings.debugMode) ...<Widget>[
          AppleSectionHeader(title: l10n.settingsSectionDebug),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                AnimatedBuilder(
                  animation: AppLogger.instance,
                  builder: (BuildContext ctx, Widget? _) {
                    return AppleListRow(
                      icon: PixiiIcons.license,
                      iconColor: scheme.onSurface,
                      useMonochromeIcon: true,
                      title: l10n.debugLogsTitle,
                      subtitle: l10n.debugLogsSub,
                      trailingText: '${AppLogger.instance.count}',
                      showDivider: true,
                      onTap: () {
                        Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => const DebugLogsScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),
                if (isAndroid)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.debugDistributionTitle,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.debugDistributionSub,
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppleSegmentedControl<AndroidDistributionChannel>(
                          values: const <AndroidDistributionChannel>[
                            AndroidDistributionChannel.standalone,
                            AndroidDistributionChannel.playstore,
                          ],
                          selected: settings.effectiveAndroidDistribution,
                          labelBuilder: (AndroidDistributionChannel c) =>
                              c == AndroidDistributionChannel.standalone
                                  ? 'Standalone'
                                  : 'Play Store',
                          onChanged: (AndroidDistributionChannel c) {
                            settings.setDebugAndroidDistribution(c);
                            AppLogger.instance.info(
                              'UPDATES',
                              'Debug Android distribution switched to ${c.name}',
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                if (isAndroid)
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Divider(
                      height: 0.6,
                      thickness: 0.6,
                      color: scheme.outlineVariant,
                    ),
                  ),
                AppleListRow(
                  icon: PixiiIcons.download,
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: l10n.debugTestUpdatePrompt,
                  subtitle: l10n.debugTestUpdatePromptSub,
                  showDivider: true,
                  onTap: () =>
                      UpdateCheckService.showUpdatePrompt(context, settings),
                ),
                AppleListRow(
                  icon: PixiiIcons.sparkles,
                  iconColor: AppTheme.incomeColor(scheme.brightness),
                  title: l10n.settingsDebugSeedData,
                  subtitle: l10n.settingsDebugSeedDataSub,
                  showDivider: true,
                  onTap: () async {
                    await finance.seedDebugSampleData(
                      paydayDay: settings.paydayDay,
                      estimatedIncome: settings.estimatedMonthlyIncome,
                    );
                    if (context.mounted) {
                      showAppToast(context, l10n.settingsDebugSeedDone);
                    }
                  },
                ),
                AppleListRow(
                  icon: PixiiIcons.delete,
                  iconColor: AppTheme.expenseColor(scheme.brightness),
                  title: l10n.settingsDebugClearData,
                  subtitle: l10n.settingsDebugClearDataSub,
                  showDivider: true,
                  onTap: () async {
                    await finance.clearAllTransactionsAndEvents();
                    if (context.mounted) {
                      showAppToast(context, l10n.settingsDebugClearDone);
                    }
                  },
                ),
                AppleListRow(
                  icon: PixiiIcons.tag,
                  iconColor: scheme.primary,
                  title: l10n.settingsDebugResetCategories,
                  subtitle: l10n.settingsDebugResetCategoriesSub,
                  showDivider: true,
                  onTap: () async {
                    await finance.resetCategoriesToDefaults();
                    if (context.mounted) {
                      showAppToast(
                        context,
                        l10n.settingsDebugResetCategoriesDone,
                      );
                    }
                  },
                ),
                AppleListRow(
                  icon: PixiiIcons.repeat,
                  iconColor: const Color(0xFFAF52DE),
                  title: l10n.settingsRestartWizard,
                  subtitle: l10n.settingsRestartWizardSub,
                  onTap: settings.restartOnboarding,
                ),
              ],
            ),
          ),
        ],

        // Info (Nome app, versione, autore e licenza della repository)
        AppleSectionHeader(title: l10n.settingsSectionInfo),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: <Widget>[
                    const DiamondAevumLogo(size: 46, showSurfaceTile: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            l10n.appName,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            l10n.settingsVersionInfo,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Divider(
                  height: 0.8,
                  thickness: 0.8,
                  color: scheme.outlineVariant,
                ),
              ),
              AppleListRow(
                icon: PixiiIcons.author,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsAuthorRow,
                subtitle: 'Shining126 - Luis Stefano Pislaru',
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.license,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsLicenseRow,
                trailingText: 'Apache 2.0',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
