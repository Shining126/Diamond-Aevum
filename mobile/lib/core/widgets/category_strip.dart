import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../icons/pixii_icons.dart';
import '../models/finance_models.dart';

/// Single row of categories that scrolls sideways, so that the fields below
/// stay visible with the keyboard open.
class CategoryStrip extends StatefulWidget {
  const CategoryStrip({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<FinanceCategory> categories;
  final String selectedId;
  final ValueChanged<String> onSelected;

  @override
  State<CategoryStrip> createState() => _CategoryStripState();
}

class _CategoryStripState extends State<CategoryStrip> {
  static const double _tileWidth = 70;

  late final ScrollController _scroll;

  @override
  void initState() {
    super.initState();
    // Opens on the selected category, with the previous one in sight.
    final int index = widget.categories
        .indexWhere((FinanceCategory c) => c.id == widget.selectedId);
    _scroll = ScrollController(
      initialScrollOffset: index <= 1 ? 0 : (index - 1) * _tileWidth,
    );
  }

  @override
  void didUpdateWidget(CategoryStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A category just created comes first: bring it into view.
    if (widget.categories.length > oldWidget.categories.length &&
        _scroll.hasClients) {
      _scroll.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 66,
      child: ListView.builder(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemExtent: _tileWidth,
        itemCount: widget.categories.length,
        itemBuilder: (BuildContext _, int index) {
          final FinanceCategory cat = widget.categories[index];
          final bool selected = cat.id == widget.selectedId;
          return Semantics(
            button: true,
            selected: selected,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                widget.onSelected(cat.id);
              },
              child: Container(
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.fromLTRB(3, 5, 3, 2),
                decoration: BoxDecoration(
                  color: selected ? scheme.surfaceContainerHighest : null,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? scheme.primary : Colors.transparent,
                    width: 1.4,
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: cat.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        PixiiIcons.resolveCategory(cat.iconKey),
                        size: 16,
                        color: cat.color,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          cat.localizedName(l10n),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textScaler: TextScaler.noScaling,
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.1,
                            letterSpacing: -0.2,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
