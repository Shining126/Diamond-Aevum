import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/payday_cycle.dart';
import 'app_logger.dart';

@immutable
class DeviceCalendar {
  const DeviceCalendar({
    required this.id,
    required this.name,
    required this.accountName,
    required this.colorValue,
    required this.isWritable,
    required this.isPrimary,
  });

  final String id;
  final String name;
  final String accountName;
  final int colorValue;
  final bool isWritable;
  final bool isPrimary;

  Color get color => Color(colorValue);

  factory DeviceCalendar.fromMap(Map<Object?, Object?> raw) {
    return DeviceCalendar(
      id: (raw['id'] as String?) ?? '',
      name: (raw['name'] as String?) ?? 'Calendar',
      accountName: (raw['accountName'] as String?) ?? '',
      colorValue: ((raw['colorValue'] as num?) ?? 0xFF3B82F6).toInt(),
      isWritable: (raw['isWritable'] as bool?) ?? false,
      isPrimary: (raw['isPrimary'] as bool?) ?? false,
    );
  }
}

@immutable
class DeviceCalendarEvent {
  const DeviceCalendarEvent({
    required this.eventId,
    required this.calendarId,
    required this.calendarName,
    required this.calendarColorValue,
    required this.title,
    required this.start,
    required this.end,
    required this.allDay,
    required this.isWritable,
  });

  final String eventId;
  final String calendarId;
  final String calendarName;
  final int calendarColorValue;
  final String title;
  final DateTime start;
  final DateTime end;
  final bool allDay;
  final bool isWritable;

  Color get calendarColor => Color(calendarColorValue);
  DateTime get dateOnly => PaydayCycle.dateOnly(start);

  /// Whole days for all-day events, whatever daylight saving time does.
  Duration get duration {
    final Duration raw = end.difference(start);
    if (!allDay) return raw;
    final int days = (raw.inHours / 24).round();
    return Duration(days: days < 1 ? 1 : days);
  }

  String get timeLabel {
    if (allDay) return '';
    final String hh = start.hour.toString().padLeft(2, '0');
    final String mm = start.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  factory DeviceCalendarEvent.fromMap(Map<Object?, Object?> raw) {
    final bool allDay = (raw['allDay'] as bool?) ?? false;
    final int startMs = ((raw['startMs'] as num?) ?? 0).toInt();
    final int endMs = ((raw['endMs'] as num?) ?? startMs).toInt();
    // On Android, all-day events are stored at UTC midnight: convert cleanly
    // to the intended local calendar date without timezone day shifts.
    final DateTime rawStart = DateTime.fromMillisecondsSinceEpoch(
      startMs,
      isUtc: allDay,
    );
    final DateTime start = allDay
        ? DateTime(rawStart.year, rawStart.month, rawStart.day)
        : rawStart.toLocal();
    final DateTime rawEnd = DateTime.fromMillisecondsSinceEpoch(
      endMs,
      isUtc: allDay,
    );
    final DateTime end = allDay
        ? DateTime(rawEnd.year, rawEnd.month, rawEnd.day)
        : rawEnd.toLocal();

    return DeviceCalendarEvent(
      eventId: (raw['eventId'] as String?) ?? '',
      calendarId: (raw['calendarId'] as String?) ?? '',
      calendarName: (raw['calendarName'] as String?) ?? '',
      calendarColorValue:
          ((raw['calendarColor'] as num?) ?? 0xFF3B82F6).toInt(),
      title: (raw['title'] as String?) ?? '',
      start: start,
      end: end,
      allDay: allDay,
      isWritable: (raw['isWritable'] as bool?) ?? false,
    );
  }
}

/// Native platform bridge for device calendars:
/// - **iOS**: Apple EventKit (`iCloud`, `Google`, `Outlook`, `Exchange`, `CalDAV`)
/// - **Android**: Android CalendarContract (`Google`, `Samsung`, `Outlook`, `DAVx5`)
class NativeCalendarService {
  NativeCalendarService._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/calendar');
  static int _activeRequests = 0;

  static bool get isRequestingPermission => _activeRequests > 0;

