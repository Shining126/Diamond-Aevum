import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/widgets/receipt_engine_widgets.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../widgets/ai_receipts_sheet.dart';
import '../widgets/data_export_sheet.dart';
import '../widgets/data_import_screen.dart';
import 'settings_page.dart';

/// Export, import and who reads the receipts.
List<Widget> advancedSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final TextTheme textTheme = page.textTheme;
  final AppSettingsController settings = page.settings;
  final FinanceController finance = page.finance;

  final String ocrSubtitle = defaultTargetPlatform == TargetPlatform.iOS
      ? l10n.settingsOcrRowSubIos
      : l10n.settingsOcrRowSubAndroid;
  return page.section(
    title: l10n.settingsSectionAdvanced,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.exportRowTitle,
          l10n.exportRowSub,
          'CSV',
          'Excel',
          'xlsx',
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.exportFile,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.exportRowTitle,
          subtitle: l10n.exportRowSub,
          onTap: () => showDataExportSheet(
            context: context,
            settings: settings,
            finance: finance,
          ),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[
          l10n.importRowTitle,
          l10n.importRowSub,
          'CSV',
          'Excel',
          'xlsx',
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.importFile,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.importRowTitle,
          subtitle: l10n.importRowSub,
          onTap: () => _importData(context, settings, finance),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsProAiRow,
          l10n.settingsProAiRowSub,
          'AI',
          'Gemini',
          'Claude',
          'ChatGPT',
          'Ollama',
          'LM Studio',
          l10n.localModelName,
          'API Key',
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.receiptScan,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsProAiRow,
          subtitle: l10n.settingsProAiRowSub,
          trailingText: settings.isAnyReceiptScanningReady
              ? l10n.settingsNotificationsOn
              : l10n.aiConfigureAction,
          onTap: () =>
              showAiReceiptsConfigSheet(context: context, settings: settings),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsOcrRowTitle,
          ocrSubtitle,
          'OCR',
          'scontrini',
          'receipt',
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.ocrScan,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsOcrRowTitle,
          subtitle: ocrSubtitle,
          trailing: Switch.adaptive(
            value: settings.ocrReceiptEnabled,
            onChanged: (bool v) {
              HapticFeedback.selectionClick();
              settings.setOcrReceiptEnabled(v);
            },
          ),
          onTap: () =>
              settings.setOcrReceiptEnabled(!settings.ocrReceiptEnabled),
          showDivider: div,
        ),
      ),
      if (settings.ocrReceiptEnabled)
        (
          keywords: <String?>[
            l10n.settingsOcrEnhanceTitle,
            l10n.settingsOcrEnhanceSub,
            'OCR',
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.imageEnhance,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsOcrEnhanceTitle,
            subtitle: l10n.settingsOcrEnhanceSub,
            trailing: Switch.adaptive(
              value: settings.ocrEnhanceImage,
              onChanged: (bool v) {
                HapticFeedback.selectionClick();
                settings.setOcrEnhanceImage(v);
              },
            ),
            onTap: () => settings.setOcrEnhanceImage(!settings.ocrEnhanceImage),
            showDivider: div,
          ),
        ),
      if (settings.readyReceiptEngines.length > 1)
        (
          keywords: <String?>[l10n.settingsReceiptEngineTitle],
          builder: (bool div) => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    HighlightedText(
                      l10n.settingsReceiptEngineTitle,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ReceiptEngineSelector(settings: settings),
                  ],
                ),
              ),
              if (div)
                Padding(
                  padding: const EdgeInsets.only(left: 56),
                  child: Divider(
                    height: 0.6,
                    thickness: 0.6,
                    color: scheme.outlineVariant,
                  ),
                ),
            ],
          ),
        ),
    ],
  );
}

Future<void> _importData(
  BuildContext context,
  AppSettingsController settings,
  FinanceController finance,
) async {
  final PickedFilePayload? picked = await NativeFileService.pickImportFile();
  if (picked == null || !context.mounted) return;
  await Navigator.of(context, rootNavigator: true).push<void>(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) =>
          DataImportScreen(file: picked, finance: finance, settings: settings),
    ),
  );
}
