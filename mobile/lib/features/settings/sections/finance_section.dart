import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/currencies.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/currency_picker.dart';
import '../../../core/widgets/income_amount_slider.dart';
import '../../../l10n/app_localizations.dart';
import '../../budget/budget_limits_screen.dart';
import '../../budget/widgets/category_manager_sheet.dart';
import '../../recurring/recurring_screen.dart';
import 'settings_page.dart';

/// Payday, income, currency, spending limits and categories.
List<Widget> financeSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;
  final FinanceController finance = page.finance;

  return page.section(
    title: l10n.settingsSectionFinance,
    rows: <SettingsRow>[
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
          onTap: () => _showPaydaySheet(context, settings),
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
          onTap: () => _showEstimatedIncomeSheet(context, settings),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsCurrencyRow,
          settings.currencySymbol,
          settings.currency.code,
          settings.currency.name(Localizations.localeOf(context).languageCode),
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.wallet,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsCurrencyRow,
          trailingText: '${settings.currency.flag} ${settings.currency.code}',
          onTap: () => _pickCurrency(context, settings),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.budgetPageTitle, l10n.budgetNoLimitSet],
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
                builder: (_) =>
                    BudgetLimitsScreen(settings: settings, finance: finance),
              ),
            );
          },
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.recurringTitle],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.repeat,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.recurringTitle,
          trailingText: '${finance.recurring.length}',
          onTap: () => openRecurringScreen(
            context,
            settings: settings,
            finance: finance,
          ),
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
          onTap: () =>
              showCategoryManagerSheet(context: context, finance: finance),
          showDivider: div,
        ),
      ),
    ],
  );
}

Future<void> _showPaydaySheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  int payday = settings.paydayDay;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
      final String localeName = Localizations.localeOf(sheetCtx)
          .toLanguageTag();

      return StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setLocal) {
          final PaydayCycle preview = PaydayCycle.forDate(
            DateTime.now(),
            payday,
          );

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

Future<void> _showEstimatedIncomeSheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  double incomeDraft = settings.estimatedMonthlyIncome;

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
                    currency: settings.currency,
                    onChanged: (double v) => setLocal(() => incomeDraft = v),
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

Future<void> _pickCurrency(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppCurrency? picked = await showCurrencyPicker(
    context: context,
    selected: settings.currency,
  );
  if (picked != null) {
    await settings.updateIncomeSetup(currencyCode: picked.code);
  }
}
