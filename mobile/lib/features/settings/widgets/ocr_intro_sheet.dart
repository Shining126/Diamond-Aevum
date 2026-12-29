import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/ocr_mark.dart';
import '../../../core/widgets/success_check.dart';
import '../../../l10n/app_localizations.dart';

/// Explains what on-device text recognition is, then turns it on or off.
Future<void> showOcrIntroSheet({
  required BuildContext context,
  required AppSettingsController settings,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _OcrIntroSheet(settings: settings),
  );
}

class _OcrIntroSheet extends StatefulWidget {
  const _OcrIntroSheet({required this.settings});

  final AppSettingsController settings;

  @override
  State<_OcrIntroSheet> createState() => _OcrIntroSheetState();
}

class _OcrIntroSheetState extends State<_OcrIntroSheet> {
  late final bool _alreadyEnabled = widget.settings.ocrReceiptEnabled;
  bool _justEnabled = false;

  void _close() {
    // The sheet may have been dragged away while the check was showing.
    if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
      Navigator.of(context).pop();
    }
  }

  /// Shows the green check long enough to be noticed, then closes.
  Future<void> _enable() async {
    if (_justEnabled) return;
    HapticFeedback.mediumImpact();
    setState(() => _justEnabled = true);
    await widget.settings.setOcrReceiptEnabled(true);
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    _close();
  }

  Future<void> _disable() async {
    HapticFeedback.selectionClick();
    await widget.settings.setOcrReceiptEnabled(false);
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<String> steps = <String>[
      l10n.ocrIntroStep1,
      l10n.ocrIntroStep2,
      l10n.ocrIntroStep3,
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        child: _justEnabled
                            ? const SuccessCheck(size: 60)
                            : const OcrMark(size: 60),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      _justEnabled ? l10n.ocrIntroEnabled : l10n.ocrIntroTitle,
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.ocrIntroBody,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppleGroupedCard(
                      child: Column(
                        children: <Widget>[
                          for (int i = 0; i < steps.length; i++) ...<Widget>[
                            if (i > 0) const SizedBox(height: 14),
                            _Step(number: i + 1, text: steps[i]),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.ocrIntroNote,
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            IgnorePointer(
              ignoring: _justEnabled,
              child: AnimatedOpacity(
                opacity: _justEnabled ? 0 : 1,
                duration: const Duration(milliseconds: 180),
                child: FilledButton(
                  onPressed: _alreadyEnabled ? _close : _enable,
                  child: Text(
                    _alreadyEnabled ? l10n.commonDone : l10n.ocrIntroActivate,
                  ),
                ),
              ),
            ),
            if (_alreadyEnabled) ...<Widget>[
              const SizedBox(height: 6),
              TextButton(
                onPressed: _disable,
                child: Text(l10n.ocrIntroDeactivate),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$number',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}
