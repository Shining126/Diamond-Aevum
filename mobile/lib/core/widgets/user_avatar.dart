import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/avatar_presets.dart';
import '../state/app_settings_controller.dart';

/// Avatar circolare universale di **Diamond-Aevum**:
/// - Se è impostata una **foto reale dalla galleria** (ritagliata quadrata 1:1):
///   mostra la foto tonda **senza iniziali sopra**.
/// - Se è selezionato uno dei **46 preset SVG (`mesh-styles` / `theme-palettes`)**:
///   disegna il gradiente mesh radiale fedele all'SVG con **le iniziali di nome e cognome sopra**.
/// - Altrimenti: cerchio minimale del tema con iniziali.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.settings,
    this.size = 36,
    this.overrideInitials,
    this.overridePresetId,
    this.overrideImagePath,
    this.ignoreCustomImage = false,
  });

  final AppSettingsController settings;
  final double size;
  final String? overrideInitials;
  final String? overridePresetId;
  final String? overrideImagePath;
  final bool ignoreCustomImage;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String initials = overrideInitials ?? settings.initials;
    final String? imgPath =
        ignoreCustomImage ? null : (overrideImagePath ?? settings.avatarImagePath);
    final String? presetId = overridePresetId ?? settings.avatarPresetId;

    // 1. Foto reale dalla galleria (ritagliata quadrata -> mostrata tonda senza iniziali)
    if (imgPath != null && imgPath.isNotEmpty) {
      final File file = File(imgPath);
      if (file.existsSync()) {
        return ClipOval(
          child: SizedBox.square(
            dimension: size,
            child: Image.file(
              file,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (BuildContext _, Object _, StackTrace? _) {
                return _buildFallbackCircle(scheme, initials);
              },
            ),
          ),
        );
      }
    }

    // 2. Preset grafico SVG (mesh-styles o theme-palettes) con iniziali sopra
    final AvatarMeshPreset? preset = findAvatarPresetById(presetId);
    if (preset != null) {
      return AvatarMeshCircle(
        preset: preset,
        size: size,
        initials: initials,
      );
    }

    // 3. Default pulito del tema
    return _buildFallbackCircle(scheme, initials);
  }

  Widget _buildFallbackCircle(ColorScheme scheme, String initials) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        shape: BoxShape.circle,
      ),
      child: Text(
        initials,
        style: TextStyle(
          fontSize: size * 0.35,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
      ),
    );
  }
}

/// Disegna fedelmente uno dei 46 preset SVG (3 radialGradient + rotazione + bordo)
/// con le iniziali del nome e cognome centrate sopra.
class AvatarMeshCircle extends StatelessWidget {
  const AvatarMeshCircle({
    super.key,
    required this.preset,
    required this.size,
    required this.initials,
  });

  final AvatarMeshPreset preset;
  final double size;
  final String initials;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          CustomPaint(
            size: Size.square(size),
            painter: _AvatarMeshPainter(preset),
          ),
          Text(
            initials,
            style: TextStyle(
              fontSize: size * 0.36,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
              color: Colors.white,
              shadows: <Shadow>[
                Shadow(
                  color: Colors.black.withValues(alpha: 0.32),
                  blurRadius: size * 0.14,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarMeshPainter extends CustomPainter {
  const _AvatarMeshPainter(this.preset);

  final AvatarMeshPreset preset;

  @override
  void paint(Canvas canvas, Size size) {
    final double side = math.min(size.width, size.height);
    final double scale = side / 256.0;
    final Offset center = Offset(size.width / 2, size.height / 2);

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: side / 2)),
    );

    canvas.translate(center.dx, center.dy);
    canvas.scale(scale, scale);
    canvas.rotate(preset.rotationDeg * math.pi / 180.0);
    canvas.translate(-128.0, -128.0);

    const Rect fillRect = Rect.fromLTWH(-128, -128, 512, 512);

    // Base fill
    canvas.drawRect(fillRect, Paint()..color = preset.baseColor);

    // 1. mainAura radial gradient (cx=163.84, cy=74.24, r=249.6)
    canvas.drawRect(
      fillRect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: <Color>[
            preset.deepColor,
            preset.midColor,
            preset.auraColor,
            preset.auraColor.withValues(alpha: 0.725),
            preset.auraColor.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.26, 0.56, 0.78, 1.0],
        ).createShader(
          Rect.fromCircle(
            center: const Offset(163.84, 74.24),
            radius: 249.6,
          ),
        ),
    );

    // 2. deepCorner radial gradient (cx=143.36, cy=28.16, r=168.96)
    canvas.drawRect(
      fillRect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: <Color>[
            preset.deepColor,
            preset.deepColor.withValues(alpha: 0.667),
            preset.deepColor.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.50, 1.0],
        ).createShader(
          Rect.fromCircle(
            center: const Offset(143.36, 28.16),
            radius: 168.96,
          ),
        ),
    );

    // 3. lightCorner radial gradient (cx=40.96, cy=220.16, r=134.4)
    canvas.drawRect(
      fillRect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: <Color>[
            preset.lightCornerColor.withValues(alpha: 0.784),
            preset.lightCornerColor.withValues(alpha: 0.314),
            preset.lightCornerColor.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.50, 1.0],
        ).createShader(
          Rect.fromCircle(
            center: const Offset(40.96, 220.16),
            radius: 134.4,
          ),
        ),
    );

    canvas.restore();

    // Bordo sottile bianco 20% come negli SVG originali
    canvas.drawCircle(
      center,
      (side / 2) - (2.56 * scale),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5.12 * scale
        ..color = Colors.white.withValues(alpha: 0.20),
    );
  }

  @override
  bool shouldRepaint(covariant _AvatarMeshPainter oldDelegate) =>
      oldDelegate.preset.id != preset.id;
}
