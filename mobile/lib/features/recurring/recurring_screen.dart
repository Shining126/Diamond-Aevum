import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/models/recurring_payment.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/amount_input_formatter.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/category_tile.dart';
import '../../core/widgets/empty_figures.dart';
import '../../core/widgets/line_figure.dart';
import '../../l10n/app_localizations.dart';
import 'recurring_editor_sheet.dart';

String repeatLabel(RepeatEvery every, AppLocalizations l10n) => switch (every) {
      RepeatEvery.week => l10n.repeatWeek,
      RepeatEvery.month => l10n.repeatMonth,
      RepeatEvery.twoMonths => l10n.repeatTwoMonths,
      RepeatEvery.threeMonths => l10n.repeatThreeMonths,
      RepeatEvery.year => l10n.repeatYear,
    };

void openRecurringScreen(
  BuildContext context, {
  required AppSettingsController settings,
  required FinanceController finance,
}) =>
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => RecurringScreen(settings: settings, finance: finance),
      ),
    );

/// Payments and incomes that come back always the same, the next one first.
class RecurringScreen extends StatelessWidget {
  const RecurringScreen({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[settings, finance]),
      builder: (BuildContext context, Widget? _) {
        final List<RecurringPayment> payments = finance.recurring;
        void edit([RecurringPayment? payment]) => showRecurringEditorSheet(
              context: context,
              settings: settings,
              finance: finance,
              existing: payment,
            );

        return Scaffold(
          body: PremiumBackdrop(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
                children: <Widget>[
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: l10n.commonBack,
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.surfaceContainerHigh,
                      ),
                      icon: Icon(PixiiIcons.arrowLeft, size: 18),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.recurringTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.7,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.recurringIntro,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (payments.isNotEmpty) ...<Widget>[
                    AppleGroupedCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: <Widget>[
                          for (final RecurringPayment p in payments)
                            _RecurringRow(
                              payment: p,
                              category: finance.categoryById(p.categoryId),
                              settings: settings,
                              showDivider: p != payments.last,
                              onTap: () => edit(p),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ] else ...<Widget>[
                    AppleGroupedCard(
                      tintSoft: true,
                      child: LineFigureView(
                        figure: const EmptyYearFigure(),
                        ground: scheme.surfaceContainerHigh,
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  FilledButton(
                    onPressed: edit,
                    child: Text(l10n.commonAdd),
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

class _RecurringRow extends StatelessWidget {
  const _RecurringRow({
    required this.payment,
    required this.category,
    required this.settings,
    required this.showDivider,
    required this.onTap,
  });

  final RecurringPayment payment;
  final FinanceCategory? category;
  final AppSettingsController settings;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final bool income = payment.kind == TransactionKind.income;
    final String currency = settings.currencySymbol;
    final String categoryName = category?.localizedName(l10n) ?? '';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: <Widget>[
                CategoryTile(iconKey: category?.iconKey),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        payment.note.isEmpty ? categoryName : payment.note,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${repeatLabel(payment.every, l10n)} · '
                        '${DateFormat.yMMMd(localeName).format(payment.next)}',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  formatPrivateAmount(
                    '${income ? '+' : '−'}${formatAmount(payment.amount)} $currency',
                    hidden: settings.amountsHidden,
                    currency: currency,
                  ),
                  style: tabularAmountStyle(
                    TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: income
                          ? AppTheme.incomeColor(scheme.brightness)
                          : scheme.onSurface,
                    ),
                  ),
                ),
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
