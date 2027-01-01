import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/native_calendar_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../l10n/app_localizations.dart';

/// Today's events, from the app and from the calendars of the phone.
class TodayAgendaCard extends StatelessWidget {
  const TodayAgendaCard({
    super.key,
    required this.settings,
    required this.finance,
    required this.now,
    required this.onOpenCalendar,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime now;
  final VoidCallback onOpenCalendar;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    final List<CalendarEvent> todayEvents = finance.eventsOnDate(now);
    return AnimatedBuilder(
      animation: DeviceCalendarStore.instance,
      builder: (BuildContext _, Widget? _) {
        final List<DeviceCalendarEvent> todayNative = DeviceCalendarStore
            .instance
            .eventsOnDate(
              now,
              syncEnabled: settings.calendarSyncEnabled,
              selectedCalendarIds: settings.selectedCalendarIds,
            );
        final Set<String> nativeIds = todayNative
            .map((DeviceCalendarEvent e) => e.eventId)
            .toSet();
        final List<CalendarEvent> filteredLocal = todayEvents
            .where(
              (CalendarEvent e) =>
                  e.externalEventId == null ||
                  !nativeIds.contains(e.externalEventId),
            )
            .toList();
        final bool empty = filteredLocal.isEmpty && todayNative.isEmpty;

        return AppleGroupedCard(
          tintSoft: empty,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: empty &&
                  (DeviceCalendarStore.instance.isFirstSync ||
                      finance.isAwaitingData)
              ? const SkeletonRow()
              : empty
              ? Row(
                  children: <Widget>[
                    Icon(
                      PixiiIcons.calendar,
                      size: 17,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.homeNoEventsToday,
                        style: TextStyle(
                          fontSize: 14,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  children: <Widget>[
                    ...List<Widget>.generate(todayNative.length, (int i) {
                      final DeviceCalendarEvent nev = todayNative[i];
                      final bool hasMore =
                          i < todayNative.length - 1 ||
                          filteredLocal.isNotEmpty;
                      return Padding(
                        padding: EdgeInsets.only(bottom: hasMore ? 12 : 0),
                        child: InkWell(
                          onTap: onOpenCalendar,
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 10,
                                height: 10,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4.5,
                                ),
                                decoration: BoxDecoration(
                                  color: nev.calendarColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  nev.title,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w500,
                                    color: scheme.onSurface,
                                  ),
                                ),
                              ),
                              if (nev.timeLabel.isNotEmpty)
                                Text(
                                  nev.timeLabel,
                                  style: TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 11.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }),
                    ...List<Widget>.generate(filteredLocal.length, (int i) {
                      final CalendarEvent ev = filteredLocal[i];
                      // The name of a list is a heading, never ticked.
                      final bool done = ev.items.isEmpty && ev.completed;
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: i == filteredLocal.length - 1 ? 0 : 12,
                        ),
                        child: InkWell(
                          // Items are ticked one by one in Calendar.
                          onTap: () => ev.items.isEmpty
                              ? finance.toggleEvent(ev.id)
                              : onOpenCalendar(),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                ev.items.isNotEmpty
                                    ? PixiiIcons.checklist
                                    : done
                                    ? PixiiIcons.checkCircle
                                    : PixiiIcons.circle,
                                size: 19,
                                color: done
                                    ? scheme.onSurface
                                    : scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  ev.title,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w500,
                                    decoration: done
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: done
                                        ? scheme.onSurfaceVariant
                                        : scheme.onSurface,
                                  ),
                                ),
                              ),
                              if (ev.items.isNotEmpty ||
                                  ev.timeLabel.isNotEmpty)
                                Text(
                                  ev.items.isNotEmpty
                                      ? ev.progressLabel
                                      : ev.timeLabel,
                                  style: TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 11.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
        );
      },
    );
  }
}
