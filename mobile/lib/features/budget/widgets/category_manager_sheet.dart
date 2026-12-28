import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// Full CRUD modal bottom sheet for creating, editing, and deleting
/// customizable Income and Expense categories.
Future<void> showCategoryManagerSheet({
  required BuildContext context,
  required FinanceController finance,
  TransactionKind initialKind = TransactionKind.expense,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetContext) {
      return SizedBox(
        height: MediaQuery.of(sheetContext).size.height * 0.78,
        child: _CategoryManagerSheet(
          finance: finance,
          initialKind: initialKind,
        ),
      );
    },
  );
}

class _CategoryManagerSheet extends StatefulWidget {
  const _CategoryManagerSheet({
    required this.finance,
    required this.initialKind,
  });

  final FinanceController finance;
  final TransactionKind initialKind;

  @override
  State<_CategoryManagerSheet> createState() => _CategoryManagerSheetState();
}

class _CategoryManagerSheetState extends State<_CategoryManagerSheet> {
  late TransactionKind _kind;

  static const List<int> _palette = <int>[
    0xFF30D158,
    0xFF0A84FF,
    0xFF5856D6,
    0xFFAF52DE,
    0xFFFF2D55,
    0xFFFF3B30,
    0xFFFF9500,
    0xFFF59E0B,
    0xFF14B8A6,
    0xFF38BDF8,
    0xFFEC4899,
    0xFF8E8E93,
  ];

  @override
  void initState() {
    super.initState();
    _kind = widget.initialKind;
  }

  Future<void> _openEditor({FinanceCategory? existing}) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String initialLabel =
        existing != null ? existing.localizedName(l10n) : '';
    final TextEditingController nameCtrl =
        TextEditingController(text: initialLabel);
    String selectedIcon = existing?.iconKey ??
        (_kind == TransactionKind.income ? 'coins' : 'shopping');
    int selectedColor = existing?.colorValue ?? _palette.first;

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogCtx) {
        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            return AlertDialog(
              title: Text(
                existing == null
                    ? l10n.budgetAddCategory
                    : l10n.budgetEditCategory,
              ),
              content: SizedBox(
                width: 340,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TextField(
                        controller: nameCtrl,
                        autofocus: true,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: InputDecoration(
                          labelText: l10n.budgetCategoryName,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.budgetCategoryColor,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          for (final int hex in _palette)
                            GestureDetector(
                              onTap: () => setLocal(() => selectedColor = hex),
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Color(hex),
                                  shape: BoxShape.circle,
                                  border: selectedColor == hex
                                      ? Border.all(
                                          color: Theme.of(ctx)
                                              .colorScheme
                                              .onSurface,
                                          width: 2.5,
                                        )
                                      : null,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.budgetCategoryIcon,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          for (final MapEntry<String, IconData> entry
                              in PixiiIcons.categoryIcons.entries)
                            GestureDetector(
                              onTap: () =>
                                  setLocal(() => selectedIcon = entry.key),
                              child: Container(
                                width: 38,
                                height: 38,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedIcon == entry.key
                                      ? Color(selectedColor)
                                          .withValues(alpha: 0.22)
                                      : Theme.of(ctx)
                                          .colorScheme
                                          .surfaceContainerHigh,
                                  borderRadius: BorderRadius.circular(11),
                                  border: selectedIcon == entry.key
                                      ? Border.all(
                                          color: Color(selectedColor),
                                          width: 1.5,
                                        )
                                      : null,
                                ),
                                child: Icon(
                                  entry.value,
                                  size: 19,
                                  color: selectedIcon == entry.key
                                      ? Color(selectedColor)
                                      : Theme.of(ctx)
                                          .colorScheme
                                          .onSurfaceVariant,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(),
                  child: Text(l10n.commonCancel),
                ),
                FilledButton(
                  onPressed: () async {
                    final String clean = nameCtrl.text.trim();
                    if (clean.isEmpty) return;
                    if (existing == null) {
                      await widget.finance.addCategory(
                        name: clean,
                        kind: _kind,
                        iconKey: selectedIcon,
                        colorValue: selectedColor,
                      );
                    } else {
                      await widget.finance.updateCategory(
                        existing.copyWith(
                          name: clean,
                          iconKey: selectedIcon,
                          colorValue: selectedColor,
                          isCustomName:
                              existing.isCustomName || clean != initialLabel,
                        ),
                      );
                    }
                    if (dialogCtx.mounted) Navigator.of(dialogCtx).pop();
                  },
                  child: Text(l10n.commonSave),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: widget.finance,
      builder: (BuildContext context, Widget? _) {
        final List<FinanceCategory> items =
            widget.finance.categoriesByKind(_kind);

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      l10n.budgetManageCategories,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _openEditor(),
                    icon: Icon(PixiiIcons.add, size: 16),
                    label: Text(l10n.commonAdd),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              AppleSegmentedControl<TransactionKind>(
                values: const <TransactionKind>[
                  TransactionKind.expense,
                  TransactionKind.income,
                ],
                selected: _kind,
                labelBuilder: (TransactionKind k) =>
                    k == TransactionKind.expense
                        ? l10n.commonExpense
                        : l10n.commonIncome,
                onChanged: (TransactionKind next) =>
                    setState(() => _kind = next),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (BuildContext _, int _) =>
                      const SizedBox(height: 8),
                  itemBuilder: (BuildContext context, int index) {
                    final FinanceCategory cat = items[index];
                    return AppleGroupedCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 36,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: cat.color.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              PixiiIcons.resolveCategory(cat.iconKey),
                              size: 19,
                              color: cat.color,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              cat.localizedName(l10n),
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _openEditor(existing: cat),
                            tooltip: l10n.commonEdit,
                            icon: Icon(
                              PixiiIcons.edit,
                              size: 18,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          IconButton(
                            onPressed: items.length > 1
                                ? () => widget.finance.deleteCategory(cat.id)
                                : null,
                            tooltip: l10n.commonDelete,
                            icon: Icon(
                              PixiiIcons.delete,
                              size: 18,
                              color: items.length > 1
                                  ? AppTheme.expenseColor(scheme.brightness)
                                  : scheme.onSurfaceVariant
                                      .withValues(alpha: 0.3),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
