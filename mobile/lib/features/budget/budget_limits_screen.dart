import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/period_selector.dart';
import '../../l10n/app_localizations.dart';
import 'widgets/budget_overview_card.dart';
import 'widgets/category_limit_row.dart';
import 'widgets/category_limit_sheet.dart';

enum _BudgetPeriodMode { paydayCycle, calendarMonth }

/// Dedicated **Budget Limits** screen:
/// allows configuring per-category spending limits and tracking actual spending
/// across either the active **Payday Cycle** or a **Calendar Month**.
class BudgetLimitsScreen extends StatefulWidget {
  const BudgetLimitsScreen({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<BudgetLimitsScreen> createState() => _BudgetLimitsScreenState();
}

class _BudgetLimitsScreenState extends State<BudgetLimitsScreen> {
  _BudgetPeriodMode _periodMode = _BudgetPeriodMode.paydayCycle;
  int _periodOffset = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    return AnimatedBuilder(
      animation: widget.finance,
      builder: (BuildContext context, Widget? _) {
        final DateTime now = DateTime.now();
        final String periodLabel;
        final Map<String, double> spentByCategory;

        if (_periodMode == _BudgetPeriodMode.paydayCycle) {
          final PaydayCycle cycle = PaydayCycle.forDate(
            now,
            widget.settings.paydayDay,
            monthOffset: _periodOffset,
          );
          periodLabel = cycle.formatRange(localeName);
          spentByCategory = widget.finance
              .totalsByCategoryInCycle(cycle, TransactionKind.expense);
        } else {
          final DateTime monthRef =
              DateTime(now.year, now.month + _periodOffset, 1);
          periodLabel = DateFormat.yMMMM(localeName).format(monthRef);
          spentByCategory = widget.finance.totalsByCategoryInMonth(
            monthRef.year,
            monthRef.month,
            TransactionKind.expense,
          );
        }

        final List<FinanceCategory> expenseCategories =
            widget.finance.categoriesByKind(TransactionKind.expense);

        // Sort categories with active budget limits first (by % utilized descending), then unbudgeted categories.
        final List<FinanceCategory> sortedCategories =
            List<FinanceCategory>.from(expenseCategories)
              ..sort((FinanceCategory a, FinanceCategory b) {
                final double? limA = widget.finance.budgetForCategory(a.id);
                final double? limB = widget.finance.budgetForCategory(b.id);
                final bool hasA = limA != null && limA > 0;
                final bool hasB = limB != null && limB > 0;
                if (hasA != hasB) return hasA ? -1 : 1;
                if (hasA && hasB) {
                  final double ratioA = (spentByCategory[a.id] ?? 0) / limA;
                  final double ratioB = (spentByCategory[b.id] ?? 0) / limB;
                  return ratioB.compareTo(ratioA);
                }
                final double sA = spentByCategory[a.id] ?? 0;
                final double sB = spentByCategory[b.id] ?? 0;
                return sB.compareTo(sA);
              });

        double totalLimit = 0;
        double totalSpentOnBudgeted = 0;
        for (final FinanceCategory cat in expenseCategories) {
          final double? lim = widget.finance.budgetForCategory(cat.id);
          if (lim != null && lim > 0) {
            totalLimit += lim;
            totalSpentOnBudgeted += spentByCategory[cat.id] ?? 0;
          }
        }

        return Scaffold(
          body: PremiumBackdrop(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: l10n.commonBack,
                        style: IconButton.styleFrom(
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                        icon: Icon(PixiiIcons.arrowLeft, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            EditorialEyebrow(
                              _periodMode == _BudgetPeriodMode.paydayCycle
                                  ? l10n.budgetPeriodCycle
                                  : l10n.budgetPeriodMonth,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.budgetPageTitle,
                              style: textTheme.headlineSmall?.copyWith(
                                fontSize: 26,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.7,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Payday Cycle vs Calendar Month switcher
                  AppleSegmentedControl<_BudgetPeriodMode>(
                    values: const <_BudgetPeriodMode>[
                      _BudgetPeriodMode.paydayCycle,
                      _BudgetPeriodMode.calendarMonth,
                    ],
                    selected: _periodMode,
                    labelBuilder: (_BudgetPeriodMode m) => switch (m) {
                      _BudgetPeriodMode.paydayCycle => l10n.budgetPeriodCycle,
                      _BudgetPeriodMode.calendarMonth => l10n.budgetPeriodMonth,
                    },
                    onChanged: (_BudgetPeriodMode m) {
                      setState(() {
                        _periodMode = m;
                        _periodOffset = 0;
                      });
                    },
                  ),
                  const SizedBox(height: 12),

                  // Period navigator (< period >)
                  PeriodSelector(
                    label: periodLabel,
                    onMove: (int by) => setState(() => _periodOffset += by),
                  ),
                  const SizedBox(height: 14),

                  // Overall budget summary card
                  BudgetOverviewCard(
                    settings: widget.settings,
                    limit: totalLimit,
                    spent: totalSpentOnBudgeted,
                  ),

                  AppleSectionHeader(title: l10n.budgetCategoriesHeader),

                  AppleGroupedCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: List<Widget>.generate(
                        sortedCategories.length,
                        (int i) {
                          final FinanceCategory cat = sortedCategories[i];
                          return CategoryLimitRow(
                            category: cat,
                            settings: widget.settings,
                            spent: spentByCategory[cat.id] ?? 0,
                            limit: widget.finance.budgetForCategory(cat.id),
                            showDivider: i < sortedCategories.length - 1,
                            onTap: () => showCategoryLimitSheet(
                              context: context,
                              settings: widget.settings,
                              finance: widget.finance,
                              category: cat,
                            ),
                          );
                        },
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
}
