import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'diamond_aevum_art.dart';

/// Official **Diamond-Aevum** emblem (Growth Edition): the four-quadrant
/// diamond blooming on a stem with two leaves.
/// - **Top (HERO)**: amber (`#FCD34D` → `#F59E0B` → `#D97706`)
/// - **Other quadrants, stem, and leaves**: emerald greens
///
/// Shares its geometry with `assets/icon/diamond_aevum_icon.svg`.
class DiamondAevumLogo extends StatelessWidget {
  const DiamondAevumLogo({
    super.key,
    this.size = 64,
    this.showSurfaceTile = false,
  });

  final double size;
  final bool showSurfaceTile;

  @override
  Widget build(BuildContext context) {
    final Widget painter = CustomPaint(
      size: Size.square(showSurfaceTile ? size * 0.84 : size),
      painter: const _DiamondAevumGrowthPainter(),
    );

    if (!showSurfaceTile) {
      return SizedBox.square(dimension: size, child: painter);
    }

    final bool isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFFFFFFF),
            Color(0xFFF8FAFC),
            Color(0xFFE8EEF5),
          ],
          stops: <double>[0.0, 0.6, 1.0],
        ),
        borderRadius: BorderRadius.circular(size * 0.24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.16)
              : const Color(0xFFCBD5E1).withValues(alpha: 0.60),
          width: 0.9,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.34 : 0.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: painter,
    );
  }
}

class _DiamondAevumGrowthPainter extends CustomPainter {
  const _DiamondAevumGrowthPainter();

  /// Side of the artwork area inside the 512-unit master icon.
  static const double _artSide = 430;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(math.min(size.width, size.height) / _artSide);
    canvas.translate(
      -DiamondAevumArt.flowerCenter.dx,
      -DiamondAevumArt.flowerCenter.dy,
    );
    DiamondAevumArt.paintFlower(canvas);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DiamondAevumGrowthPainter oldDelegate) => false;
}
