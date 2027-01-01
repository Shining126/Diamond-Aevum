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

class OcrTextLine {
  const OcrTextLine({
    required this.text,
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  final String text;
  final double left;
  final double top;
  final double right;
  final double bottom;

  double get height => (bottom - top).abs();
  double get centerY => (top + bottom) / 2.0;
}

class NativeOcrPayload {
  const NativeOcrPayload({
    required this.engine,
    required this.rawText,
    required this.lines,
  });

  final String engine;
  final String rawText;
  final List<OcrTextLine> lines;
}

/// Native platform bridge for file export (iOS Share Sheet / Android SAF),
/// file import (`.csv` / `.xlsx`), photo gallery selection, camera capture,
/// offline on-device OCR, and application directory resolution.
class NativeFileService {
  NativeFileService._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/files');
  static int _activeFlows = 0;

  /// `true` while an external native UI flow (camera, gallery, document picker,
  /// or share sheet) is active so immediate app-lock does not trigger upon return.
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

  /// `16`; null on the other systems.
  static Future<String?> getAndroidVersion() async {
    try {
      return await _channel.invokeMethod<String>('getAndroidVersion');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<String?> getAppCacheDir() async {
    try {
      return await _channel.invokeMethod<String>('getAppCacheDir');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Opens an external HTTPS URL in the system browser after validating the scheme.
  static Future<bool> openExternalUrl(String url) async {
    final Uri? parsed = Uri.tryParse(url.trim());
    if (parsed == null ||
        parsed.scheme.toLowerCase() != 'https' ||
        parsed.host.isEmpty) {
      AppLogger.instance.warn('FILES', 'Rejected non-HTTPS external URL');
      return false;
    }
    try {
      return await _channel.invokeMethod<bool>(
            'openExternalUrl',
            <String, Object>{'url': parsed.toString()},
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Opens the phone's mail app with a message to [address]; false without one.
  static Future<bool> writeEmail(String address, String subject) async {
    try {
      return await _channel.invokeMethod<bool>(
            'writeEmail',
            <String, Object>{'address': address, 'subject': subject},
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Normalizes EXIF orientation, resizes proportionally up to 2048px without cropping,
  /// and compresses a receipt photo as JPEG (88% quality, max 18 MB) natively.
  static Future<Uint8List?> prepareReceiptImage(String path) async {
    try {
      return await _channel.invokeMethod<Uint8List>(
        'prepareReceiptImage',
        <String, Object>{'path': path},
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Runs 100% offline native OS text recognition (Android ML Kit / Apple Vision)
  /// with optional thermal-receipt legibility enhancement.
  static Future<NativeOcrPayload?> recognizeReceiptOcr(
    String path, {
    bool enhance = true,
  }) async {
    try {
      final Map<Object?, Object?>? raw =
          await _channel.invokeMapMethod<Object?, Object?>(
        'recognizeReceiptOcr',
        <String, Object>{
          'path': path,
          'enhance': enhance,
        },
      );
      if (raw == null) return null;
      final String engine = (raw['engine'] as String?) ?? 'native_ocr';
      final String rawText = (raw['rawText'] as String?) ?? '';
      final List<Object?> rawLines =
          (raw['lines'] as List<Object?>?) ?? const <Object?>[];
      final List<OcrTextLine> lines = <OcrTextLine>[];
      for (final Object? entry in rawLines) {
        if (entry is! Map<Object?, Object?>) continue;
        final String text = (entry['text'] as String?)?.trim() ?? '';
        if (text.isEmpty) continue;
        lines.add(
          OcrTextLine(
            text: text,
            left: ((entry['left'] as num?) ?? 0).toDouble(),
            top: ((entry['top'] as num?) ?? 0).toDouble(),
            right: ((entry['right'] as num?) ?? 1).toDouble(),
            bottom: ((entry['bottom'] as num?) ?? 0).toDouble(),
          ),
        );
      }
      return NativeOcrPayload(
        engine: engine,
        rawText: rawText,
        lines: lines,
      );
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      AppLogger.instance.error(
        'OCR',
        'recognizeReceiptOcr failed: ${e.code} ${e.message}',
      );
      return null;
    }
  }

  /// Launches the native Android package installer for a downloaded `.apk` file.
  /// Returns `'started'`, `'needs_permission'`, or an error code.
  static Future<String> installApk(String path) async {
    _activeFlows++;
    try {
      AppLogger.instance.info('UPDATES', 'Launching Android APK installer: $path');
      final String? status = await _channel.invokeMethod<String>(
        'installApk',
        <String, Object>{'path': path},
      );
      final String resolved = status ?? 'error';
      AppLogger.instance.info('UPDATES', 'installApk result: $resolved');
      return resolved;
    } on MissingPluginException {
      return 'unsupported';
    } on PlatformException catch (e) {
      AppLogger.instance.error('UPDATES', 'installApk error: ${e.code} ${e.message}');
      return 'error';
    } finally {
      _activeFlows--;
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

  static Future<CameraCaptureResult> takeCameraPhoto({
    bool preferRearCamera = false,
  }) async {
    _activeFlows++;
    try {
      AppLogger.instance.info('CAMERA', 'Launching native camera capture');
      final String? path = await _channel.invokeMethod<String>(
        'takeCameraPhoto',
        <String, Object>{'preferRearCamera': preferRearCamera},
      );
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
