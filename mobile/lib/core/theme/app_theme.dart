import 'package:material_ui/material_ui.dart';

import '../widgets/motion.dart';

/// Definition of a curated color palette preset for Diamond-Aevum.
class AppPalettePreset {
  const AppPalettePreset({
    required this.id,
    required this.brightness,
    required this.canvas,
    required this.cardSurface,
    required this.pillSurface,
    required this.elevatedSurface,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.accent,
    required this.onAccent,
    required this.swatches,
  });

  final String id;
  final Brightness brightness;
  final Color canvas;
  final Color cardSurface;
  final Color pillSurface;
  final Color elevatedSurface;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color accent;
  final Color onAccent;
  final List<Color> swatches;
}

/// Editorial design system for **Diamond-Aevum**:
/// - Primary **Inter** font family (bundled offline) paired with monospace eyebrows
/// - **9 Light themes** (starting with `Classic White`) + **9 Dark themes**
///   (starting with `Classic Dark`) pre-built and held in a static cache
///   for instant, zero-lag theme transitions.
class AppTheme {
  AppTheme._();

  static const String fontFamily = 'Inter';
  static const String defaultLightId = 'default_light';
  static const String defaultDarkId = 'default_dark';

  /// Calibrated semantic financial colors.
  static const Color incomeGreenLight = Color(0xFF15803D);
  static const Color incomeGreenDark = Color(0xFF34D399);
  static const Color expenseRedLight = Color(0xFFDC2626);
  static const Color expenseRedDark = Color(0xFFF87171);
  static const Color paydayAmber = Color(0xFFF59E0B);

  static Color incomeColor(Brightness brightness) =>
      brightness == Brightness.dark ? incomeGreenDark : incomeGreenLight;

  static Color expenseColor(Brightness brightness) =>
      brightness == Brightness.dark ? expenseRedDark : expenseRedLight;

