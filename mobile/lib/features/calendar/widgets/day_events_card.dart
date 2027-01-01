import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/native_calendar_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../l10n/app_localizations.dart';
import 'checklist_tile.dart';

/// Events of a day, from the calendars of the phone and from the app.
class DayEventsCard extends StatelessWidget {
  const DayEventsCard({
    super.key,
    required this.settings,
    required this.finance,
    required this.day,
    required this.visibleMonth,
    required this.onEdit,
    required this.onEditNative,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime day;
  final DateTime visibleMonth;
  final ValueChanged<CalendarEvent> onEdit;
  final ValueChanged<DeviceCalendarEvent> onEditNative;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final List<DeviceCalendarEvent> dayNativeEvents = DeviceCalendarStore
        .instance
        .eventsOnDate(
          day,
          syncEnabled: settings.calendarSyncEnabled,
          selectedCalendarIds: settings.selectedCalendarIds,
        );
    final Set<String> nativeIdsOnDay = dayNativeEvents
        .map((DeviceCalendarEvent e) => e.eventId)
        .toSet();
    final List<CalendarEvent> dayEvents = finance
        .eventsOnDate(day)
        .where(
          (CalendarEvent e) =>
              e.externalEventId == null ||
              !nativeIdsOnDay.contains(e.externalEventId),
        )
        .toList();
    if (dayEvents.isEmpty && dayNativeEvents.isEmpty) {
      return AppleGroupedCard(
        tintSoft: true,
        padding: const EdgeInsets.all(16),
        child: DeviceCalendarStore.instance.isFirstSync ||
                finance.isAwaitingData
            ? const SkeletonRow()
            : Text(
                l10n.calendarNoEventsDay,
                style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
              ),
      );
    }
    return AppleGroupedCard(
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
                                if (nev.timeLabel.isNotEmpty) nev.timeLabel,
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
                          onPressed: () => onEditNative(nev),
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
                              syncEnabled: settings.calendarSyncEnabled,
                              selectedCalendarIds: settings.selectedCalendarIds,
                              anchorMonth: visibleMonth,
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
                ChecklistTile(
                  event: ev,
                  onToggle: () => finance.toggleEvent(ev.id),
                  onToggleItem: (int item) =>
                      finance.toggleEventItem(ev.id, item),
                  onEdit: () => onEdit(ev),
                  onDelete: () async {
                    if (ev.externalEventId != null) {
                      await NativeCalendarService.deleteEvent(
                        ev.externalEventId!,
                      );
                    }
                    await finance.deleteEvent(ev.id);
                  },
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
    );
  }
}
