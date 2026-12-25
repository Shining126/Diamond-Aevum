import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Logo ufficiale **Diamond-Aevum** (Studio Crystal Edition):
/// 4 quadranti con angoli arrotondati interni ed esterni, ruotati di 45°:
/// - **Superiore (HERO)**: cristallo ambra sfaccettato (`#FCD34D` → `#F59E0B` → `#D97706`)
///   con riflesso diagonale e bordo speculare cristallino
/// - **Destro**: platino lucido (`#DCE4EE` → `#A8B5C6`)
/// - **Sinistro**: titanio spazzolato (`#CBD5E1` → `#94A3B8`)
/// - **Inferiore**: ardesia architettonica (`#B8C4D4` → `#8090A6`)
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
      painter: const _DiamondAevumCrystalPainter(),
    );

    if (!showSurfaceTile) {
      return SizedBox.square(dimension: size, child: painter);
    }

    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment(-0.8, -0.88),
          end: Alignment(0.84, 0.90),
          colors: <Color>[
            Color(0xFFFFFFFF),
            Color(0xFFF8FAFC),
            Color(0xFFEDF2F7),
          ],
          stops: <double>[0.0, 0.58, 1.0],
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
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          // Leggero alone ambientale ambra dietro il quadrante superiore
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.0, -0.34),
                  radius: 0.84,
                  colors: <Color>[
                    const Color(0xFFF59E0B).withValues(alpha: 0.17),
                    const Color(0xFFD97706).withValues(alpha: 0.06),
                    const Color(0xFFD97706).withValues(alpha: 0.0),
                  ],
                  stops: const <double>[0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),
          painter,
        ],
      ),
    );
  }
}

class _DiamondAevumCrystalPainter extends CustomPainter {
  const _DiamondAevumCrystalPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double side = math.min(size.width, size.height);
    final double scale = (side / 108.0) * 1.24;

    final RRect topQuad = RRect.fromLTRBAndCorners(
      28.0,
      28.0,
      52.2,
      52.2,
      topLeft: const Radius.circular(6.8),
      topRight: const Radius.circular(2.4),
      bottomRight: const Radius.circular(1.8),
      bottomLeft: const Radius.circular(2.4),
    );
    final RRect rightQuad = RRect.fromLTRBAndCorners(
      55.8,
      28.0,
      80.0,
      52.2,
      topLeft: const Radius.circular(2.4),
      topRight: const Radius.circular(6.8),
      bottomRight: const Radius.circular(2.4),
      bottomLeft: const Radius.circular(1.8),
    );
    final RRect bottomQuad = RRect.fromLTRBAndCorners(
      55.8,
      55.8,
      80.0,
      80.0,
      topLeft: const Radius.circular(1.8),
      topRight: const Radius.circular(2.4),
      bottomRight: const Radius.circular(6.8),
      bottomLeft: const Radius.circular(2.4),
    );
    final RRect leftQuad = RRect.fromLTRBAndCorners(
      28.0,
      55.8,
      52.2,
      80.0,
      topLeft: const Radius.circular(2.4),
      topRight: const Radius.circular(1.8),
      bottomRight: const Radius.circular(2.4),
      bottomLeft: const Radius.circular(6.8),
    );

    // 1. Ombre di contatto morbide
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2 + side * 0.022);
    canvas.rotate(math.pi / 4);
    canvas.scale(scale, scale);
    canvas.translate(-54.0, -54.0);

    canvas.drawRRect(
      topQuad,
      Paint()..color = const Color(0xFFD97706).withValues(alpha: 0.24),
    );
    canvas.drawRRect(
      rightQuad,
      Paint()..color = const Color(0xFF0F172A).withValues(alpha: 0.09),
    );
    canvas.drawRRect(
      bottomQuad,
      Paint()..color = const Color(0xFF0F172A).withValues(alpha: 0.10),
    );
    canvas.drawRRect(
      leftQuad,
      Paint()..color = const Color(0xFF0F172A).withValues(alpha: 0.09),
    );
    canvas.restore();

    // 2. Quadranti Studio Crystal
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(math.pi / 4);
    canvas.scale(scale, scale);
    canvas.translate(-54.0, -54.0);

    // Right: bright platinum
    canvas.drawRRect(
      rightQuad,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFDCE4EE),
            Color(0xFFC3CEDC),
            Color(0xFFA8B5C6),
          ],
          stops: <double>[0.0, 0.55, 1.0],
        ).createShader(rightQuad.outerRect),
    );

    // Left: brushed titanium
    canvas.drawRRect(
      leftQuad,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFCBD5E1),
            Color(0xFFADB9C8),
            Color(0xFF94A3B8),
          ],
          stops: <double>[0.0, 0.55, 1.0],
        ).createShader(leftQuad.outerRect),
    );

    // Bottom: architectural slate
    canvas.drawRRect(
      bottomQuad,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFB8C4D4),
            Color(0xFF9AA8BC),
            Color(0xFF8090A6),
          ],
          stops: <double>[0.0, 0.55, 1.0],
        ).createShader(bottomQuad.outerRect),
    );

    // Top HERO: faceted amber crystal
    canvas.drawRRect(
      topQuad,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFFCD34D),
            Color(0xFFF59E0B),
            Color(0xFFD97706),
          ],
          stops: <double>[0.0, 0.46, 1.0],
        ).createShader(topQuad.outerRect),
    );

    // Crystal diagonal sheen sul quadrante ambra
    canvas.save();
    canvas.clipRRect(topQuad);
    final Path sheenPath = Path()
      ..moveTo(28.0, 28.0)
      ..lineTo(52.2, 28.0)
      ..lineTo(52.2, 30.6)
      ..lineTo(28.0, 50.4)
      ..close();
    canvas.drawPath(
      sheenPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: const Alignment(0.6, 0.6),
          colors: <Color>[
            Colors.white.withValues(alpha: 0.34),
            Colors.white.withValues(alpha: 0.08),
            Colors.white.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.65, 1.0],
        ).createShader(topQuad.outerRect),
    );
    canvas.restore();

    // Bordo interno cristallino sottile
    canvas.drawRRect(
      topQuad.deflate(0.45),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = Colors.white.withValues(alpha: 0.26),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DiamondAevumCrystalPainter oldDelegate) => false;
}
