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
import '../../notifications/notification_permission_screen.dart';
import 'settings_page.dart';

/// What the phone lets the app use.
List<Widget> permissionsSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  return page.section(
    title: l10n.settingsSectionPermissions,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.settingsNotificationsRow,
          l10n.paydayReminderRow,
          l10n.paydayReminderRowSub,
          settings.notificationsEnabled
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.bell,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsNotificationsRow,
          trailingText: settings.notificationsEnabled
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff,
          onTap: () {
            Navigator.of(context).push<bool>(
              MaterialPageRoute<bool>(
                builder: (_) => NotificationPermissionScreen(
                  settings: settings,
                  isModal: true,
                ),
              ),
            );
          },
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.settingsCameraRow],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.camera,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsCameraRow,
          trailingText: settings.cameraPermissionGranted
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff,
          onTap: () => _openPermissionManageSheet(
            context: context,
            title: l10n.settingsCameraRow,
            icon: PixiiIcons.camera,
            isEnabled: settings.cameraPermissionGranted,
            onEnable: () async {
              final bool granted =
                  await NativePermissionsService.requestCameraPermission();
              await settings.saveCameraPermission(granted: granted);
              if (!granted) {
                await NativePermissionsService.openAppSettings();
              }
              if (context.mounted) {
                showAppToast(
                  context,
                  granted
                      ? l10n.permissionCameraGrantedToast
                      : l10n.permissionCameraDeniedToast,
                  icon: PixiiIcons.camera,
                );
              }
            },
          ),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.settingsGalleryRow],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.gallery,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsGalleryRow,
          trailingText: settings.galleryPermissionGranted
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff,
          onTap: () => _openPermissionManageSheet(
            context: context,
            title: l10n.settingsGalleryRow,
            icon: PixiiIcons.gallery,
            isEnabled: settings.galleryPermissionGranted,
            onEnable: () async {
              final bool granted =
                  await NativePermissionsService.requestGalleryPermission();
              await settings.saveGalleryPermission(granted: granted);
              if (!granted) {
                await NativePermissionsService.openAppSettings();
              }
              if (context.mounted) {
                showAppToast(
                  context,
                  granted
                      ? l10n.permissionGalleryGrantedToast
                      : l10n.permissionGalleryDeniedToast,
                  icon: PixiiIcons.gallery,
                );
              }
            },
          ),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.settingsSectionCalendar],
        builder: (bool div) => AnimatedBuilder(
          animation: DeviceCalendarStore.instance,
          builder: (BuildContext _, Widget? _) {
            final bool calGranted = DeviceCalendarStore.instance.hasPermission;
            return AppleListRow(
              icon: PixiiIcons.calendar,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsSectionCalendar,
              trailingText: calGranted
                  ? l10n.settingsNotificationsOn
                  : l10n.settingsNotificationsOff,
              onTap: () => _openPermissionManageSheet(
                context: context,
                title: l10n.settingsSectionCalendar,
                icon: PixiiIcons.calendar,
                isEnabled: calGranted,
                onEnable: () async {
                  final bool granted =
                      await NativeCalendarService.requestPermission();
                  if (granted) {
                    await DeviceCalendarStore.instance.refresh(
                      syncEnabled: settings.calendarSyncEnabled,
                      selectedCalendarIds: settings.selectedCalendarIds,
                    );
                  } else {
                    await NativePermissionsService.openAppSettings();
                  }
                },
              ),
              showDivider: div,
            );
          },
        ),
      ),
    ],
  );
}

Future<void> _openPermissionManageSheet({
  required BuildContext context,
  required String title,
  required IconData icon,
  required bool isEnabled,
  required Future<void> Function() onEnable,
}) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  if (!isEnabled) {
    await onEnable();
    return;
  }

  await showModalBottomSheet<void>(
    context: context,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              EditorialEyebrow(l10n.settingsSectionPermissions),
              const SizedBox(height: 4),
              Row(
                children: <Widget>[
                  Icon(icon, size: 22, color: scheme.onSurface),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.incomeColor(scheme.brightness)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      l10n.settingsNotificationsOn,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.incomeColor(scheme.brightness),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              OutlinedButton(
                onPressed: () {
                  HapticFeedback.selectionClick();
                  Navigator.of(sheetCtx).pop();
                  NativePermissionsService.openAppSettings();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.expenseColor(scheme.brightness),
                  side: BorderSide(
                    color: AppTheme.expenseColor(scheme.brightness)
                        .withValues(alpha: 0.45),
                  ),
                ),
                child: Text(l10n.permissionDisableInApp),
              ),
            ],
          ),
        ),
      );
    },
  );
}
