import 'package:material_ui/material_ui.dart';

import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// All the limits together: spent, allowed and what is left.
class BudgetOverviewCard extends StatelessWidget {
  const BudgetOverviewCard({
    super.key,
    required this.settings,
    required this.limit,
    required this.spent,
  });

  final AppSettingsController settings;
  final double limit;
  final double spent;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String currency = settings.currencySymbol;
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final double overallRatio = limit > 0 ? spent / limit : 0;
    final double remaining = limit - spent;
    final Color barColor = overallRatio > 1.0
        ? expenseCol
        : overallRatio >= 0.8
        ? AppTheme.paydayAmber
        : incomeCol;

    return AppleGroupedCard(
      padding: const EdgeInsets.all(20),
      child: limit <= 0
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          '${formatAmount(spent)} $currency',
                          hidden: settings.amountsHidden,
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
                        text: settings.amountsHidden
                            ? '  /  •••• $currency'
                            : '  /  ${limit.toStringAsFixed(0)} $currency',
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
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  remaining >= 0
                      ? l10n.budgetRemainingLabel(
                          formatPrivateAmount(
                            '${formatAmount(remaining)} $currency',
                            hidden: settings.amountsHidden,
                            currency: currency,
                          ),
                        )
                      : l10n.budgetExceededLabel(
                          formatPrivateAmount(
                            '${formatAmount(remaining.abs())} $currency',
                            hidden: settings.amountsHidden,
                            currency: currency,
                          ),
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
    );
  }
}