  /// 9 Light themes (3×3 grid: default Classic White + 8 curated palettes).
  static const List<AppPalettePreset> lightPresets = <AppPalettePreset>[
    AppPalettePreset(
      id: defaultLightId,
      brightness: Brightness.light,
      canvas: Color(0xFFFAFAFA),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFF2F2F2),
      elevatedSurface: Color(0xFFE8E8EA),
      inkPrimary: Color(0xFF141414),
      inkSecondary: Color(0xFF6B6B70),
      accent: Color(0xFF141414),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFFFFFFF), Color(0xFFDADADC), Color(0xFF141414)],
    ),
    AppPalettePreset(
      id: 'porcelain',
      brightness: Brightness.light,
      canvas: Color(0xFFF3F3EE),
      cardSurface: Color(0xFFFCFBF8),
      pillSurface: Color(0xFFE7E7E0),
      elevatedSurface: Color(0xFFDADAD2),
      inkPrimary: Color(0xFF1C1D1B),
      inkSecondary: Color(0xFF656567),
      accent: Color(0xFF474749),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFF0F1EC), Color(0xFFB8B9B4), Color(0xFF656567)],
    ),
    AppPalettePreset(
      id: 'glacier',
      brightness: Brightness.light,
      canvas: Color(0xFFF2F7FB),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFE2EEF7),
      elevatedSurface: Color(0xFFD2E4F2),
      inkPrimary: Color(0xFF102030),
      inkSecondary: Color(0xFF526A80),
      accent: Color(0xFF2D6390),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFBFD6E8), Color(0xFF74A4CC), Color(0xFF2D6390)],
    ),
    AppPalettePreset(
      id: 'cashmere',
      brightness: Brightness.light,
      canvas: Color(0xFFF5F2EC),
      cardSurface: Color(0xFFFCFBF8),
      pillSurface: Color(0xFFE8E2D7),
      elevatedSurface: Color(0xFFDCD3C4),
      inkPrimary: Color(0xFF231E16),
      inkSecondary: Color(0xFF68604D),
      accent: Color(0xFF5D5340),
      onAccent: Color(0xFFFCFBF8),
      swatches: <Color>[Color(0xFFE4E0D7), Color(0xFFB6A790), Color(0xFF68604D)],
    ),
    AppPalettePreset(
      id: 'rose_quartz',
      brightness: Brightness.light,
      canvas: Color(0xFFFAF6F4),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFF0E6E2),
      elevatedSurface: Color(0xFFE4D5CF),
      inkPrimary: Color(0xFF261A1B),
      inkSecondary: Color(0xFF755E60),
      accent: Color(0xFFB85A63),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFF6F3EE), Color(0xFFE69FA3), Color(0xFFD5C8C2)],
    ),
    AppPalettePreset(
      id: 'botanical',
      brightness: Brightness.light,
      canvas: Color(0xFFF4F5F0),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFE4E9DF),
      elevatedSurface: Color(0xFFD6DEC9),
      inkPrimary: Color(0xFF1A241A),
      inkSecondary: Color(0xFF5A6B56),
      accent: Color(0xFF3E563D),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFECD9B9), Color(0xFF90A083), Color(0xFF4E604A)],
    ),
    AppPalettePreset(
      id: 'bordeaux',
      brightness: Brightness.light,
      canvas: Color(0xFFF6F4EC),
      cardSurface: Color(0xFFFDFCF9),
      pillSurface: Color(0xFFECE8DA),
      elevatedSurface: Color(0xFFDFD9C5),
      inkPrimary: Color(0xFF211516),
      inkSecondary: Color(0xFF6C5A5C),
      accent: Color(0xFF9B212C),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFEDEADB), Color(0xFF9B212C), Color(0xFF211516)],
    ),
    AppPalettePreset(
      id: 'peach_aqua',
      brightness: Brightness.light,
      canvas: Color(0xFFFCF7F2),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFF5EAE0),
      elevatedSurface: Color(0xFFEAD9CA),
      inkPrimary: Color(0xFF1F2422),
      inkSecondary: Color(0xFF636E6A),
      accent: Color(0xFF4A7E71),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFFBEAD8), Color(0xFFD98E95), Color(0xFF93B7AD)],
    ),
    AppPalettePreset(
      id: 'sky_cream',
      brightness: Brightness.light,
      canvas: Color(0xFFF9F7F4),
      cardSurface: Color(0xFFFFFFFF),
      pillSurface: Color(0xFFEBF1F6),
      elevatedSurface: Color(0xFFDCE7F0),
      inkPrimary: Color(0xFF17222D),
      inkSecondary: Color(0xFF5A6D7E),
      accent: Color(0xFF3D7AA6),
      onAccent: Color(0xFFFFFFFF),
      swatches: <Color>[Color(0xFFFDF8F5), Color(0xFF94C7E2), Color(0xFFF4C5D7)],
    ),
  ];

  /// 9 Dark themes (3×3 grid: default Classic Dark + 8 curated palettes).
  static const List<AppPalettePreset> darkPresets = <AppPalettePreset>[
    AppPalettePreset(
      id: defaultDarkId,
      brightness: Brightness.dark,
      canvas: Color(0xFF09090B),
      cardSurface: Color(0xFF131316),
      pillSurface: Color(0xFF1D1D21),
      elevatedSurface: Color(0xFF27272C),
      inkPrimary: Color(0xFFF5F5F7),
      inkSecondary: Color(0xFF8E8E93),
      accent: Color(0xFFF5F5F7),
      onAccent: Color(0xFF09090B),
      swatches: <Color>[Color(0xFF09090B), Color(0xFF27272C), Color(0xFFF5F5F7)],
    ),
    AppPalettePreset(
      id: 'obsidian',
      brightness: Brightness.dark,
      canvas: Color(0xFF0C0E12),
      cardSurface: Color(0xFF151920),
      pillSurface: Color(0xFF202630),
      elevatedSurface: Color(0xFF2B3340),
      inkPrimary: Color(0xFFF3F4F6),
      inkSecondary: Color(0xFF94A3B8),
      accent: Color(0xFFE59A62),
      onAccent: Color(0xFF121418),
      swatches: <Color>[Color(0xFF151920), Color(0xFF3D4A53), Color(0xFFE59A62)],
    ),
    AppPalettePreset(
      id: 'nightfall',
      brightness: Brightness.dark,
      canvas: Color(0xFF0A101D),
      cardSurface: Color(0xFF111A2E),
      pillSurface: Color(0xFF1A2742),
      elevatedSurface: Color(0xFF243558),
      inkPrimary: Color(0xFFF1F5F9),
      inkSecondary: Color(0xFF94A6C4),
      accent: Color(0xFF8BBCE8),
      onAccent: Color(0xFF0A1221),
      swatches: <Color>[Color(0xFF111A2E), Color(0xFF315386), Color(0xFF8BBCE8)],
    ),
    AppPalettePreset(
      id: 'pinewood',
      brightness: Brightness.dark,
      canvas: Color(0xFF0B120F),
      cardSurface: Color(0xFF131D18),
      pillSurface: Color(0xFF1D2B24),
      elevatedSurface: Color(0xFF283A31),
      inkPrimary: Color(0xFFF0F4F1),
      inkSecondary: Color(0xFF91A69A),
      accent: Color(0xFF8CC49E),
      onAccent: Color(0xFF0D1712),
      swatches: <Color>[Color(0xFF131D18), Color(0xFF344E41), Color(0xFF8CC49E)],
    ),
    AppPalettePreset(
      id: 'velvet_plum',
      brightness: Brightness.dark,
      canvas: Color(0xFF110D10),
      cardSurface: Color(0xFF1B1419),
      pillSurface: Color(0xFF281E25),
      elevatedSurface: Color(0xFF362832),
      inkPrimary: Color(0xFFF6EEF2),
      inkSecondary: Color(0xFFAC95A2),
      accent: Color(0xFFE2A6B8),
      onAccent: Color(0xFF1B1217),
      swatches: <Color>[Color(0xFF1B1419), Color(0xFF6B3448), Color(0xFFE2A6B8)],
    ),
    AppPalettePreset(
      id: 'twilight',
      brightness: Brightness.dark,
      canvas: Color(0xFF0E0F18),
      cardSurface: Color(0xFF171926),
      pillSurface: Color(0xFF232639),
      elevatedSurface: Color(0xFF30344D),
      inkPrimary: Color(0xFFF3F1F7),
      inkSecondary: Color(0xFF9B9EB8),
      accent: Color(0xFFC4B5FD),
      onAccent: Color(0xFF141322),
      swatches: <Color>[Color(0xFF171926), Color(0xFF565B7B), Color(0xFFC4B5FD)],
    ),
    AppPalettePreset(
      id: 'mocha_gold',
      brightness: Brightness.dark,
      canvas: Color(0xFF100F0D),
      cardSurface: Color(0xFF1A1815),
      pillSurface: Color(0xFF26231F),
      elevatedSurface: Color(0xFF34302A),
      inkPrimary: Color(0xFFF6F2EA),
      inkSecondary: Color(0xFFA8A093),
      accent: Color(0xFFE4D5B7),
      onAccent: Color(0xFF171512),
      swatches: <Color>[Color(0xFF1A1815), Color(0xFF5E5343), Color(0xFFE4D5B7)],
    ),
    AppPalettePreset(
      id: 'cobalt',
      brightness: Brightness.dark,
      canvas: Color(0xFF0B0D1D),
      cardSurface: Color(0xFF131630),
      pillSurface: Color(0xFF1D2247),
      elevatedSurface: Color(0xFF282F61),
      inkPrimary: Color(0xFFF0F4FA),
      inkSecondary: Color(0xFF96A3C9),
      accent: Color(0xFF9CC0E8),
      onAccent: Color(0xFF0E122B),
      swatches: <Color>[Color(0xFF200860), Color(0xFF25338B), Color(0xFFCADBEB)],
    ),
    AppPalettePreset(
      id: 'emerald_lime',
      brightness: Brightness.dark,
      canvas: Color(0xFF0A110A),
      cardSurface: Color(0xFF121C12),
      pillSurface: Color(0xFF1B2B1B),
      elevatedSurface: Color(0xFF263C26),
      inkPrimary: Color(0xFFF0F5EE),
      inkSecondary: Color(0xFF8FA88D),
      accent: Color(0xFFBCEE82),
      onAccent: Color(0xFF101C0D),
      swatches: <Color>[Color(0xFF152F08), Color(0xFF2E5C2A), Color(0xFFBCFC84)],
    ),
  ];

  static final Map<String, ThemeData> _lightCache = <String, ThemeData>{
    for (final AppPalettePreset p in lightPresets) p.id: _build(p),
  };

  static final Map<String, ThemeData> _darkCache = <String, ThemeData>{
    for (final AppPalettePreset p in darkPresets) p.id: _build(p),
  };

  static ThemeData get light => _lightCache[defaultLightId]!;
  static ThemeData get dark => _darkCache[defaultDarkId]!;

  static ThemeData lightFor(String id) =>
      _lightCache[id] ?? _lightCache[defaultLightId]!;

  static ThemeData darkFor(String id) =>
      _darkCache[id] ?? _darkCache[defaultDarkId]!;

  /// Shrinks the label of a button while it is pressed.
  static Widget _pressedLabel(
    BuildContext context,
    Set<WidgetState> states,
    Widget? child,
  ) =>
      AnimatedScale(
        scale: states.contains(WidgetState.pressed) ? 0.94 : 1,
        duration: motionDuration(context, 160),
        curve: Curves.easeOutCubic,
        child: child,
      );

  static ThemeData _build(AppPalettePreset preset) {
    final bool isDark = preset.brightness == Brightness.dark;
    final Color canvas = preset.canvas;
    final Color cardSurface = preset.cardSurface;
    final Color pillSurface = preset.pillSurface;
    final Color inkPrimary = preset.inkPrimary;
    final Color inkSecondary = preset.inkSecondary;
    final Color ctaBg = preset.accent;
    final Color ctaFg = preset.onAccent;

    final Color hairline = isDark
        ? Colors.white.withValues(alpha: 0.09)
        : Colors.black.withValues(alpha: 0.065);

    final ColorScheme colorScheme = ColorScheme(
      brightness: preset.brightness,
      primary: ctaBg,
      onPrimary: ctaFg,
      primaryContainer: pillSurface,
      onPrimaryContainer: inkPrimary,
      secondary: inkSecondary,
      onSecondary: ctaFg,
      secondaryContainer: pillSurface,
      onSecondaryContainer: inkPrimary,
      tertiary: paydayAmber,
      onTertiary: const Color(0xFF09090B),
      error: expenseColor(preset.brightness),
      onError: Colors.white,
      surface: canvas,
      onSurface: inkPrimary,
      onSurfaceVariant: inkSecondary,
      surfaceContainerLowest: cardSurface,
      surfaceContainerLow: cardSurface,
      surfaceContainer: cardSurface,
      surfaceContainerHigh: pillSurface,
      surfaceContainerHighest: preset.elevatedSurface,
      outline: isDark
          ? Colors.white.withValues(alpha: 0.16)
          : Colors.black.withValues(alpha: 0.14),
      outlineVariant: hairline,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      brightness: preset.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvas,
      dividerTheme: DividerThemeData(
        color: hairline,
        thickness: 0.8,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: inkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: hairline, width: 0.9),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pillSurface,
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          color: inkSecondary.withValues(alpha: 0.8),
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: ctaBg.withValues(alpha: 0.55),
            width: 1.2,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ctaBg,
          foregroundColor: ctaFg,
          minimumSize: const Size(0, 54),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          shape: const StadiumBorder(),
          elevation: 0,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 15.5,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ).copyWith(foregroundBuilder: _pressedLabel),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: inkPrimary,
          backgroundColor: cardSurface,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: const StadiumBorder(),
          side: BorderSide(color: hairline, width: 1),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.1,
          ),
        ).copyWith(foregroundBuilder: _pressedLabel),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: inkSecondary,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: pillSurface,
        selectedColor: ctaBg,
        showCheckmark: false,
        shape: const StadiumBorder(),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: WidgetStateColor.resolveWith((Set<WidgetState> states) {
            return states.contains(WidgetState.selected) ? ctaFg : inkPrimary;
          }),
        ),
        secondaryLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: ctaFg,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: ctaBg,
        inactiveTrackColor: pillSurface,
        activeTickMarkColor: Colors.transparent,
        inactiveTickMarkColor: Colors.transparent,
        thumbColor: ctaBg,
        overlayColor: ctaBg.withValues(alpha: 0.12),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all<Color>(Colors.white),
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? const Color(0xFF34D399) : ctaBg;
            }
            return pillSurface;
          },
        ),
        trackOutlineColor: WidgetStateProperty.all<Color>(Colors.transparent),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? pillSurface : inkPrimary,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: isDark ? inkPrimary : canvas,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 6,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardSurface,
        showDragHandle: true,
        dragHandleColor: hairline,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