  static Future<bool> getPermissionStatus() async {
    try {
      return await _channel.invokeMethod<bool>('getPermissionStatus') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> requestPermission() async {
    _activeRequests++;
    try {
      final bool granted =
          await _channel.invokeMethod<bool>('requestPermission') ?? false;
      AppLogger.instance.info('CALENDAR', 'Permission requested -> $granted');
      return granted;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'requestPermission error: $e');
      return false;
    } finally {
      _activeRequests--;
    }
  }

  static Future<List<DeviceCalendar>> listCalendars() async {
    try {
      final List<Object?>? raw =
          await _channel.invokeListMethod<Object?>('listCalendars');
      if (raw == null) return const <DeviceCalendar>[];
      return raw
          .whereType<Map<Object?, Object?>>()
          .map(DeviceCalendar.fromMap)
          .where((DeviceCalendar c) => c.id.isNotEmpty)
          .toList();
    } on MissingPluginException {
      return const <DeviceCalendar>[];
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'listCalendars error: $e');
      return const <DeviceCalendar>[];
    }
  }

  static Future<List<DeviceCalendarEvent>> getEvents({
    required List<String> calendarIds,
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final List<Object?>? raw = await _channel.invokeListMethod<Object?>(
        'getEvents',
        <String, Object>{
          'calendarIds': calendarIds,
          'startMs': start.millisecondsSinceEpoch,
          'endMs': end.millisecondsSinceEpoch,
        },
      );
      if (raw == null) return const <DeviceCalendarEvent>[];
      return raw
          .whereType<Map<Object?, Object?>>()
          .map(DeviceCalendarEvent.fromMap)
          .where((DeviceCalendarEvent e) => e.title.isNotEmpty)
          .toList();
    } on MissingPluginException {
      return const <DeviceCalendarEvent>[];
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'getEvents error: $e');
      return const <DeviceCalendarEvent>[];
    }
  }

  static ({int startMs, int endMs, bool allDay}) _computeTimeBounds({
    required DateTime date,
    required String timeLabel,
    Duration? duration,
  }) {
    final DateTime d = PaydayCycle.dateOnly(date);
    final RegExpMatch? m =
        RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(timeLabel.trim());
    if (m != null) {
      final int hh = int.parse(m.group(1)!).clamp(0, 23);
      final int mm = int.parse(m.group(2)!).clamp(0, 59);
      final DateTime start = DateTime(d.year, d.month, d.day, hh, mm);
      final DateTime end = start.add(duration ?? const Duration(hours: 1));
      return (
        startMs: start.millisecondsSinceEpoch,
        endMs: end.millisecondsSinceEpoch,
        allDay: false,
      );
    }
    final DateTime startUtc = DateTime.utc(d.year, d.month, d.day);
    final DateTime endUtc = startUtc.add(duration ?? const Duration(days: 1));
    return (
      startMs: startUtc.millisecondsSinceEpoch,
      endMs: endUtc.millisecondsSinceEpoch,
      allDay: true,
    );
  }

  /// Creates an event in the phone's own calendar and returns its id.
  /// [reminderMinutes] is how long before the start the phone alerts.
  static Future<String?> createEvent({
    required String calendarId,
    required String title,
    required DateTime date,
    String timeLabel = '',
    int? reminderMinutes,
    String notes = '',
  }) async {
    try {
      final ({int startMs, int endMs, bool allDay}) bounds =
          _computeTimeBounds(date: date, timeLabel: timeLabel);
      return await _channel.invokeMethod<String>(
        'createEvent',
        <String, Object>{
          'calendarId': calendarId,
          'title': title.trim(),
          'startMs': bounds.startMs,
          'endMs': bounds.endMs,
          'allDay': bounds.allDay,
          'reminderMinutes': ?reminderMinutes,
          if (notes.isNotEmpty) 'notes': notes,
        },
      );
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'createEvent error: $e');
      return null;
    }
  }

  /// [duration] keeps the original length; without it the event lasts one hour,
  /// or the whole day when it has no time.
  static Future<bool> updateEvent({
    required String eventId,
    required String title,
    required DateTime date,
    String timeLabel = '',
    Duration? duration,
  }) async {
    try {
      final ({int startMs, int endMs, bool allDay}) bounds = _computeTimeBounds(
        date: date,
        timeLabel: timeLabel,
        duration: duration,
      );
      return await _channel.invokeMethod<bool>(
            'updateEvent',
            <String, Object>{
              'eventId': eventId,
              'title': title.trim(),
              'startMs': bounds.startMs,
              'endMs': bounds.endMs,
              'allDay': bounds.allDay,
            },
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'updateEvent error: $e');
      return false;
    }
  }

  static Future<bool> deleteEvent(String eventId) async {
    try {
      return await _channel.invokeMethod<bool>(
            'deleteEvent',
            <String, Object>{'eventId': eventId},
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      AppLogger.instance.error('CALENDAR', 'deleteEvent error: $e');
      return false;
    }
  }
}

