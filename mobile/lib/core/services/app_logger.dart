import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'native_file_service.dart';

enum AppLogLevel { info, warn, error }

class AppLogEntry {
  const AppLogEntry({
    required this.timestamp,
    required this.level,
    required this.tag,
    required this.message,
  });

  final DateTime timestamp;
  final AppLogLevel level;
  final String tag;
  final String message;

  String get levelLabel => switch (level) {
        AppLogLevel.info => 'INFO',
        AppLogLevel.warn => 'WARN',
        AppLogLevel.error => 'ERROR',
      };

  String formatLine() {
    final String ts = timestamp.toIso8601String();
    return '[$ts] [$levelLabel] [$tag] $message';
  }

  static AppLogEntry? tryParse(String line) {
    final RegExp reg = RegExp(
      r'^\[([^\]]+)\]\s+\[(INFO|WARN|ERROR)\]\s+\[([^\]]+)\]\s+(.*)$',
    );
    final RegExpMatch? m = reg.firstMatch(line.trim());
    if (m == null) return null;
    final DateTime? ts = DateTime.tryParse(m.group(1) ?? '');
    if (ts == null) return null;
    final AppLogLevel lvl = switch (m.group(2)) {
      'WARN' => AppLogLevel.warn,
      'ERROR' => AppLogLevel.error,
      _ => AppLogLevel.info,
    };
    return AppLogEntry(
      timestamp: ts,
      level: lvl,
      tag: m.group(3) ?? 'APP',
      message: m.group(4) ?? '',
    );
  }
}

/// Logger locale persistente sempre attivo a prescindere dalla Modalità Debug.
/// I log vengono salvati su file locale e diventano consultabili ed esportabili
/// quando l'utente attiva **Modalità Debug** nelle Impostazioni.
class AppLogger extends ChangeNotifier {
  AppLogger._();

  static final AppLogger instance = AppLogger._();

  static const int _maxEntries = 1000;
  static const int _maxFileBytes = 512 * 1024;
  static const String _fileName = 'diamond_aevum.log';

  final List<AppLogEntry> _entries = <AppLogEntry>[];
  File? _logFile;
  bool _initialized = false;
  Future<void> _writeQueue = Future<void>.value();

  List<AppLogEntry> get entries => List<AppLogEntry>.unmodifiable(_entries);
  int get count => _entries.length;
  bool get isInitialized => _initialized;

  Future<void> init({Directory? overrideDir}) async {
    if (_initialized && overrideDir == null) return;
    _initialized = true;
    try {
      Directory? dir = overrideDir;
      if (dir == null && !kIsWeb) {
        final String? docsPath = await NativeFileService.getAppDocumentsDir();
        if (docsPath != null && docsPath.isNotEmpty) {
          dir = Directory(docsPath);
        }
      }
      if (dir != null) {
        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }
        _logFile = File('${dir.path}${Platform.pathSeparator}$_fileName');
        if (await _logFile!.exists()) {
          final List<String> lines = await _logFile!.readAsLines();
          final List<AppLogEntry> loaded = <AppLogEntry>[];
          for (final String line in lines) {
            final AppLogEntry? parsed = AppLogEntry.tryParse(line);
            if (parsed != null) loaded.add(parsed);
          }
          if (loaded.length > _maxEntries) {
            _entries
              ..clear()
              ..addAll(loaded.sublist(loaded.length - _maxEntries));
          } else {
            _entries
              ..clear()
              ..addAll(loaded);
          }
        }
      }
    } catch (_) {
      // Fallback silenzioso in memoria (es. widget test senza plugin nativi)
    }
    notifyListeners();
  }

  void info(String tag, String message) =>
      _append(AppLogLevel.info, tag, message);

  void warn(String tag, String message) =>
      _append(AppLogLevel.warn, tag, message);

  void error(String tag, String message) =>
      _append(AppLogLevel.error, tag, message);

  void _append(AppLogLevel level, String tag, String message) {
    final String cleanMsg = message.replaceAll('\r', ' ').replaceAll('\n', ' | ');
    final AppLogEntry entry = AppLogEntry(
      timestamp: DateTime.now(),
      level: level,
      tag: tag,
      message: cleanMsg,
    );
    _entries.add(entry);
    if (_entries.length > _maxEntries) {
      _entries.removeRange(0, _entries.length - _maxEntries);
    }
    notifyListeners();

    final File? file = _logFile;
    if (file != null) {
      final String line = '${entry.formatLine()}\n';
      _writeQueue = _writeQueue.then((_) async {
        try {
          await file.writeAsString(line, mode: FileMode.append, flush: true);
          final int len = await file.length();
          if (len > _maxFileBytes) {
            final String trimmed =
                '${_entries.map((AppLogEntry e) => e.formatLine()).join('\n')}\n';
            await file.writeAsString(trimmed, mode: FileMode.write, flush: true);
          }
        } catch (_) {}
      });
    }
  }

  Future<void> flush() => _writeQueue;

  Future<void> clear() async {
    _entries.clear();
    notifyListeners();
    final File? file = _logFile;
    if (file != null) {
      _writeQueue = _writeQueue.then((_) async {
        try {
          if (await file.exists()) {
            await file.writeAsString('', mode: FileMode.write, flush: true);
          }
        } catch (_) {}
      });
      await _writeQueue;
    }
    info('LOGS', 'Log buffer cleared by user');
  }

  String exportAsText() {
    final StringBuffer sb = StringBuffer()
      ..writeln('=== Diamond-Aevum Diagnostic Logs ===')
      ..writeln('App Version: v0.1.3 (build 10)')
      ..writeln('Platform: ${defaultTargetPlatform.name}')
      ..writeln('Generated: ${DateTime.now().toIso8601String()}')
      ..writeln('Entries: ${_entries.length}')
      ..writeln('=====================================')
      ..writeln();
    for (final AppLogEntry e in _entries) {
      sb.writeln(e.formatLine());
    }
    return sb.toString();
  }

  Uint8List exportAsBytes() => Uint8List.fromList(utf8.encode(exportAsText()));
}
