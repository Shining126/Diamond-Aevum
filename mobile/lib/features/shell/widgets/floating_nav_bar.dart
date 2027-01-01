import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/motion.dart';

/// Descriptor for an item inside [FloatingPillNavBar].
class FloatingNavItem {
  const FloatingNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.isCenterHighlight = false,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isCenterHighlight;
}

/// High-frame-rate (60/120fps) floating capsule navigation bar used on Android:
/// avoids expensive full-screen backdrop blurs during theme transitions while
/// maintaining crisp contrast and elevation.
class FloatingPillNavBar extends StatelessWidget {
  const FloatingPillNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<FloatingNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: scheme.outlineVariant,
            width: 0.85,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.44 : 0.09),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
            if (!isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Stack(
          children: <Widget>[
            SlidingHighlight(
              index: selectedIndex,
              count: items.length,
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: isDark ? 0.16 : 0.10),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Row(
              children: List<Widget>.generate(items.length, (int index) {
                final FloatingNavItem item = items[index];
                final bool selected = index == selectedIndex;

                return Expanded(
                  child: Semantics(
                    button: true,
                    selected: selected,
                    label: item.label,
                    child: PressScale(
                      onTap: () => onSelect(index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                        child: TweenAnimationBuilder<Color?>(
                          duration: motionDuration(context, 220),
                          curve: Curves.easeOutCubic,
                          tween: ColorTween(
                            end: selected
                                ? scheme.primary
                                : scheme.onSurfaceVariant,
                          ),
                          builder: (_, Color? color, _) => Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(
                                selected ? item.selectedIcon : item.icon,
                                size: item.isCenterHighlight ? 22.5 : 20.5,
                                color: color,
                              ),
                              const SizedBox(height: 3),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  item.label,
                                  maxLines: 1,
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: selected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: color,
                                    letterSpacing: -0.1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
