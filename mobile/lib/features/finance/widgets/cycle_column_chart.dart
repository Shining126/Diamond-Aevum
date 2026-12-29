import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';

/// Interactive **column chart** for the Finance tab:
/// renders paired rounded columns (Income in green, Expenses in coral) across
/// sub-periods of the active payday cycle with tap-to-inspect tooltips.
class CycleColumnChart extends StatefulWidget {
  const CycleColumnChart({
    super.key,
    required this.buckets,
    required this.currencySymbol,
    required this.incomeLabel,
    required this.expenseLabel,
  });

  final List<CycleColumnBucket> buckets;
  final String currencySymbol;
  final String incomeLabel;
  final String expenseLabel;

  @override
  State<CycleColumnChart> createState() => _CycleColumnChartState();
}

class _CycleColumnChartState extends State<CycleColumnChart> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    double maxValue = 0;
    for (final CycleColumnBucket b in widget.buckets) {
      maxValue = math.max(maxValue, math.max(b.income, b.expense));
    }
    if (maxValue <= 0) maxValue = 100;

    final CycleColumnBucket? activeBucket = (_selectedIndex != null &&
            _selectedIndex! >= 0 &&
            _selectedIndex! < widget.buckets.length)
        ? widget.buckets[_selectedIndex!]
        : null;

    final DateFormat shortFmt = DateFormat('d MMM', localeName);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Legend + interactive tooltip for the selected bucket
        Row(
          children: <Widget>[
            Expanded(
              child: Wrap(
                spacing: 14,
                runSpacing: 4,
                children: <Widget>[
                  _LegendDot(color: incomeCol, label: widget.incomeLabel),
                  _LegendDot(color: expenseCol, label: widget.expenseLabel),
                ],
              ),
            ),
            if (activeBucket != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${shortFmt.format(activeBucket.start)}–${DateFormat('d', localeName).format(activeBucket.end)}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
              ),
          ],
        ),

        if (activeBucket != null) ...<Widget>[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Text(
                  '+${formatAmount(activeBucket.income)} ${widget.currencySymbol}',
                  style: tabularAmountStyle(
                    TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: incomeCol,
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: 14,
                  color: scheme.outlineVariant,
                ),
                Text(
                  '−${formatAmount(activeBucket.expense)} ${widget.currencySymbol}',
                  style: tabularAmountStyle(
                    TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: expenseCol,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 14),

        // Column plot area with horizontal guide lines
        SizedBox(
          height: 176,
          child: Stack(
            children: <Widget>[
              // Three subtle horizontal guide lines
              Positioned.fill(
                bottom: 24,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List<Widget>.generate(
                    3,
                    (int _) => Divider(
                      height: 0.7,
                      thickness: 0.7,
                      color: scheme.outlineVariant.withValues(alpha: 0.75),
                    ),
                  ),
                ),
              ),

              // Paired columns for each sub-period of the cycle
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List<Widget>.generate(widget.buckets.length, (int i) {
                  final CycleColumnBucket bucket = widget.buckets[i];
                  final double incFrac =
                      (bucket.income / maxValue).clamp(0.0, 1.0);
                  final double expFrac =
                      (bucket.expense / maxValue).clamp(0.0, 1.0);
                  final bool isSelected = _selectedIndex == i;

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          _selectedIndex = isSelected ? null : i;
                        });
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? scheme.primary.withValues(alpha: 0.10)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: <Widget>[
                                  _SingleBarColumn(
                                    fraction: incFrac,
                                    color: incomeCol,
                                    trackColor: scheme.surfaceContainerHigh,
                                  ),
                                  const SizedBox(width: 5),
                                  _SingleBarColumn(
                                    fraction: expFrac,
                                    color: expenseCol,
                                    trackColor: scheme.surfaceContainerHigh,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${bucket.start.day}–${bucket.end.day}',
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: isSelected
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SingleBarColumn extends StatelessWidget {
  const _SingleBarColumn({
    required this.fraction,
    required this.color,
    required this.trackColor,
  });

  final double fraction;
  final Color color;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double maxH = math.max(0, constraints.maxHeight);
          final double barH = fraction > 0
              ? math.max(8, maxH * fraction)
              : 4;

          return Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              height: barH,
              decoration: BoxDecoration(
                gradient: fraction > 0
                    ? LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          color,
                          color.withValues(alpha: 0.72),
                        ],
                      )
                    : null,
                color: fraction > 0 ? null : trackColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                  bottom: Radius.circular(4),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
