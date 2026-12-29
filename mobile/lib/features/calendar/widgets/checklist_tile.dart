import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/theme/app_theme.dart';

/// A checklist in the day view: its name, which is only a heading, then one
/// line to tick per item. An entry without items is a single thing to tick.
class ChecklistTile extends StatelessWidget {
  const ChecklistTile({
    super.key,
    required this.event,
    required this.onToggle,
    required this.onToggleItem,
    required this.onEdit,
    required this.onDelete,
  });

  final CalendarEvent event;
  final VoidCallback onToggle;
  final ValueChanged<int> onToggleItem;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool hasItems = event.items.isNotEmpty;
    // Entries written before checklists lost their time may still have one.
    final String details = <String>[
      if (hasItems) event.progressLabel,
      if (event.timeLabel.isNotEmpty) event.timeLabel,
    ].join(' · ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: hasItems ? null : onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: <Widget>[
                if (!hasItems) ...<Widget>[
                  ChecklistCircle(done: event.completed),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        event.title,
                        style: _textStyle(
                          scheme,
                          done: !hasItems && event.completed,
                          size: 15,
                          weight: FontWeight.w600,
                        ),
                      ),
                      if (details.isNotEmpty)
                        Text(
                          details,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    PixiiIcons.edit,
                    size: 17,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    PixiiIcons.delete,
                    size: 17,
                    color: AppTheme.expenseColor(scheme.brightness),
                  ),
                ),
              ],
            ),
          ),
        ),
        for (int i = 0; i < event.items.length; i++)
          Semantics(
            checked: event.items[i].done,
            child: InkWell(
              onTap: () {
                HapticFeedback.selectionClick();
                onToggleItem(i);
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 9, 16, 9),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ChecklistCircle(done: event.items[i].done, size: 19),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        event.items[i].text,
                        style: _textStyle(
                          scheme,
                          done: event.items[i].done,
                          size: 14.5,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (hasItems) const SizedBox(height: 6),
      ],
    );
  }

  static TextStyle _textStyle(
    ColorScheme scheme, {
    required bool done,
    required double size,
    required FontWeight weight,
  }) =>
      TextStyle(
        fontSize: size,
        fontWeight: weight,
        decoration: done ? TextDecoration.lineThrough : null,
        color: done ? scheme.onSurfaceVariant : scheme.onSurface,
      );
}

class ChecklistCircle extends StatelessWidget {
  const ChecklistCircle({super.key, required this.done, this.size = 21});

  final bool done;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Icon(
      done ? PixiiIcons.checkCircle : PixiiIcons.circle,
      size: size,
      color: done ? scheme.primary : scheme.onSurfaceVariant,
    );
  }
}
