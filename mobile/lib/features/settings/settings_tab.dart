import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_distribution.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/services/app_logger.dart';
import '../../core/services/data_transfer_service.dart';
import '../../core/services/local_data_eraser.dart';
import '../../core/services/native_calendar_service.dart';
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
import '../onboarding/widgets/first_launch_intro.dart';
import '../profile/avatar_picker_sheet.dart';
import '../security/app_lock_screen.dart';
import 'debug_logs_screen.dart';
import 'legal_screen.dart';
import 'widgets/ai_receipts_sheet.dart';
import 'widgets/calendar_sync_sheet.dart';
import 'widgets/data_erase_overlay.dart';
import 'widgets/data_export_sheet.dart';

/// Grouped **Settings** tab with live highlighter search:
/// Profile (avatar presets & gallery/camera crop), Finance, Data Sync,
/// Advanced (CSV/Excel export & import, AI & offline OCR receipt scanning),
/// Language, Appearance (collapsible 9+9 themes), Permissions, Security,
/// Updates (standalone Android), hidden Debug Mode tools, Info, and Danger zone.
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
  late final TextEditingController _searchCtrl;
  late final FocusNode _searchFocusNode;
  String _searchQuery = '';

  AppSettingsController get settings => widget.settings;
  FinanceController get finance => widget.finance;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);
    WidgetsBinding.instance.addObserver(this);
    _refreshNativeStates();
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    _searchCtrl.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool _matchesQuery(List<String?> fields) {
    final String q = normalizeSearchText(_searchQuery.trim());
    if (q.isEmpty) return true;
    for (final String? f in fields) {
      if (f != null && f.isNotEmpty && normalizeSearchText(f).contains(q)) {
        return true;
      }
    }
    return false;
  }

  List<Widget> _buildFilteredSection({
    required String headerTitle,
    required List<({List<String?> keywords, Widget Function(bool showDivider) builder})>
        rows,
  }) {
    final bool headerMatches =
        _searchQuery.trim().isNotEmpty && _matchesQuery(<String?>[headerTitle]);
    final List<Widget Function(bool showDivider)> visible =
        <Widget Function(bool showDivider)>[];
    for (final ({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        }) row in rows) {
      if (headerMatches || _matchesQuery(row.keywords)) {
        visible.add(row.builder);
      }
    }
    if (visible.isEmpty) return const <Widget>[];
    return <Widget>[
      AppleSectionHeader(title: headerTitle),
      AppleGroupedCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: List<Widget>.generate(
            visible.length,
            (int i) => visible[i](i < visible.length - 1),
          ),
        ),
      ),
    ];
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

                    // Clean 1–31 grid aligned with the app's Calendar design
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

  Future<void> _openCalendarSyncSheet(BuildContext context) {
    return showCalendarSyncSheet(context: context, settings: settings);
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
                            EditorialEyebrow(l10n.settingsSectionDataSync),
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
        HighlightedText(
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
                              HighlightedText(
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

  Future<bool> _confirmErase({
    required String title,
    required String body,
    required String action,
  }) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogCtx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(body)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(AppLocalizations.of(dialogCtx).commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor:
                  AppTheme.expenseColor(Theme.of(dialogCtx).brightness),
            ),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  /// Two confirmations, plus the passcode when one is set.
  Future<void> _handleEraseAllData() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool wantsErase = await _confirmErase(
      title: l10n.eraseConfirmTitle,
      body: l10n.eraseConfirmBody,
      action: l10n.commonContinue,
    );
    if (!wantsErase || !mounted) return;
    if (widget.settings.hasPasscode) {
      final bool verified = await showPasscodeVerifySheet(
        context: context,
        settings: widget.settings,
        titleOverride: l10n.eraseVerifyTitle,
      );
      if (!verified || !mounted) return;
    }
    final bool confirmed = await _confirmErase(
      title: l10n.eraseFinalTitle,
      body: l10n.eraseFinalBody,
      action: l10n.eraseFinalAction,
    );
    if (!confirmed) return;
    Future<void> erase() => LocalDataEraser.eraseAll(
          settings: widget.settings,
          finance: widget.finance,
        );
    final DataEraseOverlayState? animation =
        mounted ? DataEraseOverlay.maybeOf(context) : null;
    await (animation == null ? erase() : animation.play(erase));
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
    final bool searching = _searchQuery.trim().isNotEmpty;

    final String profileDisplayName =
        settings.fullName.isNotEmpty ? settings.fullName : settings.displayName;
    final String ocrSubtitle = defaultTargetPlatform == TargetPlatform.iOS
        ? l10n.settingsOcrRowSubIos
        : l10n.settingsOcrRowSubAndroid;

    final List<Widget> sections = <Widget>[];

    // 1. Profile
    if (_matchesQuery(<String?>[
      l10n.settingsSectionProfile,
      profileDisplayName,
      settings.email,
      l10n.settingsEditProfile,
      l10n.avatarPickerTitle,
    ])) {
      sections.addAll(<Widget>[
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
                        HighlightedText(
                          profileDisplayName,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (settings.email.isNotEmpty)
                          HighlightedText(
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
      ]);
    }

    // 2. Finance
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionFinance,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.settingsPaydayRow,
              l10n.settingsPaydayValue(settings.paydayDay),
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.payday,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsPaydayRow,
              trailingText: l10n.settingsPaydayValue(settings.paydayDay),
              onTap: () => _openPaydayDialog(context),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.settingsEstimatedIncomeRow,
              '${settings.estimatedMonthlyIncome.round()} ${settings.currencySymbol}',
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.finance,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsEstimatedIncomeRow,
              trailingText:
                  '${settings.estimatedMonthlyIncome.round()} ${settings.currencySymbol}',
              onTap: () => _openEstimatedIncomeDialog(context),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.settingsCurrencyRow,
              settings.currencySymbol,
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.wallet,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsCurrencyRow,
              trailingText: settings.currencySymbol,
              onTap: () => _openCurrencySheet(context),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.budgetPageTitle,
              l10n.budgetNoLimitSet,
            ],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[l10n.settingsCategoriesRow],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.tag,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsCategoriesRow,
              trailingText: '${finance.categories.length}',
              onTap: () => showCategoryManagerSheet(
                context: context,
                finance: finance,
              ),
              showDivider: div,
            ),
          ),
        ],
      ),
    );

    // 3. Data Sync (Personal Server Account & Device Calendars)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionDataSync,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.settingsProServerRow,
              l10n.settingsProServerRowSub,
              l10n.settingsCalendarSyncBadge,
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.server,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsProServerRow,
              subtitle: l10n.settingsProServerRowSub,
              trailingText: l10n.settingsCalendarSyncBadge,
              onTap: () => _openProServerSheet(context),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.settingsCalendarSyncRow,
              l10n.settingsCalendarSyncRowSub,
              l10n.settingsSectionCalendar,
              'iCloud',
              'Google',
              'Outlook',
              'CalDAV',
            ],
            builder: (bool div) => AnimatedBuilder(
              animation: DeviceCalendarStore.instance,
              builder: (BuildContext _, Widget? _) {
                final DeviceCalendarStore calStore =
                    DeviceCalendarStore.instance;
                final bool synced =
                    calStore.hasPermission && settings.calendarSyncEnabled;
                return AppleListRow(
                  icon: PixiiIcons.calendar,
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: l10n.settingsCalendarSyncRow,
                  subtitle: l10n.settingsCalendarSyncRowSub,
                  trailingText: synced
                      ? l10n.settingsNotificationsOn
                      : l10n.settingsNotificationsOff,
                  onTap: () => _openCalendarSyncSheet(context),
                  showDivider: div,
                );
              },
            ),
          ),
        ],
      ),
    );

    // 4. Advanced (immediately after Data Sync: Export/Import first, then AI & OCR Receipt Scanning)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionAdvanced,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.exportRowTitle,
              l10n.exportRowSub,
              'CSV',
              'Excel',
              'xlsx',
            ],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.importRowTitle,
              l10n.importRowSub,
              'CSV',
              'Excel',
              'xlsx',
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.importFile,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.importRowTitle,
              subtitle: l10n.importRowSub,
              onTap: () => _handleImportData(context),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.settingsProAiRow,
              l10n.settingsProAiRowSub,
              'AI',
              'Gemini',
              'Claude',
              'ChatGPT',
              'API Key',
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.receiptScan,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsProAiRow,
              subtitle: l10n.settingsProAiRowSub,
              trailingText: settings.isAnyReceiptScanningReady
                  ? l10n.settingsNotificationsOn
                  : l10n.aiConfigureAction,
              onTap: () => showAiReceiptsConfigSheet(
                context: context,
                settings: settings,
              ),
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[
              l10n.settingsOcrRowTitle,
              ocrSubtitle,
              'OCR',
              'scontrini',
              'receipt',
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.ocrScan,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsOcrRowTitle,
              subtitle: ocrSubtitle,
              trailing: Switch.adaptive(
                value: settings.ocrReceiptEnabled,
                onChanged: (bool v) {
                  HapticFeedback.selectionClick();
                  settings.setOcrReceiptEnabled(v);
                },
              ),
              onTap: () =>
                  settings.setOcrReceiptEnabled(!settings.ocrReceiptEnabled),
              showDivider: div,
            ),
          ),
          if (settings.ocrReceiptEnabled)
            (
              keywords: <String?>[
                l10n.settingsOcrEnhanceTitle,
                l10n.settingsOcrEnhanceSub,
                'OCR',
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.imageEnhance,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsOcrEnhanceTitle,
                subtitle: l10n.settingsOcrEnhanceSub,
                trailing: Switch.adaptive(
                  value: settings.ocrEnhanceImage,
                  onChanged: (bool v) {
                    HapticFeedback.selectionClick();
                    settings.setOcrEnhanceImage(v);
                  },
                ),
                onTap: () =>
                    settings.setOcrEnhanceImage(!settings.ocrEnhanceImage),
                showDivider: div,
              ),
            ),
          if (settings.ocrReceiptEnabled && settings.isAiReceiptScanningReady)
            (
              keywords: <String?>[
                l10n.settingsReceiptEngineTitle,
                l10n.settingsReceiptEngineOcr,
                l10n.settingsReceiptEngineAi,
              ],
              builder: (bool div) => Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        HighlightedText(
                          l10n.settingsReceiptEngineTitle,
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppleSegmentedControl<String>(
                          values: const <String>['ocr', 'ai'],
                          selected: settings.effectiveReceiptEngine,
                          labelBuilder: (String id) => id == 'ai'
                              ? l10n.settingsReceiptEngineAi
                              : l10n.settingsReceiptEngineOcr,
                          onChanged: settings.setPreferredReceiptEngine,
                        ),
                      ],
                    ),
                  ),
                  if (div)
                    Padding(
                      padding: const EdgeInsets.only(left: 56),
                      child: Divider(
                        height: 0.6,
                        thickness: 0.6,
                        color: scheme.outlineVariant,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );

    // 5. Language (.arb)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionLanguage,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.settingsLanguageRow,
              _languageLabel(l10n, settings.localeCode),
              'Italiano',
              'English',
              'Español',
            ],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.globe,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsLanguageRow,
              trailingText: _languageLabel(l10n, settings.localeCode),
              onTap: () => _openLanguageSheet(context),
              showDivider: div,
            ),
          ),
        ],
      ),
    );

    // 6. Appearance (Auto/Light/Dark segmented control + lightweight animated expansion for all 18 themes)
    final List<String> allThemeNames = <String>[
      for (final AppPalettePreset p in AppTheme.lightPresets)
        _paletteName(l10n, p.id),
      for (final AppPalettePreset p in AppTheme.darkPresets)
        _paletteName(l10n, p.id),
    ];
    final bool matchedSpecificTheme = searching &&
        _matchesQuery(<String?>[
          l10n.settingsThemesLightGroup,
          l10n.settingsThemesDarkGroup,
          ...allThemeNames,
        ]);
    if (_matchesQuery(<String?>[
      l10n.settingsSectionAppearance,
      l10n.settingsThemeMode,
      l10n.settingsThemeAuto,
      l10n.settingsThemeLight,
      l10n.settingsThemeDark,
      l10n.settingsThemesLightGroup,
      l10n.settingsThemesDarkGroup,
      l10n.settingsThemesShowMore,
      ...allThemeNames,
    ])) {
      sections.addAll(<Widget>[
        AppleSectionHeader(title: l10n.settingsSectionAppearance),
        _AppearanceThemesCard(
          settings: settings,
          forceExpand: matchedSpecificTheme,
          buildPalettes: (BuildContext ctx) {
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
      ]);
    }

    // 7. Permissions (Notifications, Camera, Gallery, Calendar)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionPermissions,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.settingsNotificationsRow,
              settings.notificationsEnabled
                  ? l10n.settingsNotificationsOn
                  : l10n.settingsNotificationsOff,
            ],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[l10n.settingsCameraRow],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[l10n.settingsGalleryRow],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          (
            keywords: <String?>[l10n.settingsSectionCalendar],
            builder: (bool div) => AnimatedBuilder(
              animation: DeviceCalendarStore.instance,
              builder: (BuildContext _, Widget? _) {
                final bool calGranted =
                    DeviceCalendarStore.instance.hasPermission;
                return AppleListRow(
                  icon: PixiiIcons.calendar,
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: l10n.settingsSectionCalendar,
                  trailingText: calGranted
                      ? l10n.settingsNotificationsOn
                      : l10n.settingsNotificationsOff,
                  onTap: () => _openPermissionManageSheet(
                    context: context,
                    title: l10n.settingsSectionCalendar,
                    icon: PixiiIcons.calendar,
                    isEnabled: calGranted,
                    onEnable: () async {
                      final bool granted =
                          await NativeCalendarService.requestPermission();
                      if (granted) {
                        await DeviceCalendarStore.instance.refresh(
                          syncEnabled: settings.calendarSyncEnabled,
                          selectedCalendarIds: settings.selectedCalendarIds,
                        );
                      } else {
                        await NativePermissionsService.openAppSettings();
                      }
                    },
                  ),
                  showDivider: div,
                );
              },
            ),
          ),
        ],
      ),
    );

    // 8. Security (4/6-digit Passcode, Lock Timeout, Face ID / Touch ID / Biometrics, Shake-to-Hide)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.securitySectionTitle,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[
              l10n.securityPasscodeRow,
              'PIN',
              if (settings.hasPasscode)
                l10n.securityPinDigitsOption(settings.passcodeLength),
            ],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
          if (settings.hasPasscode)
            (
              keywords: <String?>[
                l10n.securityTimeoutRow,
                formatPasscodeTimeoutLabel(
                  l10n,
                  settings.passcodeTimeoutSeconds,
                ),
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
          if (_securityCaps.biometricsSupported ||
              _securityCaps.biometricsAvailable)
            (
              keywords: <String?>[
                _biometricLabel(l10n),
                l10n.securityBiometricSub,
                'Face ID',
                'Touch ID',
              ],
              builder: (bool div) => AppleListRow(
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
                showDivider: div,
              ),
            ),
          if (_securityCaps.shakeSupported)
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
                onTap: () => settings
                    .setShakeToHideEnabled(!settings.shakeToHideEnabled),
                showDivider: div,
              ),
            ),
          (
            keywords: <String?>[
              l10n.securityHideAmountsRow,
              l10n.securityHideAmountsSub,
            ],
            builder: (bool div) => AppleListRow(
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
              showDivider: div,
            ),
          ),
        ],
      ),
    );

    // 9. Updates (dedicated section, visible on Standalone Android builds only)
    if (settings.showStandaloneAndroidUpdates) {
      sections.addAll(
        _buildFilteredSection(
          headerTitle: l10n.settingsUpdatesSection,
          rows: <({
            List<String?> keywords,
            Widget Function(bool showDivider) builder
          })>[
            (
              keywords: <String?>[
                l10n.settingsUpdatesRow,
                l10n.settingsUpdatesRowSub,
                l10n.appVersionTag,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.download,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsUpdatesRow,
                subtitle: l10n.settingsUpdatesRowSub,
                trailingText: l10n.appVersionTag,
                onTap: () => _openAndroidUpdatesSheet(context),
                showDivider: div,
              ),
            ),
          ],
        ),
      );
    }

    // 10. Debug Tools (visible exclusively when Debug Mode is toggled via long-press on the Info app icon)
    if (settings.debugMode) {
      sections.addAll(
        _buildFilteredSection(
          headerTitle: l10n.settingsSectionDebug,
          rows: <({
            List<String?> keywords,
            Widget Function(bool showDivider) builder
          })>[
            (
              keywords: <String?>[
                l10n.debugLogsTitle,
                l10n.debugLogsSub,
              ],
              builder: (bool div) => AnimatedBuilder(
                animation: AppLogger.instance,
                builder: (BuildContext ctx, Widget? _) {
                  return AppleListRow(
                    icon: PixiiIcons.license,
                    iconColor: scheme.onSurface,
                    useMonochromeIcon: true,
                    title: l10n.debugLogsTitle,
                    subtitle: l10n.debugLogsSub,
                    trailingText: '${AppLogger.instance.count}',
                    showDivider: div,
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
            ),
            if (isAndroid)
              (
                keywords: <String?>[
                  l10n.debugDistributionTitle,
                  l10n.debugDistributionSub,
                  'Standalone',
                  'Play Store',
                ],
                builder: (bool div) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          HighlightedText(
                            l10n.debugDistributionTitle,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          HighlightedText(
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
                    if (div)
                      Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: Divider(
                          height: 0.6,
                          thickness: 0.6,
                          color: scheme.outlineVariant,
                        ),
                      ),
                  ],
                ),
              ),
            (
              keywords: <String?>[
                l10n.debugTestUpdatePrompt,
                l10n.debugTestUpdatePromptSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.download,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.debugTestUpdatePrompt,
                subtitle: l10n.debugTestUpdatePromptSub,
                showDivider: div,
                onTap: () =>
                    UpdateCheckService.showUpdatePrompt(context, settings),
              ),
            ),
            (
              keywords: <String?>[
                l10n.debugPlayIntro,
                l10n.debugPlayIntroSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.sparkles,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.debugPlayIntro,
                subtitle: l10n.debugPlayIntroSub,
                showDivider: div,
                onTap: () => FirstLaunchIntro.preview(context),
              ),
            ),
            (
              keywords: <String?>[
                l10n.settingsDebugSeedData,
                l10n.settingsDebugSeedDataSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.sparkles,
                iconColor: AppTheme.incomeColor(scheme.brightness),
                title: l10n.settingsDebugSeedData,
                subtitle: l10n.settingsDebugSeedDataSub,
                showDivider: div,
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
            ),
            (
              keywords: <String?>[
                l10n.settingsDebugClearData,
                l10n.settingsDebugClearDataSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.delete,
                iconColor: AppTheme.expenseColor(scheme.brightness),
                title: l10n.settingsDebugClearData,
                subtitle: l10n.settingsDebugClearDataSub,
                showDivider: div,
                onTap: () async {
                  await finance.clearAllTransactionsAndEvents();
                  if (context.mounted) {
                    showAppToast(context, l10n.settingsDebugClearDone);
                  }
                },
              ),
            ),
            (
              keywords: <String?>[
                l10n.settingsDebugResetCategories,
                l10n.settingsDebugResetCategoriesSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.tag,
                iconColor: scheme.primary,
                title: l10n.settingsDebugResetCategories,
                subtitle: l10n.settingsDebugResetCategoriesSub,
                showDivider: div,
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
            ),
            (
              keywords: <String?>[
                l10n.settingsRestartWizard,
                l10n.settingsRestartWizardSub,
              ],
              builder: (bool div) => AppleListRow(
                icon: PixiiIcons.repeat,
                iconColor: const Color(0xFFAF52DE),
                title: l10n.settingsRestartWizard,
                subtitle: l10n.settingsRestartWizardSub,
                showDivider: div,
                onTap: settings.restartOnboarding,
              ),
            ),
          ],
        ),
      );
    }

    // 11. Info (App name, version, author, license — long-press app icon toggles hidden Debug Mode)
    if (_matchesQuery(<String?>[
      l10n.settingsSectionInfo,
      l10n.appName,
      l10n.settingsVersionInfo,
      l10n.settingsAuthorRow,
      'Shining126 - Luis Stefano Pislaru',
      l10n.settingsLicenseRow,
      'Apache 2.0',
      l10n.legalRowTitle,
      l10n.legalRowSub,
      l10n.licensesRowTitle,
      l10n.licensesRowSub,
    ])) {
      sections.addAll(<Widget>[
        AppleSectionHeader(title: l10n.settingsSectionInfo),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: <Widget>[
                    GestureDetector(
                      onLongPress: () async {
                        HapticFeedback.heavyImpact();
                        final bool next = !settings.debugMode;
                        await settings.setDebugMode(next);
                        if (context.mounted) {
                          showAppToast(
                            context,
                            next
                                ? l10n.settingsDebugEnabledToast
                                : l10n.settingsDebugDisabledToast,
                            icon: PixiiIcons.info,
                          );
                        }
                      },
                      child: const DiamondAevumLogo(
                        size: 46,
                        showSurfaceTile: true,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          HighlightedText(
                            l10n.appName,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          HighlightedText(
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
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.lockShield,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.legalRowTitle,
                subtitle: l10n.legalRowSub,
                onTap: () => Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute<void>(builder: (_) => const LegalScreen()),
                ),
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.license,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.licensesRowTitle,
                subtitle: l10n.licensesRowSub,
                onTap: () => Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute<void>(
                    builder: (BuildContext pageCtx) {
                      final ThemeData theme = Theme.of(pageCtx);
                      // An opaque app bar keeps status bar icons readable.
                      return Theme(
                        data: theme.copyWith(
                          appBarTheme: theme.appBarTheme.copyWith(
                            backgroundColor: theme.scaffoldBackgroundColor,
                          ),
                        ),
                        child: LicensePage(
                          applicationName: l10n.appName,
                          applicationVersion: l10n.settingsVersionInfo,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ]);
    }

    // 12. Danger zone (irreversible actions, always last)
    sections.addAll(
      _buildFilteredSection(
        headerTitle: l10n.settingsSectionDanger,
        rows: <({
          List<String?> keywords,
          Widget Function(bool showDivider) builder
        })>[
          (
            keywords: <String?>[l10n.eraseRowTitle, l10n.eraseRowSub],
            builder: (bool div) => AppleListRow(
              icon: PixiiIcons.delete,
              iconColor: AppTheme.expenseColor(scheme.brightness),
              title: l10n.eraseRowTitle,
              subtitle: l10n.eraseRowSub,
              onTap: _handleEraseAllData,
              showDivider: div,
            ),
          ),
        ],
      ),
    );

    return SearchHighlightScope(
      query: _searchQuery,
      child: ListView(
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
          const SizedBox(height: 14),

          // Floating capsule search bar matching Diamond-Aevum's editorial surface styling
          GestureDetector(
            onTap: () => _searchFocusNode.requestFocus(),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: _searchFocusNode.hasFocus || searching
                      ? scheme.onSurface.withValues(alpha: 0.28)
                      : scheme.outlineVariant,
                  width: _searchFocusNode.hasFocus || searching ? 1.1 : 0.8,
                ),
                boxShadow: scheme.brightness == Brightness.dark
                    ? null
                    : <BoxShadow>[
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 18,
                          offset: const Offset(0, 5),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    PixiiIcons.search,
                    size: 17,
                    color: _searchFocusNode.hasFocus || searching
                        ? scheme.onSurface
                        : scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: const InputDecorationTheme(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                        ),
                      ),
                      child: TextField(
                        controller: _searchCtrl,
                        focusNode: _searchFocusNode,
                        textInputAction: TextInputAction.search,
                        cursorColor: scheme.primary,
                        onChanged: (String value) {
                          setState(() => _searchQuery = value);
                        },
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.15,
                          color: scheme.onSurface,
                        ),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          filled: false,
                          fillColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          hintText: l10n.settingsSearchHint,
                          hintStyle: TextStyle(
                            color:
                                scheme.onSurfaceVariant.withValues(alpha: 0.8),
                            fontSize: 14.5,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.15,
                          ),
                        ),
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 160),
                    transitionBuilder: (Widget child, Animation<double> anim) =>
                        ScaleTransition(
                      scale: anim,
                      child: FadeTransition(opacity: anim, child: child),
                    ),
                    child: searching
                        ? GestureDetector(
                            key: const ValueKey<String>('search-clear'),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                            child: Container(
                              width: 22,
                              height: 22,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerHigh,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                PixiiIcons.close,
                                size: 12,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(
                            key: ValueKey<String>('search-empty'),
                          ),
                  ),
                ],
              ),
            ),
          ),

          if (sections.isEmpty && searching) ...<Widget>[
            const SizedBox(height: 22),
            AppleGroupedCard(
              tintSoft: true,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
              child: Column(
                children: <Widget>[
                  Icon(
                    PixiiIcons.search,
                    size: 26,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.settingsSearchEmpty(_searchQuery.trim()),
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ] else
            ...sections,
        ],
      ),
    );
  }
}

/// Compact & reactive **Appearance** card:
/// displays the `Auto | Light | Dark` segmented control + **Show more** by default;
/// tapping **Show more** smoothly transitions (fade + subtle scale) into the full
/// 9 Light + 9 Dark palette grid with a **Show less** action to collapse back.
class _AppearanceThemesCard extends StatefulWidget {
  const _AppearanceThemesCard({
    required this.settings,
    required this.buildPalettes,
    this.forceExpand = false,
  });

  final AppSettingsController settings;
  final WidgetBuilder buildPalettes;
  final bool forceExpand;

  @override
  State<_AppearanceThemesCard> createState() => _AppearanceThemesCardState();
}

class _AppearanceThemesCardState extends State<_AppearanceThemesCard> {
  bool _expanded = false;

  void _toggle(bool next) {
    if (_expanded == next) return;
    HapticFeedback.selectionClick();
    setState(() => _expanded = next);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isExpanded = _expanded || widget.forceExpand;

    return AppleGroupedCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
            return Stack(
              alignment: Alignment.topCenter,
              children: <Widget>[
                ...previousChildren,
                ?currentChild,
              ],
            );
          },
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
                child: child,
              ),
            );
          },
          child: !isExpanded
              ? Column(
                  key: const ValueKey<String>('themes-slider-collapsed'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppleSegmentedControl<ThemeMode>(
                      values: const <ThemeMode>[
                        ThemeMode.system,
                        ThemeMode.light,
                        ThemeMode.dark,
                      ],
                      selected: widget.settings.themeMode,
                      labelBuilder: (ThemeMode m) => switch (m) {
                        ThemeMode.system => l10n.settingsThemeAuto,
                        ThemeMode.light => l10n.settingsThemeLight,
                        ThemeMode.dark => l10n.settingsThemeDark,
                      },
                      onChanged: widget.settings.setThemeMode,
                    ),
                    const SizedBox(height: 6),
                    Center(
                      child: TextButton(
                        onPressed: () => _toggle(true),
                        style: TextButton.styleFrom(
                          foregroundColor: scheme.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            HighlightedText(
                              l10n.settingsThemesShowMore,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Icon(PixiiIcons.chevronDown, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  key: const ValueKey<String>('themes-palettes-expanded'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    widget.buildPalettes(context),
                    if (!widget.forceExpand) ...<Widget>[
                      const SizedBox(height: 10),
                      Center(
                        child: TextButton(
                          onPressed: () => _toggle(false),
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.onSurfaceVariant,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                l10n.settingsThemesShowLess,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Icon(PixiiIcons.chevronUp, size: 14),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
