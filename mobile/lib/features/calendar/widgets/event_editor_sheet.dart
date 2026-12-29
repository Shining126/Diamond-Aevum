import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/native_calendar_service.dart';
import '../../../core/services/native_permissions_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import 'checklist_tile.dart';

/// Creates or edits a calendar entry, which is either a real event in the
/// phone's calendar or a checklist item kept in the app.
/// Returns the day it was saved on, or `null` if nothing was saved.
Future<DateTime?> showEventEditorSheet({
  required BuildContext context,
  required AppSettingsController settings,
  required FinanceController finance,
  required DateTime initialDate,
  CalendarEvent? existing,
  DeviceCalendarEvent? existingNative,
}) {
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext _) => _EventEditorSheet(
      settings: settings,
      finance: finance,
      initialDate: initialDate,
      existing: existing,
      existingNative: existingNative,
    ),
  );
}

enum _SaveError { permission, noCalendar, failed }

class _EventEditorSheet extends StatefulWidget {
  const _EventEditorSheet({
    required this.settings,
    required this.finance,
    required this.initialDate,
    this.existing,
    this.existingNative,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime initialDate;
  final CalendarEvent? existing;
  final DeviceCalendarEvent? existingNative;

  @override
  State<_EventEditorSheet> createState() => _EventEditorSheetState();
}

class _EventEditorSheetState extends State<_EventEditorSheet> {
  /// Minutes before the start. All-day events start at midnight, so 15 hours
  /// before is 9:00 of the previous day.
  static const List<int?> _timedReminders = <int?>[null, 0, 10, 30, 60, 1440];
  static const List<int?> _allDayReminders = <int?>[null, 900];

  final DeviceCalendarStore _store = DeviceCalendarStore.instance;
  late final TextEditingController _title;
  late DateTime _date;
  TimeOfDay? _time;
  late bool _onDevice;
  int? _timedReminder = 30;
  int? _allDayReminder = 900;
  final List<_ItemDraft> _items = <_ItemDraft>[];
  bool _saving = false;
  _SaveError? _error;

  bool get _isEditing =>
      widget.existing != null || widget.existingNative != null;

  /// An entry already in the phone's calendar cannot go back to a checklist.
  bool get _canChoose =>
      widget.existingNative == null && widget.existing?.externalEventId == null;

  bool get _createsDeviceEvent => _canChoose && _onDevice;

  bool get _isChecklist => _canChoose && !_onDevice;

  /// Checklists have no time. Older ones may: it stays until it is removed.
  bool get _showTime =>
      !_isChecklist ||
      (_time != null && (widget.existing?.timeLabel ?? '').isNotEmpty);

  int? get _reminder => _time == null ? _allDayReminder : _timedReminder;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(
      text: widget.existing?.title ?? widget.existingNative?.title ?? '',
    );
    _date = PaydayCycle.dateOnly(
      widget.existing?.date ??
          widget.existingNative?.dateOnly ??
          widget.initialDate,
    );
    _time = _parseTime(
      widget.existing?.timeLabel ?? widget.existingNative?.timeLabel,
    );
    _onDevice = widget.existing == null && widget.settings.newEntryOnDevice;
    for (final ChecklistItem item
        in widget.existing?.items ?? const <ChecklistItem>[]) {
      _items.add(_ItemDraft(item.text, done: item.done));
    }
    if (_items.isEmpty) _items.add(_ItemDraft(''));
  }

  @override
  void dispose() {
    _title.dispose();
    for (final _ItemDraft item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  static TimeOfDay? _parseTime(String? raw) {
    final RegExpMatch? m =
        RegExp(r'^([01]?\d|2[0-3]):([0-5]\d)$').firstMatch(raw?.trim() ?? '');
    return m == null
        ? null
        : TimeOfDay(hour: int.parse(m[1]!), minute: int.parse(m[2]!));
  }

  static String _formatTime(TimeOfDay? t) => t == null
      ? ''
      : '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  List<ChecklistItem> get _filledItems => <ChecklistItem>[
        for (final _ItemDraft item in _items)
          if (item.text.text.trim().isNotEmpty)
            ChecklistItem(item.text.text.trim(), done: item.done),
      ];

  /// Adds an empty line after [index] and moves the cursor there; an empty
  /// line already waiting is used first.
  void _addItemAfter(int index) {
    final int next = index + 1;
    if (next >= _items.length || _items[next].text.text.isNotEmpty) {
      setState(() => _items.insert(next, _ItemDraft('')));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _items[next].focus.requestFocus();
    });
  }

  void _removeItem(int index) {
    HapticFeedback.selectionClick();
    final _ItemDraft removed = _items[index];
    setState(() {
      _items.removeAt(index);
      if (_items.isEmpty) _items.add(_ItemDraft(''));
    });
    // Its text field is still on screen until the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }

  /// Where new events go: the calendar chosen by the user, or the main one.
  DeviceCalendar? get _targetCalendar {
    final List<DeviceCalendar> writable = _store.writableCalendars;
    if (writable.isEmpty) return null;
    return writable.firstWhere(
      (DeviceCalendar c) => c.id == widget.settings.defaultWriteCalendarId,
      orElse: () => writable.firstWhere(
        (DeviceCalendar c) => c.isPrimary,
        orElse: () => writable.first,
      ),
    );
  }

  Future<void> _refreshStore() => _store.refresh(
        syncEnabled: widget.settings.calendarSyncEnabled,
        selectedCalendarIds: widget.settings.selectedCalendarIds,
        anchorMonth: _date,
      );

  Future<void> _save() async {
    if (_saving || _title.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    setState(() {
      _saving = true;
      _error = null;
    });
    final _SaveError? error = await _persist();
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(_date);
      return;
    }
    HapticFeedback.heavyImpact();
    setState(() {
      _saving = false;
      _error = error;
    });
  }

  Future<_SaveError?> _persist() async {
    final String title = _title.text.trim();
    final String time = _showTime ? _formatTime(_time) : '';
    final DeviceCalendarEvent? native = widget.existingNative;
    final CalendarEvent? local = widget.existing;

    if (native != null) {
      final bool ok = await NativeCalendarService.updateEvent(
        eventId: native.eventId,
        title: title,
        date: _date,
        timeLabel: time,
        duration: native.allDay == (_time == null) ? native.duration : null,
      );
      if (!ok) return _SaveError.failed;
      await _refreshStore();
      return null;
    }

    if (_createsDeviceEvent) {
      final _SaveError? error = await _createOnDevice(title, time);
      if (error != null) return error;
      // A checklist item turned into an event would otherwise appear twice.
      if (local != null) await widget.finance.deleteEvent(local.id);
    } else if (local != null) {
      if (local.externalEventId != null) {
        await NativeCalendarService.updateEvent(
          eventId: local.externalEventId!,
          title: title,
          date: _date,
          timeLabel: time,
        );
      }
      await widget.finance.updateEvent(
        local
            .copyWith(title: title, date: _date, timeLabel: time)
            .withItems(_filledItems),
      );
    } else {
      await widget.finance.addEvent(
        title: title,
        date: _date,
        items: _filledItems,
      );
    }
    if (local == null) await widget.settings.setNewEntryOnDevice(_onDevice);
    return null;
  }

  Future<_SaveError?> _createOnDevice(String title, String time) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!await NativeCalendarService.requestPermission()) {
      return _SaveError.permission;
    }
    // Without synchronization the new event would not show up in the app.
    await widget.settings.setCalendarSyncEnabled(true);
    await _refreshStore();
    final DeviceCalendar? calendar = _targetCalendar;
    if (calendar == null) return _SaveError.noCalendar;

    final String? id = await NativeCalendarService.createEvent(
      calendarId: calendar.id,
      title: title,
      date: _date,
      timeLabel: time,
      reminderMinutes: _reminder,
      // Items of a checklist turned into an event, so that they are not lost.
      notes: _filledItems.map((ChecklistItem i) => '• ${i.text}').join('\n'),
    );
    if (id == null) return _SaveError.failed;

    final List<String> visible = widget.settings.selectedCalendarIds;
    if (visible.isNotEmpty && !visible.contains(calendar.id)) {
      await widget.settings
          .setSelectedCalendarIds(<String>[...visible, calendar.id]);
    }
    await _refreshStore();
    if (mounted) {
      showAppToast(
        context,
        l10n.calendarEventSavedToast(calendar.name),
        icon: PixiiIcons.check,
      );
    }
    return null;
  }

