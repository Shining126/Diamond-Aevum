import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/adaptive_date_picker.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../l10n/app_localizations.dart';
import '../budget/widgets/category_manager_sheet.dart';
import '../notifications/notification_permission_screen.dart';

/// Sezione **Impostazioni** in stile Apple InsetGrouped:
/// Profilo completo, Ciclo Stipendio & Finanze, Categorie, Aspetto (senza
/// riferimenti testuali a Material You), Lingua (.arb) e riavvio Wizard.
class SettingsTab extends StatelessWidget {
  const SettingsTab({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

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
                    TextField(
                      controller: emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: l10n.wizardEmailHint,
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
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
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
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                            ],
                          ),
                        ),
                        Text(
                          '${incomeDraft.round()} ${settings.currencySymbol}',
                          style: tabularAmountStyle(
                            textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    SliderTheme(
                      data: SliderTheme.of(ctx).copyWith(
                        trackHeight: 6,
                        activeTrackColor: scheme.onSurface,
                        inactiveTrackColor: scheme.surfaceContainerHigh,
                        thumbColor: scheme.onSurface,
                        overlayColor: scheme.onSurface.withValues(alpha: 0.12),
                        tickMarkShape: SliderTickMarkShape.noTickMark,
                        trackShape: const RoundedRectSliderTrackShape(),
                      ),
                      child: Slider.adaptive(
                        value: incomeDraft,
                        min: 0,
                        max: 10000,
                        divisions: 200,
                        onChanged: (double v) =>
                            setLocal(() => incomeDraft = v),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            '0 ${settings.currencySymbol}',
                            style: tabularAmountStyle(
                              textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Text(
                            '10.000 ${settings.currencySymbol}',
                            style: tabularAmountStyle(
                              textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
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
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.settingsCalendarSyncPreviewNotice,
                                ),
                              ),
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

  Future<void> _openAndroidUpdatesSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    bool checking = false;
    bool checked = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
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
                                  checked
                                      ? l10n.settingsUpdatesUpToDate
                                      : l10n.settingsUpdatesChannel,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: checked
                                        ? AppTheme.incomeColor(
                                            scheme.brightness,
                                          )
                                        : scheme.onSurfaceVariant,
                                    fontWeight: checked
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
                          : () async {
                              setLocal(() => checking = true);
                              await Future<void>.delayed(
                                const Duration(milliseconds: 550),
                              );
                              if (!ctx.mounted) return;
                              setLocal(() {
                                checking = false;
                                checked = true;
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
                          : Text(l10n.settingsUpdatesCheckNow),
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
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: scheme.surfaceContainerHigh,
                    foregroundColor: scheme.onSurface,
                    child: Text(
                      settings.initials,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

        // Aspetto (solo luminosità Auto / Chiaro / Scuro — istantaneo senza lag)
        AppleSectionHeader(title: l10n.settingsSectionAppearance),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.settingsThemeMode,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              AppleSegmentedControl<ThemeMode>(
                values: const <ThemeMode>[
                  ThemeMode.system,
                  ThemeMode.light,
                  ThemeMode.dark,
                ],
                selected: settings.themeMode,
                labelBuilder: (ThemeMode m) => switch (m) {
                  ThemeMode.system => l10n.settingsThemeAuto,
                  ThemeMode.light => l10n.settingsThemeLight,
                  ThemeMode.dark => l10n.settingsThemeDark,
                },
                onChanged: settings.setThemeMode,
              ),
            ],
          ),
        ),

        // Autorizzazioni (Notifiche + Fotocamera e Galleria solo estetiche)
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
                trailingText: l10n.settingsCalendarSyncBadge,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsPermissionPreviewNotice),
                    ),
                  );
                },
                showDivider: true,
              ),
              AppleListRow(
                icon: PixiiIcons.gallery,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.settingsGalleryRow,
                trailingText: l10n.settingsCalendarSyncBadge,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsPermissionPreviewNotice),
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        // Avanzate (Aggiornamenti solo su Android + Modalità Debug)
        AppleSectionHeader(title: l10n.settingsSectionAdvanced),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              if (isAndroid)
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
                  onChanged: settings.setDebugMode,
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.settingsDebugSeedDone)),
                      );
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.settingsDebugClearDone)),
                      );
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.settingsDebugResetCategoriesDone),
                        ),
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
                trailingText: 'Shining126',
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
