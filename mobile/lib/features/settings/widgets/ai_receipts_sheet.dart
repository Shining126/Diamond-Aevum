import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/receipt_engine.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ai_provider_icons.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/receipt_engine_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'api_key_setup_screen.dart';
import 'local_model_setup_screen.dart';
import 'ocr_intro_sheet.dart';

/// Opens the **Receipt Providers** (on-device OCR and AI) modal bottom sheet (from *Settings → Advanced*);
/// tapping **Configure** or **Edit** launches the full-screen provider setup wizard.
Future<void> showAiReceiptsConfigSheet({
  required BuildContext context,
  required AppSettingsController settings,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) =>
        _AiReceiptsProvidersSheet(settings: settings),
  );
}

/// Opens **Receipt Providers** as a **full-screen route** (invoked when tapping
/// **Configure** during the onboarding wizard receipts step) with a smooth upward transition.
Future<void> showAiReceiptsConfigScreen({
  required BuildContext context,
  required AppSettingsController settings,
}) {
  return Navigator.of(context, rootNavigator: true).push<void>(
    PageRouteBuilder<void>(
      fullscreenDialog: true,
      transitionDuration: const Duration(milliseconds: 340),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (
        BuildContext _,
        Animation<double> _,
        Animation<double> _,
      ) =>
          _AiReceiptsProvidersScreen(settings: settings),
      transitionsBuilder: (
        BuildContext _,
        Animation<double> animation,
        Animation<double> _,
        Widget child,
      ) {
        final CurvedAnimation curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    ),
  );
}

class _AiReceiptsProvidersScreen extends StatelessWidget {
  const _AiReceiptsProvidersScreen({required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: settings,
      builder: (BuildContext context, Widget? _) {
        final bool configured = settings.isAnyReceiptScanningReady;
        return Scaffold(
          body: PremiumBackdrop(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 20, 6),
                    child: Row(
                      children: <Widget>[
                        IconButton(
                          onPressed: () {
                            HapticFeedback.selectionClick();
                            Navigator.of(context).pop();
                          },
                          tooltip: l10n.commonBack,
                          icon: Icon(PixiiIcons.arrowLeft, size: 20),
                          style: IconButton.styleFrom(
                            backgroundColor: scheme.surfaceContainerHigh,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                      child: _AiReceiptsProvidersContent(
                        settings: settings,
                        isFullscreen: true,
                      ),
                    ),
                  ),
                  if (configured)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
                      child: FilledButton(
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          Navigator.of(context).pop();
                        },
                        child: Text(l10n.commonContinue),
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
}

class _AiReceiptsProvidersSheet extends StatelessWidget {
  const _AiReceiptsProvidersSheet({required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: SingleChildScrollView(
          child: _AiReceiptsProvidersContent(
            settings: settings,
            isFullscreen: false,
          ),
        ),
      ),
    );
  }
}

class _AiReceiptsProvidersContent extends StatelessWidget {
  const _AiReceiptsProvidersContent({
    required this.settings,
    required this.isFullscreen,
  });

  final AppSettingsController settings;
  final bool isFullscreen;

  Future<void> _showApiKeyGuideDialog(
    BuildContext context, {
    required String providerName,
    required String guideText,
    required String portalLabel,
    required String portalUrl,
  }) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    HapticFeedback.selectionClick();
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogCtx) {
        final ColorScheme scheme = Theme.of(dialogCtx).colorScheme;
        final TextTheme textTheme = Theme.of(dialogCtx).textTheme;
        return AlertDialog(
          title: Text(l10n.aiKeyGuideTitle(providerName)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                guideText,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  NativeFileService.openExternalUrl(portalUrl);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(PixiiIcons.link, size: 16, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          portalLabel,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                      Icon(
                        PixiiIcons.arrowUpRight,
                        size: 15,
                        color: scheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: Text(l10n.commonOk),
            ),
          ],
        );
      },
    );
  }

  /// During the setup one provider is enough: turning on the first one closes
  /// the list, and the setup moves on.
  Future<void> _configure(
    BuildContext context,
    Future<void> Function() openSetup,
  ) async {
    final bool wasReady = settings.isAnyReceiptScanningReady;
    await openSetup();
    if (isFullscreen &&
        !wasReady &&
        settings.isAnyReceiptScanningReady &&
        context.mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _open(BuildContext context, Widget screen) async {
    HapticFeedback.selectionClick();
    await Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute<void>(fullscreenDialog: true, builder: (_) => screen),
    );
  }

  Widget _keyRow(
    BuildContext context,
    AppLocalizations l10n,
    ApiKeyProvider provider,
  ) {
    final bool configured = provider.savedKey(settings).isNotEmpty;
    final bool enabled = provider.isEnabled(settings);
    return _AiProviderRow(
      engine: provider.engine,
      name: provider.name,
      statusText: configured
          ? (enabled
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff)
          : null,
      isEnabled: settings.readyReceiptEngines.contains(provider.engine),
      actionLabel: configured ? l10n.commonEdit : l10n.aiConfigureAction,
      actionProminent: !configured,
      onInfoTap: () => _showApiKeyGuideDialog(
        context,
        providerName: provider.name,
        guideText: provider.guide(l10n),
        portalLabel: provider.portalLabel,
        portalUrl: provider.portalUrl,
      ),
      onActionTap: () => _configure(
        context,
        () => _open(
          context,
          ApiKeySetupScreen(settings: settings, provider: provider),
        ),
      ),
      showDivider: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: settings,
      builder: (BuildContext context, Widget? _) {
        final List<ReceiptScanEngine> ready = settings.readyReceiptEngines;
        final bool localConfigured = settings.localModel != null;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            EditorialEyebrow(l10n.wizardReceiptsEyebrow),
            const SizedBox(height: 6),
            Text(
              l10n.settingsProAiSheetTitle,
              style: (isFullscreen
                      ? textTheme.headlineSmall?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.8,
                        )
                      : textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        )),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.settingsProAiSubtitle,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            SizedBox(height: isFullscreen ? 24 : 18),

            AppleGroupedCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: <Widget>[
                  // 1. On-device OCR: explained before it is turned on
                  _AiProviderRow(
                    engine: ReceiptScanEngine.ocr,
                    name: 'OCR',
                    description: l10n.wizardOcrRowSub,
                    statusText: settings.ocrReceiptEnabled
                        ? l10n.settingsNotificationsOn
                        : null,
                    isEnabled: settings.ocrReceiptEnabled,
                    actionLabel: settings.ocrReceiptEnabled
                        ? l10n.commonEdit
                        : l10n.aiConfigureAction,
                    actionProminent: !settings.ocrReceiptEnabled,
                    onActionTap: () => _configure(
                      context,
                      () => showOcrIntroSheet(
                        context: context,
                        settings: settings,
                      ),
                    ),
                    showDivider: true,
                  ),

                  // 2. Services used with the user's own key
                  for (final ApiKeyProvider p in ApiKeyProvider.all)
                    _keyRow(context, l10n, p),

                  // 3. The user's own model
                  _AiProviderRow(
                    engine: ReceiptScanEngine.local,
                    name: l10n.localModelName,
                    description: l10n.localModelRowSub,
                    statusText: localConfigured
                        ? (settings.localModelEnabled
                            ? l10n.settingsNotificationsOn
                            : l10n.settingsNotificationsOff)
                        : null,
                    isEnabled: ready.contains(ReceiptScanEngine.local),
                    actionLabel: localConfigured
                        ? l10n.commonEdit
                        : l10n.aiConfigureAction,
                    actionProminent: !localConfigured,
                    onActionTap: () => _configure(
                      context,
                      () => _open(
                        context,
                        LocalModelSetupScreen(settings: settings),
                      ),
                    ),
                    showDivider: true,
                  ),

                  // 4. ChatGPT (coming soon)
                  _AiProviderRow(
                    engine: null,
                    name: 'ChatGPT',
                    actionLabel: l10n.settingsCalendarSyncBadge,
                    actionProminent: false,
                    onInfoTap: () => _showApiKeyGuideDialog(
                      context,
                      providerName: 'ChatGPT',
                      guideText: l10n.aiKeyGuideChatGpt,
                      portalLabel: 'OpenAI Platform',
                      portalUrl: 'https://platform.openai.com/api-keys',
                    ),
                    onActionTap: () => showAppToast(
                      context,
                      l10n.aiProviderSoonNotice('ChatGPT'),
                    ),
                    showDivider: false,
                  ),
                ],
              ),
            ),

            // Which one is used first, once there is a choice
            if (ready.length > 1) ...<Widget>[
              const SizedBox(height: 16),
              AppleGroupedCard(
                tintSoft: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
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
            ],
          ],
        );
      },
    );
  }
}

class _AiProviderRow extends StatelessWidget {
  const _AiProviderRow({
    required this.engine,
    required this.name,
    required this.actionLabel,
    required this.actionProminent,
    required this.onActionTap,
    required this.showDivider,
    this.onInfoTap,
    this.description = 'API Key',
    this.statusText,
    this.isEnabled = false,
  });

  /// `null` for ChatGPT, not available yet.
  final ReceiptScanEngine? engine;
  final String name;
  final String description;
  final String? statusText;
  final bool isEnabled;
  final String actionLabel;
  final bool actionProminent;
  final VoidCallback? onInfoTap;
  final VoidCallback onActionTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onActionTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13.5),
            child: Row(
              children: <Widget>[
                Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: engine == null
                      ? const AiProviderIcon(
                          provider: AiProviderKind.chatgpt,
                          size: 21,
                        )
                      : ReceiptEngineIcon(engine: engine!, size: 21),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                          if (statusText != null) ...<Widget>[
                            const SizedBox(width: 7),
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isEnabled
                                    ? AppTheme.incomeColor(scheme.brightness)
                                    : scheme.onSurfaceVariant
                                        .withValues(alpha: 0.45),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              description,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          if (onInfoTap != null) const SizedBox(width: 5),
                          if (onInfoTap != null) GestureDetector(
                            onTap: onInfoTap,
                            behavior: HitTestBehavior.opaque,
                            child: Container(
                              width: 18,
                              height: 18,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerHighest,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                  width: 0.7,
                                ),
                              ),
                              child: Text(
                                '!',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurface,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6.5,
                  ),
                  decoration: BoxDecoration(
                    color: actionProminent
                        ? scheme.primary
                        : scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    actionLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: actionProminent
                          ? scheme.onPrimary
                          : scheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 67),
            child: Divider(
              height: 0.8,
              thickness: 0.8,
              color: scheme.outlineVariant,
            ),
          ),
      ],
    );
  }
}
