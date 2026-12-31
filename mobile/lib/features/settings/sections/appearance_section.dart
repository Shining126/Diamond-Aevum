import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import 'settings_page.dart';

/// Light or dark, and the 18 themes.
List<Widget> appearanceSection(SettingsPage page) {
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  final List<String> allThemeNames = <String>[
    for (final AppPalettePreset p in AppTheme.lightPresets)
      _paletteName(l10n, p.id),
    for (final AppPalettePreset p in AppTheme.darkPresets)
      _paletteName(l10n, p.id),
  ];
  final bool matchedSpecificTheme =
      page.searching &&
      page.matches(<String?>[
        l10n.settingsThemesLightGroup,
        l10n.settingsThemesDarkGroup,
        ...allThemeNames,
      ]);
  if (!page.matches(<String?>[
    l10n.settingsSectionAppearance,
    l10n.settingsThemeMode,
    l10n.settingsThemeAuto,
    l10n.settingsThemeLight,
    l10n.settingsThemeDark,
    l10n.settingsThemesLightGroup,
    l10n.settingsThemesDarkGroup,
    l10n.settingsThemesShowMore,
    ...allThemeNames,
  ])) {
    return const <Widget>[];
  }
  return <Widget>[
    AppleSectionHeader(title: l10n.settingsSectionAppearance),
    _AppearanceThemesCard(
      settings: settings,
      forceExpand: matchedSpecificTheme,
      buildPalettes: (BuildContext ctx) {
        final bool isDarkActive = Theme.of(ctx).brightness == Brightness.dark;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildPaletteGroup(
              context: ctx,
              l10n: l10n,
              groupTitle: l10n.settingsThemesLightGroup,
              presets: AppTheme.lightPresets,
              activeId: isDarkActive ? null : settings.lightThemeId,
              onSelect: settings.setLightThemeId,
            ),
            const SizedBox(height: 20),
            Divider(height: 0.8, thickness: 0.8, color: scheme.outlineVariant),
            const SizedBox(height: 18),
            _buildPaletteGroup(
              context: ctx,
              l10n: l10n,
              groupTitle: l10n.settingsThemesDarkGroup,
              presets: AppTheme.darkPresets,
              activeId: isDarkActive ? settings.darkThemeId : null,
              onSelect: settings.setDarkThemeId,
            ),
          ],
        );
      },
    ),
  ];
}

String _paletteName(AppLocalizations l10n, String id) {
  return switch (id) {
    'default_light' => l10n.themeClassicWhite,
    'default_dark' => l10n.themeClassicDark,
    'porcelain' => l10n.themeLightPorcelain,
    'glacier' => l10n.themeLightGlacier,
    'cashmere' => l10n.themeLightCashmere,
    'rose_quartz' => l10n.themeLightRoseQuartz,
    'botanical' => l10n.themeLightBotanical,
    'bordeaux' => l10n.themeLightBordeaux,
    'peach_aqua' => l10n.themeLightPeachAqua,
    'sky_cream' => l10n.themeLightSkyCream,
    'obsidian' => l10n.themeDarkObsidian,
    'nightfall' => l10n.themeDarkNightfall,
    'pinewood' => l10n.themeDarkPinewood,
    'velvet_plum' => l10n.themeDarkVelvetPlum,
    'twilight' => l10n.themeDarkTwilight,
    'mocha_gold' => l10n.themeDarkMochaGold,
    'cobalt' => l10n.themeDarkCobalt,
    'emerald_lime' => l10n.themeDarkEmerald,
    _ => id,
  };
}

