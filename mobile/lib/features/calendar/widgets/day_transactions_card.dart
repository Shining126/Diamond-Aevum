import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../finance/widgets/transaction_editor_sheet.dart';

/// What was spent and received on a day.
class DayTransactionsCard extends StatelessWidget {
  const DayTransactionsCard({
    super.key,
    required this.settings,
    required this.finance,
    required this.transactions,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final List<FinanceTransaction> transactions;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String currency = settings.currencySymbol;
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    return AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: List<Widget>.generate(transactions.length, (int i) {
          final FinanceTransaction tx = transactions[i];
          final FinanceCategory? cat = finance.categoryById(tx.categoryId);
          final String catLabel =
              cat?.localizedName(l10n) ?? l10n.commonCategory;
          final bool isIncome = tx.kind == TransactionKind.income;
          return AppleListRow(
            icon: PixiiIcons.resolveCategory(cat?.iconKey ?? 'other'),
            iconColor: cat?.color ?? scheme.primary,
            title: tx.note.isNotEmpty ? tx.note : catLabel,
            subtitle: catLabel,
            trailing: Text(
              formatPrivateAmount(
                '${isIncome ? '+' : '−'}${formatAmount(tx.amount)} $currency',
                hidden: settings.amountsHidden,
                currency: currency,
              ),
              style: tabularAmountStyle(
                TextStyle(
                  fontWeight: FontWeight.w700,
                  color: isIncome ? incomeCol : expenseCol,
                ),
              ),
            ),
            showDivider: i < transactions.length - 1,
            onTap: () => showTransactionEditorSheet(
              context: context,
              finance: finance,
              currencySymbol: currency,
              existing: tx,
            ),
          );
        }),
      ),
    );
  }
}
