import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/avatar_presets.dart';
import '../../core/services/native_file_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/app_localizations.dart';

/// Apre il foglio di scelta Foto Profilo:
/// - Foto reale dalla galleria con **ritaglio quadrato 1:1** (mostrata poi tonda senza iniziali)
/// - 11 sfondi **Mesh** (`mesh-styles`) con iniziali sopra
/// - 35 sfondi **Palette** (`theme-palettes`) con iniziali sopra
Future<void> showAvatarPickerSheet({
  required BuildContext context,
  required AppSettingsController settings,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      return _AvatarPickerSheet(settings: settings);
    },
  );
}

enum _AvatarTab { mesh, palettes }

class _AvatarPickerSheet extends StatefulWidget {
  const _AvatarPickerSheet({required this.settings});

  final AppSettingsController settings;

  @override
  State<_AvatarPickerSheet> createState() => _AvatarPickerSheetState();
}

class _AvatarPickerSheetState extends State<_AvatarPickerSheet> {
  _AvatarTab _tab = _AvatarTab.mesh;
  bool _busy = false;

  Future<void> _cropAndSave(String sourcePath) async {
    final String? croppedPath = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => SquareImageCropScreen(sourceImagePath: sourcePath),
      ),
    );
    if (croppedPath != null && croppedPath.isNotEmpty) {
      await widget.settings.setCustomAvatarImage(croppedPath);
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _pickAndCropFromGallery() async {
    if (_busy) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    String? pickedPath;
    try {
      bool allowed = await NativePermissionsService.getGalleryStatus();
      if (!allowed || !widget.settings.galleryPermissionAsked) {
        allowed = await NativePermissionsService.requestGalleryPermission();
        await widget.settings.saveGalleryPermission(granted: allowed);
      } else if (!widget.settings.galleryPermissionGranted) {
        await widget.settings.saveGalleryPermission(granted: true);
      }

      if (!mounted) return;
      if (!allowed) {
        showAppToast(context, l10n.permissionGalleryDeniedToast);
        return;
      }

      pickedPath = await NativeFileService.pickGalleryImage();
    } finally {
      if (mounted) setState(() => _busy = false);
    }

    if (!mounted || pickedPath == null || pickedPath.isEmpty) return;
    await _cropAndSave(pickedPath);
  }

  Future<void> _takeCameraPhotoAndCrop() async {
    if (_busy) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    CameraCaptureResult? capture;
    try {
      bool allowed = await NativePermissionsService.getCameraStatus();
      if (!allowed || !widget.settings.cameraPermissionAsked) {
        allowed = await NativePermissionsService.requestCameraPermission();
        await widget.settings.saveCameraPermission(granted: allowed);
      } else if (!widget.settings.cameraPermissionGranted) {
        await widget.settings.saveCameraPermission(granted: true);
      }

      if (!mounted) return;
      if (!allowed) {
        showAppToast(context, l10n.permissionCameraDeniedToast);
        return;
      }

      capture = await NativeFileService.takeCameraPhoto();
    } finally {
      if (mounted) setState(() => _busy = false);
    }

    if (!mounted) return;
    if (capture.hasError) {
      showAppToast(context, l10n.avatarCameraErrorToast);
      return;
    }
    final String? photoPath = capture.path;
    if (photoPath == null || photoPath.isEmpty) return;
    await _cropAndSave(photoPath);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<AvatarMeshPreset> activeList = _tab == _AvatarTab.mesh
        ? kAvatarMeshPresets
        : kAvatarPalettePresets;

    return AnimatedBuilder(
      animation: widget.settings,
      builder: (BuildContext context, Widget? _) {
        return FractionallySizedBox(
          heightFactor: 0.84,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    UserAvatar(settings: widget.settings, size: 52),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          EditorialEyebrow(l10n.settingsSectionProfile),
                          const SizedBox(height: 2),
                          Text(
                            l10n.avatarPickerTitle,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.settings.avatarImagePath != null ||
                        widget.settings.avatarPresetId != null)
                      TextButton(
                        onPressed: () async {
                          await widget.settings.clearAvatar();
                        },
                        child: Text(l10n.avatarResetDefault),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Due azioni: Galleria (accesso completo richiesto la prima volta) e Scatta foto
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _busy ? null : _pickAndCropFromGallery,
                        icon: Icon(PixiiIcons.gallery, size: 17),
                        label: Text(
                          l10n.avatarChooseGallery,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : _takeCameraPhotoAndCrop,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 54),
                        ),
                        icon: Icon(PixiiIcons.camera, size: 17),
                        label: Text(
                          l10n.avatarTakePhoto,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Switch Mesh Styles vs Theme Palettes
                AppleSegmentedControl<_AvatarTab>(
                  values: const <_AvatarTab>[
                    _AvatarTab.mesh,
                    _AvatarTab.palettes,
                  ],
                  selected: _tab,
                  labelBuilder: (_AvatarTab t) => t == _AvatarTab.mesh
                      ? l10n.avatarTabMesh
                      : l10n.avatarTabPalettes,
                  onChanged: (_AvatarTab t) => setState(() => _tab = t),
                ),
                const SizedBox(height: 14),

                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.only(bottom: 12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 1,
                    ),
                    itemCount: activeList.length,
                    itemBuilder: (BuildContext _, int index) {
                      final AvatarMeshPreset preset = activeList[index];
                      final bool selected =
                          widget.settings.avatarImagePath == null &&
                              widget.settings.avatarPresetId == preset.id;
                      return GestureDetector(
                        onTap: () async {
                          await widget.settings.setAvatarPreset(preset.id);
                          if (context.mounted) Navigator.of(context).pop();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selected
                                  ? scheme.primary
                                  : Colors.transparent,
                              width: 2.4,
                            ),
                          ),
                          child: AvatarMeshCircle(
                            preset: preset,
                            size: 64,
                            initials: widget.settings.initials,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Schermata nativa di ritaglio **quadrato 1:1** per la foto scelta dalla galleria:
/// l'utente può zoomare e spostare liberamente l'immagine dentro il quadrato 1:1;
/// al salvataggio esporta un PNG quadrato 512×512 nella cartella documenti dell'app
/// che verrà poi visualizzato tondo in tutta l'applicazione.
class SquareImageCropScreen extends StatefulWidget {
  const SquareImageCropScreen({
    super.key,
    required this.sourceImagePath,
  });

  final String sourceImagePath;

  @override
  State<SquareImageCropScreen> createState() => _SquareImageCropScreenState();
}

class _SquareImageCropScreenState extends State<SquareImageCropScreen> {
  final GlobalKey _cropBoundaryKey = GlobalKey();
  bool _saving = false;

  Future<void> _confirmCrop() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final RenderRepaintBoundary? boundary = _cropBoundaryKey.currentContext
          ?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        if (mounted) Navigator.of(context).pop();
        return;
      }
      final double ratio = 512.0 / boundary.size.width;
      final ui.Image image = await boundary.toImage(
        pixelRatio: ratio.clamp(1.5, 4.0),
      );
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (byteData == null) {
        if (mounted) Navigator.of(context).pop();
        return;
      }

      final String? docsDir = await NativeFileService.getAppDocumentsDir();
      final Directory targetDir = docsDir != null
          ? Directory(docsDir)
          : Directory.systemTemp;
      if (!targetDir.existsSync()) {
        targetDir.createSync(recursive: true);
      }
      final File outFile = File(
        '${targetDir.path}${Platform.pathSeparator}diamond_aevum_avatar_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await outFile.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
      if (mounted) Navigator.of(context).pop(outFile.path);
    } catch (_) {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final double cropSide = (MediaQuery.sizeOf(context).width - 48).clamp(220, 360);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              child: Row(
                children: <Widget>[
                  IconButton(
                    onPressed: _saving ? null : () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.avatarCropSquareTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: cropSide,
                      height: cropSide,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.85),
                          width: 2,
                        ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: <Widget>[
                          RepaintBoundary(
                            key: _cropBoundaryKey,
                            child: ClipRect(
                              child: InteractiveViewer(
                                minScale: 1.0,
                                maxScale: 4.0,
                                boundaryMargin: const EdgeInsets.all(140),
                                child: Image.file(
                                  File(widget.sourceImagePath),
                                  width: cropSide,
                                  height: cropSide,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          // Guida circolare leggera per mostrare come apparirà tonda
                          IgnorePointer(
                            child: CustomPaint(
                              painter: _CirclePreviewOverlayPainter(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.avatarCropSquareHint,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saving ? null : _confirmCrop,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  child: _saving
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: scheme.onPrimary,
                          ),
                        )
                      : Text(l10n.commonSave),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CirclePreviewOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Path outside = Path()
      ..addRect(Offset.zero & size)
      ..addOval(Offset.zero & size)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(
      outside,
      Paint()..color = Colors.black.withValues(alpha: 0.42),
    );
    canvas.drawOval(
      (Offset.zero & size).deflate(0.8),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withValues(alpha: 0.55),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
