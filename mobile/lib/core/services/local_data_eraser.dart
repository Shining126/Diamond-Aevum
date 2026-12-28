import 'dart:io';

import 'package:flutter/foundation.dart';

import '../state/app_settings_controller.dart';
import '../state/finance_controller.dart';
import 'app_logger.dart';
import 'native_file_service.dart';
import 'receipt_scan_coordinator.dart';

/// Permanently removes everything Diamond-Aevum stores on this device.
///
/// Exported files and events in the device's own calendars are left untouched.
class LocalDataEraser {
  LocalDataEraser._();

  static const List<String> _ownedPrefixes = <String>[
    'diamond_aevum_avatar_',
    'diamond_aevum_picked_',
    'diamond_aevum_camera_',
    'picked_avatar_',
  ];
  static const Set<String> _ownedCacheDirs = <String>{
    'camera_photos',
    'updates',
  };

  static Future<void> eraseAll({
    required AppSettingsController settings,
    required FinanceController finance,
  }) async {
    ReceiptScanCoordinator.instance.clearPendingReview();
    for (final String? path in <String?>[
      await NativeFileService.getAppDocumentsDir(),
      await NativeFileService.getAppCacheDir(),
      if (!kIsWeb && Platform.isIOS) Directory.systemTemp.path,
    ]) {
      if (path != null && path.isNotEmpty) {
        await deleteOwnedFiles(Directory(path));
      }
    }
    await finance.eraseAllData();
    // Last: clearing the settings sends the app back to the setup wizard.
    await settings.eraseAllData();
    await AppLogger.instance.clear();
  }

  /// Deletes only files and cache folders created by the app inside [dir].
  @visibleForTesting
  static Future<void> deleteOwnedFiles(Directory dir) async {
    if (!await dir.exists()) return;
    await for (final FileSystemEntity entity in dir.list(followLinks: false)) {
      final String name = entity.uri.pathSegments
          .lastWhere((String s) => s.isNotEmpty, orElse: () => '');
      final bool owned = entity is Directory
          ? _ownedCacheDirs.contains(name)
          : _ownedPrefixes.any(name.startsWith);
      if (!owned) continue;
      try {
        await entity.delete(recursive: true);
      } on FileSystemException {
        AppLogger.instance.warn('PRIVACY', 'Could not delete $name');
      }
    }
  }
}