/// Reactive in-memory cache of device calendars and synchronized calendar events.
class DeviceCalendarStore extends ChangeNotifier {
  DeviceCalendarStore._();

  static final DeviceCalendarStore instance = DeviceCalendarStore._();

  bool _hasPermission = false;
  bool _loading = false;
  bool _firstSync = false;
  List<DeviceCalendar> _calendars = const <DeviceCalendar>[];
  List<DeviceCalendarEvent> _events = const <DeviceCalendarEvent>[];
  DateTime? _lastSyncedAt;

  bool get hasPermission => _hasPermission;
  bool get isLoading => _loading;

  /// The phone's events are on their way and none has ever been read.
  bool get isFirstSync => _firstSync;
  List<DeviceCalendar> get calendars => _calendars;
  List<DeviceCalendar> get writableCalendars =>
      _calendars.where((DeviceCalendar c) => c.isWritable).toList();
  List<DeviceCalendarEvent> get events => _events;
  DateTime? get lastSyncedAt => _lastSyncedAt;

  Future<void> refresh({
    required bool syncEnabled,
    List<String> selectedCalendarIds = const <String>[],
    DateTime? anchorMonth,
  }) async {
    _loading = true;
    _firstSync = syncEnabled && _lastSyncedAt == null;
    notifyListeners();
    try {
      _hasPermission = await NativeCalendarService.getPermissionStatus();
      if (!_hasPermission) {
        _calendars = const <DeviceCalendar>[];
        _events = const <DeviceCalendarEvent>[];
        return;
      }

      _calendars = await NativeCalendarService.listCalendars();
      if (!syncEnabled || _calendars.isEmpty) {
        _events = const <DeviceCalendarEvent>[];
        return;
      }

      final DateTime center = anchorMonth ?? DateTime.now();
      final DateTime start = DateTime(center.year, center.month - 6, 1);
      final DateTime end = DateTime(center.year, center.month + 12, 0, 23, 59);
      final List<String> targetIds = selectedCalendarIds.isNotEmpty
          ? selectedCalendarIds
          : _calendars.map((DeviceCalendar c) => c.id).toList();

      _events = await NativeCalendarService.getEvents(
        calendarIds: targetIds,
        start: start,
        end: end,
      );
      _lastSyncedAt = DateTime.now();
      AppLogger.instance.info(
        'CALENDAR',
        'Synced ${_calendars.length} calendars, ${_events.length} events',
      );
    } finally {
      _loading = false;
      _firstSync = false;
      notifyListeners();
    }
  }

  List<DeviceCalendarEvent> eventsOnDate(
    DateTime date, {
    required bool syncEnabled,
    List<String> selectedCalendarIds = const <String>[],
  }) {
    if (!syncEnabled || !_hasPermission || _events.isEmpty) {
      return const <DeviceCalendarEvent>[];
    }
    final DateTime d = PaydayCycle.dateOnly(date);
    final Set<String> filter = selectedCalendarIds.toSet();
    return _events.where((DeviceCalendarEvent e) {
      if (filter.isNotEmpty && !filter.contains(e.calendarId)) return false;
      final DateTime ed = e.dateOnly;
      return ed.year == d.year && ed.month == d.month && ed.day == d.day;
    }).toList();
  }
}
