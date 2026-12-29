import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../icons/pixii_icons.dart';
import '../models/receipt_engine.dart';
import '../state/app_settings_controller.dart';
import 'ai_provider_icons.dart';
import 'apple_surface.dart';
import 'ocr_mark.dart';

/// Name of a receipt reader, as shown to the user.
String receiptEngineName(ReceiptScanEngine engine, AppLocalizations l10n) =>
    switch (engine) {
      ReceiptScanEngine.ocr => 'OCR',
      ReceiptScanEngine.gemini => 'Gemini',
      ReceiptScanEngine.claude => 'Claude',
      ReceiptScanEngine.local => l10n.localModelName,
    };

class ReceiptEngineIcon extends StatelessWidget {
  const ReceiptEngineIcon({super.key, required this.engine, this.size = 24});

  final ReceiptScanEngine engine;
  final double size;

  @override
  Widget build(BuildContext context) => switch (engine) {
        ReceiptScanEngine.ocr => OcrMark(size: size),
        ReceiptScanEngine.gemini =>
          AiProviderIcon(provider: AiProviderKind.gemini, size: size),
        ReceiptScanEngine.claude =>
          AiProviderIcon(provider: AiProviderKind.claude, size: size),
        ReceiptScanEngine.local => Icon(
            PixiiIcons.server,
            size: size,
            color: Theme.of(context).colorScheme.onSurface,
          ),
      };
}

/// Chooses among the readers that are set up.
class ReceiptEngineSelector extends StatelessWidget {
  const ReceiptEngineSelector({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return AppleSegmentedControl<ReceiptScanEngine>(
      values: settings.readyReceiptEngines,
      selected: settings.effectiveReceiptEngine,
      labelBuilder: (ReceiptScanEngine e) => e == ReceiptScanEngine.local
          ? l10n.localModelShort
          : receiptEngineName(e, l10n),
      onChanged: settings.setPreferredReceiptEngine,
    );
  }
}
