import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';
import 'motion.dart';

/// Normalizes [input] to lowercase and folds common accented Latin characters 1-to-1
/// (preserving exact string length so highlight span indices remain aligned).
String normalizeSearchText(String input) {
  final String lower = input.toLowerCase();
  final StringBuffer out = StringBuffer();
  for (int i = 0; i < lower.length; i++) {
    final String ch = lower[i];
    out.write(switch (ch) {
      'à' || 'á' || 'â' || 'ã' || 'ä' || 'å' => 'a',
      'è' || 'é' || 'ê' || 'ë' => 'e',
      'ì' || 'í' || 'î' || 'ï' => 'i',
      'ò' || 'ó' || 'ô' || 'õ' || 'ö' => 'o',
      'ù' || 'ú' || 'û' || 'ü' => 'u',
      'ñ' => 'n',
      'ç' => 'c',
      _ => ch,
    });
  }
  return out.toString();
}

/// Lightweight `InheritedWidget` propagating the active Settings search query
/// so descendant [HighlightedText] widgets highlight matches automatically.
class SearchHighlightScope extends InheritedWidget {
  const SearchHighlightScope({
    super.key,
    required this.query,
    required super.child,
  });

  final String query;

  static String queryOf(BuildContext context) {
    final SearchHighlightScope? scope =
        context.dependOnInheritedWidgetOfExactType<SearchHighlightScope>();
    return scope?.query ?? '';
  }

  @override
  bool updateShouldNotify(SearchHighlightScope oldWidget) =>
      oldWidget.query != query;
}

/// Renders [text] with a warm marker-pen highlight across substrings matching
/// the active [SearchHighlightScope] query.
class HighlightedText extends StatelessWidget {
  const HighlightedText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final String rawQuery = SearchHighlightScope.queryOf(context).trim();
    if (rawQuery.isEmpty) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    final String normText = normalizeSearchText(text);
    final String normQuery = normalizeSearchText(rawQuery);
    if (normQuery.isEmpty || !normText.contains(normQuery)) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;
    final TextStyle baseStyle = style ?? DefaultTextStyle.of(context).style;
    final TextStyle highlightStyle = baseStyle.copyWith(
      backgroundColor: const Color(0xFFF5C518).withValues(
        alpha: isDark ? 0.36 : 0.48,
      ),
      color: scheme.onSurface,
      fontWeight: FontWeight.w700,
    );

    final List<InlineSpan> spans = <InlineSpan>[];
    int start = 0;
    while (start < text.length) {
      final int idx = normText.indexOf(normQuery, start);
      if (idx < 0) {
        spans.add(TextSpan(text: text.substring(start)));
        break;
      }
      if (idx > start) {
        spans.add(TextSpan(text: text.substring(start, idx)));
      }
      final int end = idx + normQuery.length;
      spans.add(
        TextSpan(
          text: text.substring(idx, end),
          style: highlightStyle,
        ),
      );
      start = end;
    }

    return Text.rich(
      TextSpan(style: baseStyle, children: spans),
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}

/// Clean solid canvas backdrop matching the active theme surface color.
class PremiumBackdrop extends StatelessWidget {
  const PremiumBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: child,
    );
  }
}

/// Monospaced uppercase section eyebrow label (`FINANCE`, `01`, `ACTIVE CYCLE`).
class EditorialEyebrow extends StatelessWidget {
  const EditorialEyebrow(
    this.text, {
    super.key,
    this.color,
  });

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return HighlightedText(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.3,
        color: color ?? scheme.onSurfaceVariant,
      ),
    );
  }
}

/// Section header pairing a monospaced [EditorialEyebrow] with an optional trailing action.
class AppleSectionHeader extends StatelessWidget {
  const AppleSectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 4, 10),
      child: Row(
        children: <Widget>[
          Expanded(child: EditorialEyebrow(title)),
          ?trailing,
        ],
      ),
    );
  }
}

