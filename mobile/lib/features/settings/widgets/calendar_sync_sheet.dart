import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/native_calendar_service.dart';
import '../../../core/services/native_permissions_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// Modal bottom sheet for **Device Calendar Synchronization**
/// (`EventKit` on iOS: iCloud, Google, Outlook, Exchange, CalDAV;
/// `CalendarContract` on Android: Google, Samsung, Outlook, DAVx5).
Future<void> showCalendarSyncSheet({
  required BuildContext context,
  required AppSettingsController settings,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext _) => _CalendarSyncSheet(settings: settings),
  );
}

class _CalendarSyncSheet extends StatefulWidget {
  const _CalendarSyncSheet({required this.settings});

  final AppSettingsController settings;

  @override
  State<_CalendarSyncSheet> createState() => _CalendarSyncSheetState();
}

class _CalendarSyncSheetState extends State<_CalendarSyncSheet> {
  bool _requesting = false;
  bool _deniedOnce = false;

  @override
  void initState() {
    super.initState();
    DeviceCalendarStore.instance.refresh(
      syncEnabled: widget.settings.calendarSyncEnabled,
      selectedCalendarIds: widget.settings.selectedCalendarIds,
    );
  }

  Future<void> _connectDeviceCalendars() async {
    if (_requesting) return;
    HapticFeedback.mediumImpact();
    setState(() => _requesting = true);
    final bool granted = await NativeCalendarService.requestPermission();
    if (!mounted) return;
    if (granted) {
      await widget.settings.setCalendarSyncEnabled(true);
      await DeviceCalendarStore.instance.refresh(
        syncEnabled: true,
        selectedCalendarIds: widget.settings.selectedCalendarIds,
      );
      // Select the primary writable calendar by default if none has been chosen yet.
      if (widget.settings.defaultWriteCalendarId == null) {
        final List<DeviceCalendar> writable =
            DeviceCalendarStore.instance.writableCalendars;
        if (writable.isNotEmpty) {
          final DeviceCalendar primary = writable.firstWhere(
            (DeviceCalendar c) => c.isPrimary,
            orElse: () => writable.first,
          );
          await widget.settings.setDefaultWriteCalendarId(primary.id);
        }
      }
      if (mounted) {
        final AppLocalizations l10n = AppLocalizations.of(context);
        showAppToast(
          context,
          l10n.calendarSyncConnectedToast,
          icon: PixiiIcons.check,
        );
      }
    } else {
      _deniedOnce = true;
    }
    if (mounted) setState(() => _requesting = false);
  }

