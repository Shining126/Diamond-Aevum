import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/finance_models.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/category_tile.dart';
import '../../../l10n/app_localizations.dart';

/// Sets, changes or removes the spending limit of [category].
Future<void> showCategoryLimitSheet({
  required BuildContext context,
  required AppSettingsController settings,
  required FinanceController finance,
  required FinanceCategory category,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final double? existing = finance.budgetForCategory(category.id);
  final TextEditingController ctrl = TextEditingController(
    text: existing != null ? formatEuroAmountInput(existing) : '',
  );
  final String currency = settings.currencySymbol;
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
                  CategoryTile(iconKey: category.iconKey),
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
                inputFormatters: const <TextInputFormatter>[
                  EuroAmountInputFormatter(),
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
                  final double? parsed = parseEuroAmount(ctrl.text);
                  await finance.setCategoryBudget(category.id, parsed);
                  if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                },
                child: Text(l10n.commonSave),
              ),
              if (existing != null && existing > 0) ...<Widget>[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () async {
                    await finance.setCategoryBudget(category.id, null);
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
