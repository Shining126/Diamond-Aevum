import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';

/// Normalizza una stringa in minuscolo rimuovendo gli accenti comuni 1-a-1
/// (stessa lunghezza garantita per il calcolo esatto degli indici di evidenziazione).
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

/// Scope leggero per propagare la query di ricerca nelle Impostazioni ed
/// evidenziare automaticamente ogni occorrenza stile evidenziatore.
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

/// Testo con evidenziazione automatica stile "evidenziatore" quando è attiva
/// una ricerca dentro [SearchHighlightScope].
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

/// Sfondo pulito e calmo (senza macchie o bagliori finti: il lusso nasce
/// dallo spazio bianco, dalla tipografia nitida e dal contrasto reale).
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

/// Etichetta editoriale monospaziata in stile svizzero/Apple (`START HERE`, `01`, `CICLO ATTIVO`).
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

/// Intestazione di sezione editoriale con etichetta monospaziata e azione discreta.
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

/// Card bianca/grafite flottante con ombra sussurrata e bordo quasi impercettibile.
class AppleGroupedCard extends StatelessWidget {
  const AppleGroupedCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.tintSoft = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  /// Se `true`, usa la superficie morbida `#F2F2F2` / `#161619` (stile callout editoriale).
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

/// Pillola soft cliccabile (stile pulsanti header `Video kit` / `Playbooks`).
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

    return GestureDetector(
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

/// Riga pulita dentro una card raggruppata: icona monocromatica in quadrato morbido `#F2F2F2`,
/// tipografia sobria e divisore sottile (mai card ridondanti per ogni riga).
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

/// Controllo segmentato a capsula piena (identico allo switcher `Ask your AI | Scan it yourself`):
/// binario neutro `#EFEFEF`, pillola attiva bianca pura flottante con ombra leggerissima.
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
      child: Row(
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
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(vertical: 10.5, horizontal: 8),
                decoration: BoxDecoration(
                  color: active
                      ? (isDark
                          ? scheme.surfaceContainerHighest
                          : scheme.surfaceContainerLowest)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  border: active
                      ? Border.all(
                          color: scheme.outlineVariant,
                          width: 0.7,
                        )
                      : null,
                  boxShadow: active && !isDark
                      ? <BoxShadow>[
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    labelBuilder(value),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                      color: active ? scheme.onSurface : scheme.onSurfaceVariant,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Helper per formattare cifre monetarie con cifre tabellari (allineamento preciso).
TextStyle tabularAmountStyle(TextStyle? base) {
  return (base ?? const TextStyle()).copyWith(
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );
}

/// Maschera un importo formattato quando è attiva la modalità privacy (es. shake-to-hide).
String formatPrivateAmount(
  String formatted, {
  required bool hidden,
  required String currency,
}) {
  return hidden ? '•••• $currency' : formatted;
}
