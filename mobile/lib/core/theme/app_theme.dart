import 'package:material_ui/material_ui.dart';

/// Design system editoriale **Diamond-Aevum**:
/// - Font principale **Inter** (bundled offline) + etichette monospace per gerarchia editoriale
/// - Temi `light` e `dark` pre-costruiti e memorizzati in cache statica per un cambio
///   istantaneo (zero lag, zero ricalcolo di `ThemeData` a runtime)
class AppTheme {
  AppTheme._();

  static const String fontFamily = 'Inter';

  /// Colori semantici finanziari puliti e calibrati.
  static const Color incomeGreenLight = Color(0xFF15803D);
  static const Color incomeGreenDark = Color(0xFF34D399);
  static const Color expenseRedLight = Color(0xFFDC2626);
  static const Color expenseRedDark = Color(0xFFF87171);
  static const Color paydayAmber = Color(0xFFF59E0B);

  static Color incomeColor(Brightness brightness) =>
      brightness == Brightness.dark ? incomeGreenDark : incomeGreenLight;

  static Color expenseColor(Brightness brightness) =>
      brightness == Brightness.dark ? expenseRedDark : expenseRedLight;

  /// Istanze statiche in cache: cambio Chiara/Scura a costo zero.
  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final Color canvas =
        isDark ? const Color(0xFF09090B) : const Color(0xFFFAFAFA);
    final Color cardSurface =
        isDark ? const Color(0xFF131316) : const Color(0xFFFFFFFF);
    final Color pillSurface =
        isDark ? const Color(0xFF1D1D21) : const Color(0xFFF2F2F2);
    final Color inkPrimary =
        isDark ? const Color(0xFFF5F5F7) : const Color(0xFF141414);
    final Color inkSecondary =
        isDark ? const Color(0xFF8E8E93) : const Color(0xFF6B6B70);
    final Color hairline = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    final Color ctaBg =
        isDark ? const Color(0xFFF5F5F7) : const Color(0xFF141414);
    final Color ctaFg =
        isDark ? const Color(0xFF09090B) : const Color(0xFFFFFFFF);

    final ColorScheme colorScheme = ColorScheme(
      brightness: brightness,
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
      error: expenseColor(brightness),
      onError: Colors.white,
      surface: canvas,
      onSurface: inkPrimary,
      onSurfaceVariant: inkSecondary,
      surfaceContainerLowest: cardSurface,
      surfaceContainerLow: cardSurface,
      surfaceContainer: cardSurface,
      surfaceContainerHigh: pillSurface,
      surfaceContainerHighest:
          isDark ? const Color(0xFF27272C) : const Color(0xFFE8E8EA),
      outline: isDark
          ? Colors.white.withValues(alpha: 0.16)
          : Colors.black.withValues(alpha: 0.14),
      outlineVariant: hairline,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      brightness: brightness,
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
            color: inkPrimary.withValues(alpha: 0.35),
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
        ),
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
        ),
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
        activeTrackColor: inkPrimary,
        inactiveTrackColor: pillSurface,
        activeTickMarkColor: Colors.transparent,
        inactiveTickMarkColor: Colors.transparent,
        thumbColor: ctaBg,
        overlayColor: inkPrimary.withValues(alpha: 0.08),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all<Color>(Colors.white),
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? const Color(0xFF34D399) : const Color(0xFF141414);
            }
            return pillSurface;
          },
        ),
        trackOutlineColor: WidgetStateProperty.all<Color>(Colors.transparent),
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
