import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/category_tile.dart';
import '../../../l10n/app_localizations.dart';

/// A category with what was spent and, if it has one, its limit.
class CategoryLimitRow extends StatelessWidget {
  const CategoryLimitRow({
    super.key,
    required this.category,
    required this.settings,
    required this.spent,
    required this.limit,
    required this.showDivider,
    required this.onTap,
  });

  final FinanceCategory category;
  final AppSettingsController settings;
  final double spent;
  final double? limit;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String currency = settings.currencySymbol;
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final double? limit = this.limit;
    final bool hasLimit = limit != null && limit > 0;
    final double ratio = hasLimit ? spent / limit : 0;
    final Color progressColor = !hasLimit
        ? scheme.onSurfaceVariant
        : ratio > 1.0
        ? expenseCol
        : ratio >= 0.8
        ? AppTheme.paydayAmber
        : category.color;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    CategoryTile(iconKey: category.iconKey),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            category.localizedName(l10n),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            hasLimit
                                ? (settings.amountsHidden
                                      ? '•••• $currency / •••• $currency'
                                      : '${formatAmount(spent)} $currency / ${limit.toStringAsFixed(0)} $currency')
                                : spent > 0
                                ? '${formatPrivateAmount('${formatAmount(spent)} $currency', hidden: settings.amountsHidden, currency: currency)} · ${l10n.budgetNoLimitSet}'
                                : l10n.budgetTapToSetLimit,
                            style: tabularAmountStyle(
                              TextStyle(
                                fontSize: 12.5,
                                color: hasLimit && ratio > 1.0
                                    ? expenseCol
                                    : scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (hasLimit)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: progressColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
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
                        color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
                      ),
                  ],
                ),
                if (hasLimit) ...<Widget>[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: ratio.clamp(0.0, 1.0),
                      minHeight: 5,
                      backgroundColor: scheme.surfaceContainerHigh,
                      valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showDivider)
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
  }
}
