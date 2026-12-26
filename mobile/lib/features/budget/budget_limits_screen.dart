import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

enum _BudgetPeriodMode { paydayCycle, calendarMonth }

/// Pagina dedicata **Budget**:
/// consente di prefissare limiti di spesa per singola categoria e monitorare
/// quanto è stato speso sia per **Ciclo di pagamento** che per **Mese solare**.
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

  Future<void> _openEditCategoryBudgetSheet(
    BuildContext context,
    FinanceCategory category,
  ) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double? existing = widget.finance.budgetForCategory(category.id);
    final TextEditingController ctrl = TextEditingController(
      text: existing != null
          ? existing.toStringAsFixed(
              existing.truncateToDouble() == existing ? 0 : 2,
            )
          : '',
    );
    final String currency = widget.settings.currencySymbol;
    const List<int> quickPresets = <int>[50, 100, 200, 300, 500];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 4,
            bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                EditorialEyebrow(l10n.budgetPageTitle),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        PixiiIcons.resolveCategory(category.iconKey),
                        size: 18,
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        category.localizedName(l10n),
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.budgetLimitAmountLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: ctrl,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: false,
                  ),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*[.,]?\d{0,2}'),
                    ),
                  ],
                  style: tabularAmountStyle(
                    TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                  decoration: InputDecoration(
                    hintText: '200',
                    hintStyle: tabularAmountStyle(
                      TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant.withValues(alpha: 0.45),
                      ),
                    ),
                    suffixText: currency,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final int preset in quickPresets)
                      ActionChip(
                        label: Text('$preset $currency'),
                        onPressed: () {
                          ctrl.text = '$preset';
                          ctrl.selection = TextSelection.collapsed(
                            offset: ctrl.text.length,
                          );
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () async {
                    final double? parsed =
                        double.tryParse(ctrl.text.trim().replaceAll(',', '.'));
                    await widget.finance.setCategoryBudget(category.id, parsed);
                    if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                  },
                  child: Text(l10n.commonSave),
                ),
                if (existing != null && existing > 0) ...<Widget>[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () async {
                      await widget.finance.setCategoryBudget(category.id, null);
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    },
                    child: Text(
                      l10n.budgetRemoveLimit,
                      style: TextStyle(
                        color: AppTheme.expenseColor(scheme.brightness),
                      ),
                    ),
                  ),
                ],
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
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String currency = widget.settings.currencySymbol;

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

        // Ordina prima le categorie con un budget impostato (per % usata decrescente), poi le altre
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
        final double overallRatio =
            totalLimit > 0 ? totalSpentOnBudgeted / totalLimit : 0;
        final double remaining = totalLimit - totalSpentOnBudgeted;
        final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
        final Color expenseCol = AppTheme.expenseColor(scheme.brightness);
        final Color barColor = overallRatio > 1.0
            ? expenseCol
            : overallRatio >= 0.8
                ? AppTheme.paydayAmber
                : incomeCol;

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

                  // Selettore Ciclo di pagamento vs Mese solare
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

                  // Navigatore periodo (< periodo >)
                  AppleGroupedCard(
                    tintSoft: true,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    child: Row(
                      children: <Widget>[
                        IconButton(
                          onPressed: () => setState(() => _periodOffset -= 1),
                          icon: Icon(PixiiIcons.chevronLeft, size: 17),
                        ),
                        Expanded(
                          child: Text(
                            periodLabel,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _periodOffset += 1),
                          icon: Icon(PixiiIcons.chevronRight, size: 17),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Card riepilogo budget complessivo
                  AppleGroupedCard(
                    padding: const EdgeInsets.all(20),
                    child: totalLimit <= 0
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              EditorialEyebrow(l10n.budgetOverallTitle),
                              const SizedBox(height: 8),
                              Text(
                                l10n.budgetEmptyHint,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  EditorialEyebrow(l10n.budgetOverallTitle),
                                  Text(
                                    '${(overallRatio * 100).round()}%',
                                    style: tabularAmountStyle(
                                      TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: barColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              RichText(
                                text: TextSpan(
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text: formatPrivateAmount(
                                        '${totalSpentOnBudgeted.toStringAsFixed(2)} $currency',
                                        hidden: widget.settings.amountsHidden,
                                        currency: currency,
                                      ),
                                      style: tabularAmountStyle(
                                        TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 30,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: -1.0,
                                          color: scheme.onSurface,
                                        ),
                                      ),
                                    ),
                                    TextSpan(
                                      text: widget.settings.amountsHidden
                                          ? '  /  •••• $currency'
                                          : '  /  ${totalLimit.toStringAsFixed(0)} $currency',
                                      style: tabularAmountStyle(
                                        TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: scheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: overallRatio.clamp(0.0, 1.0),
                                  minHeight: 7,
                                  backgroundColor: scheme.surfaceContainerHigh,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(barColor),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                remaining >= 0
                                    ? l10n.budgetRemainingLabel(
                                        '${remaining.toStringAsFixed(2)} $currency',
                                      )
                                    : l10n.budgetExceededLabel(
                                        '${remaining.abs().toStringAsFixed(2)} $currency',
                                      ),
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: remaining >= 0
                                      ? scheme.onSurfaceVariant
                                      : expenseCol,
                                ),
                              ),
                            ],
                          ),
                  ),

                  AppleSectionHeader(title: l10n.budgetCategoriesHeader),

                  AppleGroupedCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: List<Widget>.generate(
                        sortedCategories.length,
                        (int i) {
                          final FinanceCategory cat = sortedCategories[i];
                          final double spent = spentByCategory[cat.id] ?? 0;
                          final double? limit =
                              widget.finance.budgetForCategory(cat.id);
                          final bool hasLimit = limit != null && limit > 0;
                          final double ratio = hasLimit ? spent / limit : 0;
                          final Color progressColor = !hasLimit
                              ? scheme.onSurfaceVariant
                              : ratio > 1.0
                                  ? expenseCol
                                  : ratio >= 0.8
                                      ? AppTheme.paydayAmber
                                      : cat.color;

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              InkWell(
                                onTap: () =>
                                    _openEditCategoryBudgetSheet(context, cat),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Column(
                                    children: <Widget>[
                                      Row(
                                        children: <Widget>[
                                          Container(
                                            width: 36,
                                            height: 36,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color:
                                                  scheme.surfaceContainerHigh,
                                              borderRadius:
                                                  BorderRadius.circular(11),
                                            ),
                                            child: Icon(
                                              PixiiIcons.resolveCategory(
                                                cat.iconKey,
                                              ),
                                              size: 18,
                                              color: scheme.onSurface,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  cat.localizedName(l10n),
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  hasLimit
                                                      ? (widget.settings.amountsHidden
                                                          ? '•••• $currency / •••• $currency'
                                                          : '${spent.toStringAsFixed(2)} $currency / ${limit.toStringAsFixed(0)} $currency')
                                                      : spent > 0
                                                          ? '${formatPrivateAmount('${spent.toStringAsFixed(2)} $currency', hidden: widget.settings.amountsHidden, currency: currency)} · ${l10n.budgetNoLimitSet}'
                                                          : l10n
                                                              .budgetTapToSetLimit,
                                                  style: tabularAmountStyle(
                                                    TextStyle(
                                                      fontSize: 12.5,
                                                      color: hasLimit &&
                                                              ratio > 1.0
                                                          ? expenseCol
                                                          : scheme
                                                              .onSurfaceVariant,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (hasLimit)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 9,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: progressColor
                                                    .withValues(alpha: 0.14),
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                '${(ratio * 100).round()}%',
                                                style: tabularAmountStyle(
                                                  TextStyle(
                                                    fontFamily: 'monospace',
                                                    fontSize: 11.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: progressColor,
                                                  ),
                                                ),
                                              ),
                                            )
                                          else
                                            Icon(
                                              PixiiIcons.chevronRight,
                                              size: 15,
                                              color: scheme.onSurfaceVariant
                                                  .withValues(alpha: 0.6),
                                            ),
                                        ],
                                      ),
                                      if (hasLimit) ...<Widget>[
                                        const SizedBox(height: 10),
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(999),
                                          child: LinearProgressIndicator(
                                            value: ratio.clamp(0.0, 1.0),
                                            minHeight: 5,
                                            backgroundColor:
                                                scheme.surfaceContainerHigh,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              progressColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              if (i < sortedCategories.length - 1)
                                Padding(
                                  padding: const EdgeInsets.only(left: 64),
                                  child: Divider(
                                    height: 0.8,
                                    thickness: 0.8,
                                    color: scheme.outlineVariant,
                                  ),
                                ),
                            ],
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
