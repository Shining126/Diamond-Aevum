import 'package:material_ui/material_ui.dart';

import '../../../core/models/finance_models.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/category_tile.dart';
import '../../../l10n/app_localizations.dart';

/// How much each category weighs on the total, largest first.
class CategoryBreakdownCard extends StatelessWidget {
  const CategoryBreakdownCard({
    super.key,
    required this.entries,
    required this.total,
    required this.finance,
    required this.currency,
    required this.hideAmounts,
    required this.emptyText,
  });

  final List<MapEntry<String, double>> entries;
  final double total;
  final FinanceController finance;
  final String currency;
  final bool hideAmounts;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    if (entries.isEmpty) {
      return AppleGroupedCard(
        tintSoft: true,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        child: Text(
          emptyText,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
        ),
      );
    }

    return AppleGroupedCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List<Widget>.generate(entries.length, (int i) {
          final MapEntry<String, double> entry = entries[i];
          final FinanceCategory? cat = finance.categoryById(entry.key);
          final double ratio = total > 0 ? entry.value / total : 0;
          final Color col = cat?.color ?? scheme.primary;

          return Padding(
            padding: EdgeInsets.only(bottom: i == entries.length - 1 ? 0 : 14),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    CategoryTile(iconKey: cat?.iconKey, small: true),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        cat?.localizedName(l10n) ?? l10n.commonCategory,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      '${(ratio * 100).round()}%',
                      style: tabularAmountStyle(
                        TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      formatPrivateAmount(
                        '${formatAmount(entry.value)} $currency',
                        hidden: hideAmounts,
                        currency: currency,
                      ),
                      style: tabularAmountStyle(
                        const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: ratio.clamp(0.0, 1.0),
                    minHeight: 5,
                    backgroundColor: scheme.surfaceContainerHigh,
                    valueColor: AlwaysStoppedAnimation<Color>(col),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
