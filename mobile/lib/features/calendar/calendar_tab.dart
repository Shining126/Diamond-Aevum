import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/services/native_calendar_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/adaptive_date_picker.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';
import '../finance/widgets/transaction_editor_sheet.dart';

/// Sezione **Calendario** (ex Attività):
/// - Griglia mensile pulita in stile Apple Calendar
/// - Indicatore ambra sul giorno dello stipendio di ogni mese
/// - Pallini su giorni con eventi o movimenti finanziari
/// - CRUD completo per gli impegni del giorno + vista movimenti della data selezionata
class CalendarTab extends StatefulWidget {
  const CalendarTab({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  late DateTime _visibleMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final DateTime now = PaydayCycle.dateOnly(DateTime.now());
    _selectedDate = now;
    _visibleMonth = DateTime(now.year, now.month, 1);
  }

  void _shiftMonth(int delta) {
    HapticFeedback.selectionClick();
    final DateTime next =
        DateTime(_visibleMonth.year, _visibleMonth.month + delta, 1);
    setState(() {
      _visibleMonth = next;
    });
    if (widget.settings.calendarSyncEnabled &&
        DeviceCalendarStore.instance.hasPermission) {
      DeviceCalendarStore.instance.refresh(
        syncEnabled: true,
        selectedCalendarIds: widget.settings.selectedCalendarIds,
        anchorMonth: next,
      );
    }
  }

  TimeOfDay? _parseTimeLabel(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final RegExpMatch? m =
        RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(raw.trim());
    if (m == null) return null;
    final int? h = int.tryParse(m.group(1)!);
    final int? min = int.tryParse(m.group(2)!);
    if (h == null || min == null || h < 0 || h > 23 || min < 0 || min > 59) {
      return null;
    }
    return TimeOfDay(hour: h, minute: min);
  }

  String _formatTimeOfDay(TimeOfDay t) {
    final String hh = t.hour.toString().padLeft(2, '0');
    final String mm = t.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  String? _resolveTargetWriteCalendarId() {
    final DeviceCalendarStore store = DeviceCalendarStore.instance;
    if (!widget.settings.calendarSyncEnabled ||
        !widget.settings.calendarTwoWaySync ||
        !store.hasPermission) {
      return null;
    }
    final List<DeviceCalendar> writable = store.writableCalendars;
    if (writable.isEmpty) return null;
    final String? saved = widget.settings.defaultWriteCalendarId;
    if (saved != null && writable.any((DeviceCalendar c) => c.id == saved)) {
      return saved;
    }
    final DeviceCalendar primary = writable.firstWhere(
      (DeviceCalendar c) => c.isPrimary,
      orElse: () => writable.first,
    );
    return primary.id;
  }

  Future<void> _openEventEditor({
    CalendarEvent? existing,
    DeviceCalendarEvent? existingNative,
  }) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextEditingController titleCtrl = TextEditingController(
      text: existing?.title ?? existingNative?.title ?? '',
    );
    DateTime eventDate = PaydayCycle.dateOnly(
      existing?.date ?? existingNative?.dateOnly ?? _selectedDate,
    );
    TimeOfDay? eventTime = _parseTimeLabel(
      existing?.timeLabel ?? existingNative?.timeLabel,
    );
    final bool isEditing = existing != null || existingNative != null;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
        final String localeName =
            Localizations.localeOf(sheetCtx).toLanguageTag();

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 4,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    EditorialEyebrow(
                      existingNative != null &&
                              existingNative.calendarName.isNotEmpty
                          ? existingNative.calendarName
                          : l10n.calendarTitle,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      !isEditing
                          ? l10n.calendarAddEvent
                          : l10n.calendarEditEvent,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.calendarEventTitle,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: titleCtrl,
                      autofocus: !isEditing,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: l10n.calendarEventTitleHint,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Giorno (ruota nativa iOS / calendario Android) & Orario validato HH:mm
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
                            trailingText:
                                DateFormat.yMMMd(localeName).format(eventDate),
                            showDivider: true,
                            onTap: () async {
                              FocusScope.of(ctx).unfocus();
                              final DateTime? picked =
                                  await showAdaptiveDatePicker(
                                context: ctx,
                                initialDate: eventDate,
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) {
                                setLocal(
                                  () => eventDate = PaydayCycle.dateOnly(picked),
                                );
                              }
                            },
                          ),
                          AppleListRow(
                            icon: PixiiIcons.clock,
                            iconColor: scheme.onSurface,
                            useMonochromeIcon: true,
                            title:
                                '${l10n.calendarEventTime} (${l10n.commonOptional})',
                            trailingText: eventTime != null
                                ? _formatTimeOfDay(eventTime!)
                                : '--:--',
                            trailing: eventTime != null
                                ? GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      setLocal(() => eventTime = null);
                                    },
                                    child: Icon(
                                      PixiiIcons.close,
                                      size: 16,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  )
                                : null,
                            onTap: () async {
                              FocusScope.of(ctx).unfocus();
                              final TimeOfDay? picked =
                                  await showAdaptiveTimePicker(
                                context: ctx,
                                initialTime: eventTime ?? TimeOfDay.now(),
                              );
                              if (picked != null) {
                                setLocal(() => eventTime = picked);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
                        final String title = titleCtrl.text.trim();
                        if (title.isEmpty) return;
                        HapticFeedback.mediumImpact();
                        final String formattedTime = eventTime != null
                            ? _formatTimeOfDay(eventTime!)
                            : '';

                        if (existingNative != null) {
                          await NativeCalendarService.updateEvent(
                            eventId: existingNative.eventId,
                            title: title,
                            date: eventDate,
                            timeLabel: formattedTime,
                          );
                          await DeviceCalendarStore.instance.refresh(
                            syncEnabled: widget.settings.calendarSyncEnabled,
                            selectedCalendarIds:
                                widget.settings.selectedCalendarIds,
                            anchorMonth: eventDate,
                          );
                        } else if (existing == null) {
                          final String? writeCalId =
                              _resolveTargetWriteCalendarId();
                          String? createdNativeId;
                          if (writeCalId != null) {
                            createdNativeId =
                                await NativeCalendarService.createEvent(
                              calendarId: writeCalId,
                              title: title,
                              date: eventDate,
                              timeLabel: formattedTime,
                            );
                            if (createdNativeId != null) {
                              await DeviceCalendarStore.instance.refresh(
                                syncEnabled: true,
                                selectedCalendarIds:
                                    widget.settings.selectedCalendarIds,
                                anchorMonth: eventDate,
                              );
                            }
                          }
                          if (createdNativeId == null) {
                            await widget.finance.addEvent(
                              title: title,
                              date: eventDate,
                              timeLabel: formattedTime,
                            );
                          }
                        } else {
                          if (existing.externalEventId != null) {
                            await NativeCalendarService.updateEvent(
                              eventId: existing.externalEventId!,
                              title: title,
                              date: eventDate,
                              timeLabel: formattedTime,
                            );
                          }
                          await widget.finance.updateEvent(
                            existing.copyWith(
                              title: title,
                              date: eventDate,
                              timeLabel: formattedTime,
                            ),
                          );
                        }
                        if (mounted) {
                          setState(() {
                            _selectedDate = eventDate;
                            _visibleMonth = DateTime(
                              eventDate.year,
                              eventDate.month,
                              1,
                            );
                          });
                        }
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      },
                      child: Text(l10n.commonSave),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: DeviceCalendarStore.instance,
      builder: (BuildContext context, Widget? _) => _buildCalendarBody(context),
    );
  }

  Widget _buildCalendarBody(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String currency = widget.settings.currencySymbol;

    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    final int daysInMonth =
        DateTime(_visibleMonth.year, _visibleMonth.month + 1, 0).day;
    final int leadingBlanks = (_visibleMonth.weekday - 1) % 7; // Lunedì = 0
    final int totalCells = ((leadingBlanks + daysInMonth + 6) ~/ 7) * 7;

    final PaydayCycle cycleRef =
        PaydayCycle.forDate(_selectedDate, widget.settings.paydayDay);
    final bool isSelectedPayday = cycleRef.isPaydayDate(_selectedDate);
    final List<DeviceCalendarEvent> dayNativeEvents =
        DeviceCalendarStore.instance.eventsOnDate(
      _selectedDate,
      syncEnabled: widget.settings.calendarSyncEnabled,
      selectedCalendarIds: widget.settings.selectedCalendarIds,
    );
    final Set<String> nativeIdsOnDay =
        dayNativeEvents.map((DeviceCalendarEvent e) => e.eventId).toSet();
    final List<CalendarEvent> dayEvents = widget.finance
        .eventsOnDate(_selectedDate)
        .where((CalendarEvent e) =>
            e.externalEventId == null ||
            !nativeIdsOnDay.contains(e.externalEventId))
        .toList();
    final List<FinanceTransaction> dayTx =
        widget.finance.transactionsOnDate(_selectedDate);

    // Intestazioni giorni settimana localizzate (Lun -> Dom)
    final DateTime mondaySample = DateTime(2026, 1, 5);
    final List<String> weekdayLabels = List<String>.generate(
      7,
      (int i) => DateFormat.E(localeName)
          .format(mondaySample.add(Duration(days: i)))
          .substring(0, 2)
          .toUpperCase(),
    );

    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
      children: <Widget>[
        EditorialEyebrow(DateFormat.yMMMM(localeName).format(_visibleMonth)),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.calendarTitle,
                style: textTheme.headlineMedium?.copyWith(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.9,
                ),
              ),
            ),
            SoftPillButton(
              label: l10n.homeQuickAddEvent,
              icon: PixiiIcons.add,
              filledDark: true,
              onTap: () => _openEventEditor(),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Griglia mensile Apple Calendar
        AppleGroupedCard(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  IconButton(
                    onPressed: () => _shiftMonth(-1),
                    icon: Icon(PixiiIcons.chevronLeft, size: 18),
                  ),
                  Expanded(
                    child: Text(
                      DateFormat.yMMMM(localeName).format(_visibleMonth),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _shiftMonth(1),
                    icon: Icon(PixiiIcons.chevronRight, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: weekdayLabels
                    .map(
                      (String label) => Expanded(
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 8),
              // Griglia statica a righe da 7 giorni: evita l'ereditarietà di
              // MediaQuery.padding del GridView (che allargava la card su iOS).
              Column(
                mainAxisSize: MainAxisSize.min,
                children: List<Widget>.generate(totalCells ~/ 7, (int row) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: row == (totalCells ~/ 7) - 1 ? 0 : 4,
                    ),
                    child: Row(
                      children: List<Widget>.generate(7, (int col) {
                        final int index = row * 7 + col;
                        final int dayNumber = index - leadingBlanks + 1;
                        if (dayNumber < 1 || dayNumber > daysInMonth) {
                          return const Expanded(child: SizedBox(height: 46));
                        }

                        final DateTime cellDate = DateTime(
                          _visibleMonth.year,
                          _visibleMonth.month,
                          dayNumber,
                        );
                        final bool isSelected = cellDate == _selectedDate;
                        final bool isToday = cellDate == today;
                        final bool isPayday = cycleRef.isPaydayDate(cellDate);
                        final List<DeviceCalendarEvent> cellNative =
                            DeviceCalendarStore.instance.eventsOnDate(
                          cellDate,
                          syncEnabled: widget.settings.calendarSyncEnabled,
                          selectedCalendarIds:
                              widget.settings.selectedCalendarIds,
                        );
                        final bool hasEvents =
                            widget.finance.eventsOnDate(cellDate).isNotEmpty ||
                                cellNative.isNotEmpty;
                        final Color eventDotColor = cellNative.isNotEmpty
                            ? cellNative.first.calendarColor
                            : scheme.primary;
                        final bool hasTx = widget.finance
                            .transactionsOnDate(cellDate)
                            .isNotEmpty;

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: GestureDetector(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                setState(() => _selectedDate = cellDate);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 160),
                                height: 46,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? scheme.onSurface
                                      : isToday
                                          ? scheme.surfaceContainerHigh
                                          : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Text(
                                      '$dayNumber',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: isSelected || isToday
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? scheme.surface
                                            : scheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        if (isPayday)
                                          Container(
                                            width: 5,
                                            height: 5,
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? scheme.onPrimary
                                                  : AppTheme.paydayAmber,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        if (hasEvents)
                                          Container(
                                            width: 5,
                                            height: 5,
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? scheme.onPrimary
                                                  : eventDotColor,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        if (hasTx)
                                          Container(
                                            width: 5,
                                            height: 5,
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? scheme.onPrimary
                                                  : incomeCol,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),

        if (isSelectedPayday) ...<Widget>[
          const SizedBox(height: 12),
          AppleGroupedCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: <Widget>[
                Icon(PixiiIcons.payday, color: AppTheme.paydayAmber, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${l10n.calendarPaydayMarker} · ${DateFormat.yMMMd(localeName).format(_selectedDate)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.paydayAmber,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        // Impegni del giorno selezionato (locali + calendari sincronizzati del dispositivo)
        AppleSectionHeader(
          title:
              '${l10n.calendarEventsForDay} · ${DateFormat('d MMM', localeName).format(_selectedDate)}',
        ),
        if (dayEvents.isEmpty && dayNativeEvents.isEmpty)
          AppleGroupedCard(
            tintSoft: true,
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.calendarNoEventsDay,
              style: TextStyle(
                fontSize: 14,
                color: scheme.onSurfaceVariant,
              ),
            ),
          )
        else
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                ...List<Widget>.generate(dayNativeEvents.length, (int i) {
                  final DeviceCalendarEvent nev = dayNativeEvents[i];
                  final bool hasMore =
                      i < dayNativeEvents.length - 1 || dayEvents.isNotEmpty;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 11,
                              height: 11,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                color: nev.calendarColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    nev.title,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    <String>[
                                      if (nev.timeLabel.isNotEmpty)
                                        nev.timeLabel,
                                      if (nev.calendarName.isNotEmpty)
                                        nev.calendarName,
                                    ].join(' · '),
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (nev.isWritable) ...<Widget>[
                              IconButton(
                                onPressed: () =>
                                    _openEventEditor(existingNative: nev),
                                visualDensity: VisualDensity.compact,
                                icon: Icon(
                                  PixiiIcons.edit,
                                  size: 17,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  HapticFeedback.mediumImpact();
                                  await NativeCalendarService.deleteEvent(
                                    nev.eventId,
                                  );
                                  await DeviceCalendarStore.instance.refresh(
                                    syncEnabled:
                                        widget.settings.calendarSyncEnabled,
                                    selectedCalendarIds:
                                        widget.settings.selectedCalendarIds,
                                    anchorMonth: _visibleMonth,
                                  );
                                },
                                visualDensity: VisualDensity.compact,
                                icon: Icon(
                                  PixiiIcons.delete,
                                  size: 17,
                                  color: expenseCol,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (hasMore)
                        Padding(
                          padding: const EdgeInsets.only(left: 48),
                          child: Divider(
                            height: 0.6,
                            thickness: 0.6,
                            color: scheme.outlineVariant,
                          ),
                        ),
                    ],
                  );
                }),
                ...List<Widget>.generate(dayEvents.length, (int i) {
                  final CalendarEvent ev = dayEvents[i];
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      InkWell(
                        onTap: () => widget.finance.toggleEvent(ev.id),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                ev.completed
                                    ? PixiiIcons.checkCircle
                                    : PixiiIcons.circle,
                                size: 21,
                                color: ev.completed
                                    ? scheme.primary
                                    : scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      ev.title,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        decoration: ev.completed
                                            ? TextDecoration.lineThrough
                                            : null,
                                        color: ev.completed
                                            ? scheme.onSurfaceVariant
                                            : scheme.onSurface,
                                      ),
                                    ),
                                    if (ev.timeLabel.isNotEmpty)
                                      Text(
                                        ev.timeLabel,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: scheme.onSurfaceVariant,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => _openEventEditor(existing: ev),
                                visualDensity: VisualDensity.compact,
                                icon: Icon(
                                  PixiiIcons.edit,
                                  size: 17,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  if (ev.externalEventId != null) {
                                    await NativeCalendarService.deleteEvent(
                                      ev.externalEventId!,
                                    );
                                  }
                                  await widget.finance.deleteEvent(ev.id);
                                },
                                visualDensity: VisualDensity.compact,
                                icon: Icon(
                                  PixiiIcons.delete,
                                  size: 17,
                                  color: expenseCol,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (i < dayEvents.length - 1)
                        Padding(
                          padding: const EdgeInsets.only(left: 48),
                          child: Divider(
                            height: 0.6,
                            thickness: 0.6,
                            color: scheme.outlineVariant,
                          ),
                        ),
                    ],
                  );
                }),
              ],
            ),
          ),

        // Movimenti finanziari registrati nella data selezionata
        if (dayTx.isNotEmpty) ...<Widget>[
          AppleSectionHeader(title: l10n.calendarMovementsForDay),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: List<Widget>.generate(dayTx.length, (int i) {
                final FinanceTransaction tx = dayTx[i];
                final FinanceCategory? cat =
                    widget.finance.categoryById(tx.categoryId);
                final String catLabel =
                    cat?.localizedName(l10n) ?? l10n.commonCategory;
                final bool isIncome = tx.kind == TransactionKind.income;
                return AppleListRow(
                  icon: PixiiIcons.resolveCategory(cat?.iconKey ?? 'other'),
                  iconColor: cat?.color ?? scheme.primary,
                  title: tx.note.isNotEmpty ? tx.note : catLabel,
                  subtitle: catLabel,
                  trailing: Text(
                    formatPrivateAmount(
                      '${isIncome ? '+' : '−'}${tx.amount.toStringAsFixed(2)} $currency',
                      hidden: widget.settings.amountsHidden,
                      currency: currency,
                    ),
                    style: tabularAmountStyle(
                      TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isIncome ? incomeCol : expenseCol,
                      ),
                    ),
                  ),
                  showDivider: i < dayTx.length - 1,
                  onTap: () => showTransactionEditorSheet(
                    context: context,
                    finance: widget.finance,
                    currencySymbol: currency,
                    existing: tx,
                  ),
                );
              }),
            ),
          ),
        ],
      ],
    );
  }
}