Widget _buildPaletteGroup({
  required BuildContext context,
  required AppLocalizations l10n,
  required String groupTitle,
  required List<AppPalettePreset> presets,
  required String? activeId,
  required ValueChanged<String> onSelect,
}) {
  final ColorScheme scheme = Theme.of(context).colorScheme;
  final TextTheme textTheme = Theme.of(context).textTheme;
  final int rowCount = (presets.length / 3).ceil();

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      HighlightedText(
        groupTitle,
        style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 10),
      Column(
        children: List<Widget>.generate(rowCount, (int rowIdx) {
          return Padding(
            padding: EdgeInsets.only(bottom: rowIdx < rowCount - 1 ? 8 : 0),
            child: Row(
              children: List<Widget>.generate(3, (int colIdx) {
                final int index = rowIdx * 3 + colIdx;
                if (index >= presets.length) {
                  return const Expanded(child: SizedBox.shrink());
                }
                final AppPalettePreset preset = presets[index];
                final bool selected = activeId != null && preset.id == activeId;

                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: colIdx < 2 ? 8 : 0),
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onSelect(preset.id);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? scheme.surfaceContainerHighest
                              : scheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected
                                ? scheme.primary
                                : scheme.outlineVariant,
                            width: selected ? 1.7 : 0.9,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                for (final Color c in preset.swatches)
                                  Container(
                                    width: 13,
                                    height: 13,
                                    margin: const EdgeInsets.only(right: 4),
                                    decoration: BoxDecoration(
                                      color: c,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: scheme.onSurface.withValues(
                                          alpha: 0.20,
                                        ),
                                        width: 0.6,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            HighlightedText(
                              _paletteName(l10n, preset.id),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: scheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    ],
  );
}

/// Compact & reactive **Appearance** card:
/// displays the `Auto | Light | Dark` segmented control + **Show more** by default;
/// tapping **Show more** smoothly transitions (fade + subtle scale) into the full
/// 9 Light + 9 Dark palette grid with a **Show less** action to collapse back.
class _AppearanceThemesCard extends StatefulWidget {
  const _AppearanceThemesCard({
    required this.settings,
    required this.buildPalettes,
    this.forceExpand = false,
  });

  final AppSettingsController settings;
  final WidgetBuilder buildPalettes;
  final bool forceExpand;

  @override
  State<_AppearanceThemesCard> createState() => _AppearanceThemesCardState();
}

class _AppearanceThemesCardState extends State<_AppearanceThemesCard> {
  bool _expanded = false;

  void _toggle(bool next) {
    if (_expanded == next) return;
    HapticFeedback.selectionClick();
    setState(() => _expanded = next);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isExpanded = _expanded || widget.forceExpand;

    return AppleGroupedCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
            return Stack(
              alignment: Alignment.topCenter,
              children: <Widget>[...previousChildren, ?currentChild],
            );
          },
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
                child: child,
              ),
            );
          },
          child: !isExpanded
              ? Column(
                  key: const ValueKey<String>('themes-slider-collapsed'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppleSegmentedControl<ThemeMode>(
                      values: const <ThemeMode>[
                        ThemeMode.system,
                        ThemeMode.light,
                        ThemeMode.dark,
                      ],
                      selected: widget.settings.themeMode,
                      labelBuilder: (ThemeMode m) => switch (m) {
                        ThemeMode.system => l10n.settingsThemeAuto,
                        ThemeMode.light => l10n.settingsThemeLight,
                        ThemeMode.dark => l10n.settingsThemeDark,
                      },
                      onChanged: widget.settings.setThemeMode,
                    ),
                    const SizedBox(height: 6),
                    Center(
                      child: TextButton(
                        onPressed: () => _toggle(true),
                        style: TextButton.styleFrom(
                          foregroundColor: scheme.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            HighlightedText(
                              l10n.settingsThemesShowMore,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Icon(PixiiIcons.chevronDown, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  key: const ValueKey<String>('themes-palettes-expanded'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    widget.buildPalettes(context),
                    if (!widget.forceExpand) ...<Widget>[
                      const SizedBox(height: 10),
                      Center(
                        child: TextButton(
                          onPressed: () => _toggle(false),
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.onSurfaceVariant,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                l10n.settingsThemesShowLess,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Icon(PixiiIcons.chevronUp, size: 14),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