/// Grouped card container with subtle hairline border and soft elevation in light themes.
class AppleGroupedCard extends StatelessWidget {
  const AppleGroupedCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.tintSoft = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  /// When `true`, uses the muted `surfaceContainerHigh` fill (callout style).
  final bool tintSoft;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;

    if (tintSoft) {
      return Container(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(22),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: scheme.outlineVariant,
          width: 0.8,
        ),
        boxShadow: isDark
            ? null
            : <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

/// Capsule action pill button with subtle haptic feedback.
class SoftPillButton extends StatelessWidget {
  const SoftPillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.filledDark = false,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool filledDark;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;

    final Color bg = filledDark ? scheme.primary : scheme.surfaceContainerHigh;
    final Color fg = filledDark ? scheme.onPrimary : scheme.onSurface;

    return PressScale(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          boxShadow: filledDark && !isDark
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.16),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (icon != null) ...<Widget>[
              Icon(icon, size: 15, color: fg),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: fg,
                  letterSpacing: -0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grouped list row with a rounded icon badge, primary/subtitle text, optional
/// trailing metadata or control, and an indented hairline divider.
class AppleListRow extends StatelessWidget {
  const AppleListRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.leadingIcon,
    this.subtitle,
    this.trailingText,
    this.trailing,
    this.onTap,
    this.showDivider = false,
    this.useMonochromeIcon = false,
  });

  final IconData icon;
  final Widget? leadingIcon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final String? trailingText;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;
  final bool useMonochromeIcon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color badgeBg = useMonochromeIcon
        ? scheme.surfaceContainerHigh
        : iconColor.withValues(alpha: 0.11);
    final Color effectiveIconColor =
        useMonochromeIcon ? scheme.onSurface : iconColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: onTap == null
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  onTap!();
                },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13.5),
            child: Row(
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: leadingIcon ??
                      Icon(icon, size: 18, color: effectiveIconColor),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      HighlightedText(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.2,
                        ),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 1.5),
                          child: HighlightedText(
                            subtitle!,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailingText != null) ...<Widget>[
                  const SizedBox(width: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 145),
                    child: HighlightedText(
                      trailingText!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
                if (trailing != null) ...<Widget>[
                  const SizedBox(width: 6),
                  trailing!,
                ] else if (onTap != null) ...<Widget>[
                  const SizedBox(width: 4),
                  Icon(
                    PixiiIcons.chevronRight,
                    size: 14,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.55),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 65),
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

/// Full-pill segmented switcher with animated active capsule and selection haptics.
class AppleSegmentedControl<T> extends StatelessWidget {
  const AppleSegmentedControl({
    super.key,
    required this.values,
    required this.selected,
    required this.labelBuilder,
    required this.onChanged,
  });

  final List<T> values;
  final T selected;
  final String Function(T value) labelBuilder;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Stack(
        children: <Widget>[
          if (values.contains(selected))
            SlidingHighlight(
              index: values.indexOf(selected),
              count: values.length,
              decoration: BoxDecoration(
                color: isDark
                    ? scheme.surfaceContainerHighest
                    : scheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: scheme.outlineVariant, width: 0.7),
                boxShadow: isDark
                    ? null
                    : <BoxShadow>[
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
            ),
          Row(
            children: values.map((T value) {
              final bool active = value == selected;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (!active) {
                      HapticFeedback.selectionClick();
                    }
                    onChanged(value);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 11.2,
                      horizontal: 8.7,
                    ),
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        labelBuilder(value),
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight:
                              active ? FontWeight.w600 : FontWeight.w500,
                          color: active
                              ? scheme.onSurface
                              : scheme.onSurfaceVariant,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Applies tabular figure OpenType features (`tnum`) for aligned monetary columns.
TextStyle tabularAmountStyle(TextStyle? base) {
  return (base ?? const TextStyle()).copyWith(
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );
}

/// Masks a formatted monetary string when privacy mode (e.g. shake-to-hide) is active.
String formatPrivateAmount(
  String formatted, {
  required bool hidden,
  required String currency,
}) {
  return hidden ? '•••• $currency' : formatted;
}