  Future<void> _refreshNow() async {
    HapticFeedback.selectionClick();
    await DeviceCalendarStore.instance.refresh(
      syncEnabled: widget.settings.calendarSyncEnabled,
      selectedCalendarIds: widget.settings.selectedCalendarIds,
    );
    if (mounted) {
      final AppLocalizations l10n = AppLocalizations.of(context);
      showAppToast(
        context,
        l10n.calendarSyncRefreshedToast(
          DeviceCalendarStore.instance.events.length,
        ),
        icon: PixiiIcons.check,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        widget.settings,
        DeviceCalendarStore.instance,
      ]),
      builder: (BuildContext context, Widget? _) {
        final DeviceCalendarStore store = DeviceCalendarStore.instance;
        final bool hasPerm = store.hasPermission;
        final bool syncOn = hasPerm && widget.settings.calendarSyncEnabled;
        final List<DeviceCalendar> calendars = store.calendars;
        final List<DeviceCalendar> writable = store.writableCalendars;
        final List<String> allIds =
            calendars.map((DeviceCalendar c) => c.id).toList();
        final Set<String> selectedIds =
            widget.settings.selectedCalendarIds.isEmpty
                ? allIds.toSet()
                : widget.settings.selectedCalendarIds.toSet();
        final String? effectiveWriteId =
            writable.any((DeviceCalendar c) =>
                    c.id == widget.settings.defaultWriteCalendarId)
                ? widget.settings.defaultWriteCalendarId
                : (writable.isNotEmpty ? writable.first.id : null);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            EditorialEyebrow(l10n.settingsSectionCalendar),
                            const SizedBox(height: 4),
                            Text(
                              l10n.settingsCalendarSyncRow,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (syncOn)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.incomeColor(scheme.brightness)
                                .withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            l10n.settingsNotificationsOn,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.incomeColor(scheme.brightness),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsCalendarSyncSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (!hasPerm) ...<Widget>[
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                width: 40,
                                height: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainerHigh,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  PixiiIcons.calendar,
                                  size: 20,
                                  color: scheme.onSurface,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  l10n.calendarSyncNativeExplain,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed:
                                _requesting ? null : _connectDeviceCalendars,
                            child: _requesting
                                ? SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: scheme.onPrimary,
                                    ),
                                  )
                                : Text(l10n.calendarSyncGrantButton),
                          ),
                          if (_deniedOnce) ...<Widget>[
                            const SizedBox(height: 8),
                            OutlinedButton(
                              onPressed: () {
                                HapticFeedback.selectionClick();
                                NativePermissionsService.openAppSettings();
                              },
                              child: Text(l10n.permissionOpenSystemSettings),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ] else ...<Widget>[
                    // Primary toggles: Sync enabled + Two-way sync
                    AppleGroupedCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: <Widget>[
                          AppleListRow(
                            icon: PixiiIcons.calendar,
                            iconColor: scheme.onSurface,
                            useMonochromeIcon: true,
                            title: l10n.calendarSyncToggleTitle,
                            subtitle: l10n.calendarSyncToggleSub,
                            trailing: Switch.adaptive(
                              value: widget.settings.calendarSyncEnabled,
                              onChanged: (bool v) async {
                                HapticFeedback.selectionClick();
                                await widget.settings.setCalendarSyncEnabled(v);
                                await DeviceCalendarStore.instance.refresh(
                                  syncEnabled: v,
                                  selectedCalendarIds:
                                      widget.settings.selectedCalendarIds,
                                );
                              },
                            ),
                            onTap: () async {
                              final bool next =
                                  !widget.settings.calendarSyncEnabled;
                              await widget.settings
                                  .setCalendarSyncEnabled(next);
                              await DeviceCalendarStore.instance.refresh(
                                syncEnabled: next,
                                selectedCalendarIds:
                                    widget.settings.selectedCalendarIds,
                              );
                            },
                            showDivider: syncOn,
                          ),
                          if (syncOn)
                            AppleListRow(
                              icon: PixiiIcons.repeat,
                              iconColor: scheme.onSurface,
                              useMonochromeIcon: true,
                              title: l10n.settingsCalendarTwoWaySync,
                              subtitle: l10n.calendarSyncTwoWaySub,
                              trailing: Switch.adaptive(
                                value: widget.settings.calendarTwoWaySync,
                                onChanged: (bool v) {
                                  HapticFeedback.selectionClick();
                                  widget.settings.setCalendarTwoWaySync(v);
                                },
                              ),
                              onTap: () => widget.settings
                                  .setCalendarTwoWaySync(
                                !widget.settings.calendarTwoWaySync,
                              ),
                            ),
                        ],
                      ),
                    ),

                    if (syncOn) ...<Widget>[
                      const SizedBox(height: 16),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: EditorialEyebrow(
                              l10n.calendarSyncVisibleHeading,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: store.isLoading ? null : _refreshNow,
                            icon: Icon(PixiiIcons.repeat, size: 14),
                            label: Text(l10n.calendarSyncRefreshAction),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (calendars.isEmpty)
                        AppleGroupedCard(
                          tintSoft: true,
                          padding: const EdgeInsets.all(14),
                          child: Text(
                            l10n.calendarSyncNoCalendarsFound,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        AppleGroupedCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: List<Widget>.generate(calendars.length,
                                (int i) {
                              final DeviceCalendar cal = calendars[i];
                              final bool visible =
                                  selectedIds.contains(cal.id);
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  InkWell(
                                    onTap: () async {
                                      HapticFeedback.selectionClick();
                                      await widget.settings
                                          .toggleSelectedCalendarId(
                                        cal.id,
                                        allAvailableIds: allIds,
                                      );
                                      await DeviceCalendarStore.instance
                                          .refresh(
                                        syncEnabled: true,
                                        selectedCalendarIds: widget
                                            .settings.selectedCalendarIds,
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          Container(
                                            width: 14,
                                            height: 14,
                                            decoration: BoxDecoration(
                                              color: cal.color,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  cal.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                if (cal.accountName.isNotEmpty)
                                                  Text(
                                                    cal.accountName,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: scheme
                                                          .onSurfaceVariant,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          Icon(
                                            visible
                                                ? PixiiIcons.checkCircle
                                                : PixiiIcons.circle,
                                            size: 20,
                                            color: visible
                                                ? scheme.primary
                                                : scheme.onSurfaceVariant
                                                    .withValues(alpha: 0.45),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (i < calendars.length - 1)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 42),
                                      child: Divider(
                                        height: 0.6,
                                        thickness: 0.6,
                                        color: scheme.outlineVariant,
                                      ),
                                    ),
                                ],
                              );
                            }),
                          ),
                        ),

                      // Default target calendar for newly created events (when two-way sync is active)
                      if (widget.settings.calendarTwoWaySync &&
                          writable.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 16),
                        EditorialEyebrow(l10n.calendarSyncDefaultWriteHeading),
                        const SizedBox(height: 8),
                        AppleGroupedCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: List<Widget>.generate(writable.length,
                                (int i) {
                              final DeviceCalendar cal = writable[i];
                              final bool isSelected =
                                  cal.id == effectiveWriteId;
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  InkWell(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      widget.settings
                                          .setDefaultWriteCalendarId(cal.id);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 11,
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          Container(
                                            width: 12,
                                            height: 12,
                                            decoration: BoxDecoration(
                                              color: cal.color,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              cal.accountName.isNotEmpty
                                                  ? '${cal.name} · ${cal.accountName}'
                                                  : cal.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: isSelected
                                                    ? FontWeight.w700
                                                    : FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          if (isSelected)
                                            Icon(
                                              PixiiIcons.check,
                                              size: 17,
                                              color: scheme.primary,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (i < writable.length - 1)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 40),
                                      child: Divider(
                                        height: 0.6,
                                        thickness: 0.6,
                                        color: scheme.outlineVariant,
                                      ),
                                    ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ],
                    ],
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
