import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';
import 'apple_surface.dart';

/// `< 15 Dec – 14 Jan >`: the period on screen, with the arrows to change it.
class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.label,
    this.detail,
    required this.onMove,
  });

  final String label;

  /// Second line, smaller.
  final String? detail;

  /// -1 for the period before, 1 for the one after.
  final ValueChanged<int> onMove;

  @override
  Widget build(BuildContext context) {
    final Widget title = Text(
      label,
      textAlign: detail == null ? TextAlign.center : null,
      style: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
        letterSpacing: detail == null ? null : -0.2,
      ),
    );
    return AppleGroupedCard(
      tintSoft: true,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: () => onMove(-1),
            icon: Icon(PixiiIcons.chevronLeft, size: 17),
          ),
          Expanded(
            child: detail == null
                ? title
                : Column(
                    children: <Widget>[
                      title,
                      Text(
                        detail!,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
          ),
          IconButton(
            onPressed: () => onMove(1),
            icon: Icon(PixiiIcons.chevronRight, size: 17),
          ),
        ],
      ),
    );
  }
}