  String _reminderLabel(AppLocalizations l10n, int? minutes) =>
      switch (minutes) {
        null => l10n.calendarReminderNone,
        0 => l10n.calendarReminderAtTime,
        900 => l10n.calendarReminderDayBeforeAt9,
        1440 => l10n.calendarReminderDayBefore,
        60 => l10n.calendarReminderHourBefore,
        _ => l10n.calendarReminderMinutesBefore(minutes),
      };

  /// Small list of choices; `null` when closed without choosing.
  Future<int?> _pickIndex(
    String title,
    List<String> labels, {
    required int selected,
    List<Color>? colors,
  }) {
    FocusScope.of(context).unfocus();
    return showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: Theme.of(ctx)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              for (int i = 0; i < labels.length; i++)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                  leading:
                      colors == null ? null : _CalendarDot(color: colors[i]),
                  title: Text(labels[i]),
                  trailing: i == selected
                      ? Icon(
                          PixiiIcons.check,
                          size: 18,
                          color: Theme.of(ctx).colorScheme.primary,
                        )
                      : null,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    Navigator.of(ctx).pop(i);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickReminder(AppLocalizations l10n) async {
    final bool allDay = _time == null;
    final List<int?> options = allDay ? _allDayReminders : _timedReminders;
    final int? index = await _pickIndex(
      l10n.calendarReminderRow,
      <String>[for (final int? m in options) _reminderLabel(l10n, m)],
      selected: options.indexOf(_reminder),
    );
    if (index == null || !mounted) return;
    setState(() {
      if (allDay) {
        _allDayReminder = options[index];
      } else {
        _timedReminder = options[index];
      }
    });
  }

  Future<void> _pickCalendar(AppLocalizations l10n) async {
    final List<DeviceCalendar> writable = _store.writableCalendars;
    final String? targetId = _targetCalendar?.id;
    final int? index = await _pickIndex(
      l10n.calendarTitle,
      <String>[
        for (final DeviceCalendar c in writable)
          c.accountName.isEmpty || c.accountName == c.name
              ? c.name
              : '${c.name} · ${c.accountName}',
      ],
      colors: <Color>[for (final DeviceCalendar c in writable) c.color],
      selected: writable.indexWhere((DeviceCalendar c) => c.id == targetId),
    );
    if (index == null || !mounted) return;
    await widget.settings.setDefaultWriteCalendarId(writable[index].id);
    if (mounted) setState(() {});
  }

  Widget _buildItems(
    AppLocalizations l10n,
    ColorScheme scheme,
    TextTheme textTheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.checklistItemsLabel,
          style: textTheme.labelMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        AppleGroupedCard(
          tintSoft: true,
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: <Widget>[
              for (int i = 0; i < _items.length; i++)
                Row(
                  key: ObjectKey(_items[i]),
                  children: <Widget>[
                    const SizedBox(width: 16),
                    ChecklistCircle(done: _items[i].done, size: 19),
                    Expanded(
                      child: TextField(
                        controller: _items[i].text,
                        focusNode: _items[i].focus,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.next,
                        // Keeps the keyboard open for the next line.
                        onEditingComplete: () {},
                        onSubmitted: (String text) {
                          if (text.trim().isNotEmpty) _addItemAfter(i);
                        },
                        decoration: InputDecoration(
                          hintText: l10n.checklistItemHint(i + 1),
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 13,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.commonDelete,
                      onPressed: () => _removeItem(i),
                      icon: Icon(
                        PixiiIcons.close,
                        size: 14,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    _addItemAfter(_items.length - 1);
                  },
                  icon: Icon(PixiiIcons.add, size: 15),
                  label: Text(l10n.checklistAddItem),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String nativeName = widget.existingNative?.calendarName ?? '';
    final DeviceCalendar? target =
        _createsDeviceEvent && _store.hasPermission ? _targetCalendar : null;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 4,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            EditorialEyebrow(
              nativeName.isNotEmpty ? nativeName : l10n.calendarTitle,
            ),
            const SizedBox(height: 4),
            Text(
              _isChecklist
                  ? (_isEditing
                      ? l10n.checklistEditTitle
                      : l10n.checklistNewTitle)
                  : (_isEditing ? l10n.calendarEditEvent : l10n.calendarAddEvent),
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 16),
            if (_canChoose) ...<Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: _TypeOption(
                      icon: PixiiIcons.calendar,
                      label: l10n.calendarTypeEvent,
                      selected: _onDevice,
                      onTap: () => setState(() {
                        _onDevice = true;
                        _error = null;
                      }),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TypeOption(
                      icon: PixiiIcons.checkCircle,
                      label: l10n.calendarTypeChecklist,
                      selected: !_onDevice,
                      onTap: () => setState(() {
                        _onDevice = false;
                        _error = null;
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _onDevice
                    ? l10n.calendarTypeEventSub
                    : l10n.calendarTypeChecklistSub,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              l10n.calendarEventTitle,
              style: textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _title,
              autofocus: !_isEditing,
              textCapitalization: TextCapitalization.sentences,
              textInputAction:
                  _isChecklist ? TextInputAction.next : TextInputAction.done,
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) {
                if (_isChecklist) _items.first.focus.requestFocus();
              },
              onEditingComplete: _isChecklist
                  ? () {} // Keeps the keyboard open while moving to the items.
                  : null,
              decoration: InputDecoration(
                hintText: _isChecklist
                    ? l10n.checklistTitleHint
                    : l10n.calendarEventTitleHint,
              ),
            ),
            const SizedBox(height: 16),
            if (_isChecklist) ...<Widget>[
              _buildItems(l10n, scheme, textTheme),
              const SizedBox(height: 16),
            ],
            AppleGroupedCard(
              tintSoft: true,
              padding: EdgeInsets.zero,
              child: Column(
                children: <Widget>[
                  AppleListRow(
                    icon: PixiiIcons.calendar,
                    iconColor: scheme.onSurface,
                    useMonochromeIcon: true,
                    title: l10n.commonDate,
                    trailingText: DateFormat.yMMMd(localeName).format(_date),
                    showDivider: _showTime,
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      final DateTime? picked = await showAdaptiveDatePicker(
                        context: context,
                        initialDate: _date,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null && mounted) {
                        setState(() => _date = PaydayCycle.dateOnly(picked));
                      }
                    },
                  ),
                  if (_showTime)
                    AppleListRow(
                    icon: PixiiIcons.clock,
                    iconColor: scheme.onSurface,
                    useMonochromeIcon: true,
                    title: '${l10n.calendarEventTime} (${l10n.commonOptional})',
                    trailingText: _time == null ? '--:--' : _formatTime(_time),
                    trailing: _time == null
                        ? null
                        : GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() => _time = null);
                            },
                            child: Icon(
                              PixiiIcons.close,
                              size: 16,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                    showDivider: _createsDeviceEvent,
                    onTap: _isChecklist ? null : () async {
                      FocusScope.of(context).unfocus();
                      final TimeOfDay? picked = await showAdaptiveTimePicker(
                        context: context,
                        initialTime: _time ?? TimeOfDay.now(),
                      );
                      if (picked != null && mounted) {
                        setState(() => _time = picked);
                      }
                    },
                  ),
                  if (_createsDeviceEvent)
                    AppleListRow(
                      icon: PixiiIcons.bell,
                      iconColor: scheme.onSurface,
                      useMonochromeIcon: true,
                      title: l10n.calendarReminderRow,
                      trailingText: _reminderLabel(l10n, _reminder),
                      showDivider: target != null,
                      onTap: () => _pickReminder(l10n),
                    ),
                  if (target != null)
                    AppleListRow(
                      icon: PixiiIcons.calendar,
                      leadingIcon: _CalendarDot(color: target.color),
                      iconColor: scheme.onSurface,
                      useMonochromeIcon: true,
                      title: l10n.calendarTitle,
                      trailingText: target.name,
                      onTap: _store.writableCalendars.length < 2
                          ? null
                          : () => _pickCalendar(l10n),
                    ),
                ],
              ),
            ),
            if (_error != null) ...<Widget>[
              const SizedBox(height: 14),
              Text(
                switch (_error!) {
                  _SaveError.permission => l10n.calendarErrorPermission,
                  _SaveError.noCalendar => l10n.calendarSyncNoCalendarsFound,
                  _SaveError.failed => l10n.calendarErrorSave,
                },
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: AppTheme.expenseColor(scheme.brightness),
                ),
              ),
              if (_error == _SaveError.permission)
                TextButton(
                  onPressed: NativePermissionsService.openAppSettings,
                  child: Text(l10n.permissionOpenSystemSettings),
                ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed:
                  _saving || _title.text.trim().isEmpty ? null : _save,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
      ),
    );
  }
}

/// One line of the checklist being written.
class _ItemDraft {
  _ItemDraft(String text, {this.done = false})
      : text = TextEditingController(text: text);

  final TextEditingController text;
  final FocusNode focus = FocusNode();
  final bool done;

  void dispose() {
    text.dispose();
    focus.dispose();
  }
}

class _CalendarDot extends StatelessWidget {
  const _CalendarDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
}

class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: selected
                ? scheme.surfaceContainerHighest
                : scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 1.4 : 0.8,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                icon,
                size: 18,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
