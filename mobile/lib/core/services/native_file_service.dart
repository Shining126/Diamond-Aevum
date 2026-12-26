import 'package:flutter/services.dart';

import 'app_logger.dart';

class PickedFilePayload {
  const PickedFilePayload({
    required this.name,
    required this.bytes,
  });

  final String name;
  final Uint8List bytes;
}

class CameraCaptureResult {
  const CameraCaptureResult({
    this.path,
    this.errorMessage,
  });

  final String? path;
  final String? errorMessage;

  bool get hasError => errorMessage != null;
}

/// Bridge nativo per Export file (Share Sheet iOS / SAF Android),
/// Import file (.csv / .xlsx), Galleria immagini, Fotocamera e directory app.
class NativeFileService {
  NativeFileService._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/files');
  static int _activeFlows = 0;

  /// `true` mentre è aperta una schermata nativa esterna (fotocamera, galleria,
  /// selettore file o share sheet) così il blocco PIN "Appena uscito" non
  /// interrompe il ritorno all'app.
  static bool get isExternalFlowActive => _activeFlows > 0;

  static Future<String?> getAppDocumentsDir() async {
    try {
      return await _channel.invokeMethod<String>('getAppDocumentsDir');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<bool> exportFile({
    required String fileName,
    required String mimeType,
    required Uint8List bytes,
  }) async {
    _activeFlows++;
    try {
      AppLogger.instance.info(
        'EXPORT',
        'Exporting $fileName ($mimeType, ${bytes.length} bytes)',
      );
      final bool? ok = await _channel.invokeMethod<bool>(
        'exportFile',
        <String, Object>{
          'fileName': fileName,
          'mimeType': mimeType,
          'bytes': bytes,
        },
      );
      final bool result = ok ?? false;
      AppLogger.instance.info('EXPORT', 'Export $fileName -> success=$result');
      return result;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'EXPORT',
        'exportFile failed: ${e.code} ${e.message}',
      );
      return false;
    } finally {
      _activeFlows--;
    }
  }

  static Future<PickedFilePayload?> pickImportFile() async {
    _activeFlows++;
    try {
      final Map<Object?, Object?>? raw =
          await _channel.invokeMapMethod<Object?, Object?>('pickImportFile');
      if (raw == null) return null;
      final String? name = raw['name'] as String?;
      final Uint8List? bytes = raw['bytes'] as Uint8List?;
      if (name == null || bytes == null) return null;
      AppLogger.instance.info(
        'IMPORT',
        'Picked file: $name (${bytes.length} bytes)',
      );
      return PickedFilePayload(name: name, bytes: bytes);
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'IMPORT',
        'pickImportFile failed: ${e.code} ${e.message}',
      );
      return null;
    } finally {
      _activeFlows--;
    }
  }

  static Future<String?> pickGalleryImage() async {
    _activeFlows++;
    try {
      final String? path =
          await _channel.invokeMethod<String>('pickGalleryImage');
      AppLogger.instance.info(
        'GALLERY',
        path != null ? 'Picked gallery image: $path' : 'Gallery pick cancelled',
      );
      return path;
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'GALLERY',
        'pickGalleryImage failed: ${e.code} ${e.message}',
      );
      return null;
    } finally {
      _activeFlows--;
    }
  }

  static Future<CameraCaptureResult> takeCameraPhoto() async {
    _activeFlows++;
    try {
      AppLogger.instance.info('CAMERA', 'Launching native camera capture');
      final String? path =
          await _channel.invokeMethod<String>('takeCameraPhoto');
      AppLogger.instance.info(
        'CAMERA',
        path != null
            ? 'Camera photo saved: $path'
            : 'Camera capture cancelled or empty',
      );
      return CameraCaptureResult(path: path);
    } on MissingPluginException {
      return const CameraCaptureResult(
        errorMessage: 'Camera plugin unavailable',
      );
    } on PlatformException catch (e) {
      final String msg = '${e.code}: ${e.message ?? 'Camera error'}';
      AppLogger.instance.error('CAMERA', 'takeCameraPhoto failed: $msg');
      return CameraCaptureResult(errorMessage: msg);
    } finally {
      _activeFlows--;
    }
  }
}
