import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Selettore data adattivo:
/// - Su **iOS** usa il vero `CupertinoDatePicker` nativo (ruota scorrevole iOS)
///   all'interno di un foglio inferiore Cupertino con *Annulla* / *Fatto*.
/// - Su **Android** (e altre piattaforme) usa il classico `showDatePicker`.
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
      final Color sheetBg =
          isDark ? const Color(0xFF1C1C1E) : const Color(0xFFF2F2F7);
      final Color barBg =
          isDark ? const Color(0xFF242426) : const Color(0xFFFFFFFF);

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
                        onPressed: () => Navigator.of(popupCtx).pop(tempDate),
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
