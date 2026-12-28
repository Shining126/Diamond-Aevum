import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Adaptive platform date picker:
/// - **iOS**: Native `CupertinoDatePicker` wheel inside a modal sheet with *Cancel* / *Done*.
/// - **Android** (and other platforms): Standard Material `showDatePicker`.
Future<DateTime?> showAdaptiveDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) async {
  final bool isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  if (!isIos) {
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }

  final AppLocalizations l10n = AppLocalizations.of(context);
  final ColorScheme scheme = Theme.of(context).colorScheme;
  final bool isDark = scheme.brightness == Brightness.dark;
  DateTime tempDate = initialDate;
  if (tempDate.isBefore(firstDate)) tempDate = firstDate;
  if (tempDate.isAfter(lastDate)) tempDate = lastDate;

  return showCupertinoModalPopup<DateTime>(
    context: context,
    builder: (BuildContext popupCtx) {
      final Color sheetBg = scheme.surfaceContainerLow;
      final Color barBg = scheme.surfaceContainerHigh;

      return CupertinoTheme(
        data: CupertinoThemeData(
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
        child: Container(
          height: 296,
          decoration: BoxDecoration(
            color: sheetBg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: barBg,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: scheme.outlineVariant.withValues(alpha: 0.5),
                        width: 0.6,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        onPressed: () => Navigator.of(popupCtx).pop(),
                        child: Text(
                          l10n.commonCancel,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          Navigator.of(popupCtx).pop(tempDate);
                        },
                        child: Text(
                          l10n.commonDone,
                          style: TextStyle(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: tempDate,
                    minimumDate: firstDate,
                    maximumDate: lastDate,
                    onDateTimeChanged: (DateTime value) {
                      tempDate = value;
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Adaptive platform 24-hour time picker (`00:00` – `23:59`):
/// - **iOS**: Native `CupertinoDatePicker` wheel in 24-hour time mode.
/// - **Android**: Standard Material `showTimePicker`.
Future<TimeOfDay?> showAdaptiveTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) async {
  final bool isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  if (!isIos) {
    return showTimePicker(
      context: context,
      initialTime: initialTime,
    );
  }

  final AppLocalizations l10n = AppLocalizations.of(context);
  final ColorScheme scheme = Theme.of(context).colorScheme;
  final bool isDark = scheme.brightness == Brightness.dark;
  DateTime tempTime = DateTime(2026, 1, 1, initialTime.hour, initialTime.minute);

  return showCupertinoModalPopup<TimeOfDay>(
    context: context,
    builder: (BuildContext popupCtx) {
      final Color sheetBg = scheme.surfaceContainerLow;
      final Color barBg = scheme.surfaceContainerHigh;

      return CupertinoTheme(
        data: CupertinoThemeData(
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
        child: Container(
          height: 296,
          decoration: BoxDecoration(
            color: sheetBg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: barBg,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: scheme.outlineVariant.withValues(alpha: 0.5),
                        width: 0.6,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        onPressed: () => Navigator.of(popupCtx).pop(),
                        child: Text(
                          l10n.commonCancel,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          Navigator.of(popupCtx).pop(
                            TimeOfDay(
                              hour: tempTime.hour,
                              minute: tempTime.minute,
                            ),
                          );
                        },
                        child: Text(
                          l10n.commonDone,
                          style: TextStyle(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.time,
                    use24hFormat: true,
                    initialDateTime: tempTime,
                    onDateTimeChanged: (DateTime value) {
                      tempTime = value;
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
