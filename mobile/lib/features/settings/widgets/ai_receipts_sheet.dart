import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/gemini_receipt_service.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ai_provider_icons.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/ocr_mark.dart';
import '../../../l10n/app_localizations.dart';
import 'key_check_view.dart';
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

  Future<void> _openGeminiWizard(BuildContext context) async {
    HapticFeedback.selectionClick();
    await Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => GeminiSetupWizardScreen(settings: settings),
      ),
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
        final bool geminiConfigured = settings.hasGeminiApiKey;
        final List<String> configured = settings.configuredAiProviders;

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
                    provider: null,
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

                  // 2. Google Gemini (active)
                  _AiProviderRow(
                    provider: AiProviderKind.gemini,
                    name: 'Gemini',
                    statusText: geminiConfigured
                        ? (settings.geminiEnabled
                            ? l10n.settingsNotificationsOn
                            : l10n.settingsNotificationsOff)
                        : null,
                    isEnabled: settings.isAiReceiptScanningReady,
                    actionLabel: geminiConfigured
                        ? l10n.commonEdit
                        : l10n.aiConfigureAction,
                    actionProminent: !geminiConfigured,
                    onInfoTap: () => _showApiKeyGuideDialog(
                      context,
                      providerName: 'Gemini',
                      guideText: l10n.aiKeyGuideGemini,
                      portalLabel: 'Google AI Studio',
                      portalUrl: 'https://aistudio.google.com/apikey',
                    ),
                    onActionTap: () => _configure(
                      context,
                      () => _openGeminiWizard(context),
                    ),
                    showDivider: true,
                  ),

                  // 3. Claude (coming soon)
                  _AiProviderRow(
                    provider: AiProviderKind.claude,
                    name: 'Claude',
                    actionLabel: l10n.settingsCalendarSyncBadge,
                    actionProminent: false,
                    onInfoTap: () => _showApiKeyGuideDialog(
                      context,
                      providerName: 'Claude',
                      guideText: l10n.aiKeyGuideClaude,
                      portalLabel: 'Anthropic Console',
                      portalUrl: 'https://console.anthropic.com/settings/keys',
                    ),
                    onActionTap: () => showAppToast(
                      context,
                      l10n.aiProviderSoonNotice('Claude'),
                    ),
                    showDivider: true,
                  ),

                  // 4. ChatGPT (coming soon)
                  _AiProviderRow(
                    provider: AiProviderKind.chatgpt,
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

            // Default AI provider selector shown when multiple providers are configured
            if (configured.length > 1) ...<Widget>[
              const SizedBox(height: 16),
              AppleGroupedCard(
                tintSoft: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.aiDefaultProviderLabel,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    AppleSegmentedControl<String>(
                      values: configured,
                      selected: configured.contains(settings.defaultAiProvider)
                          ? settings.defaultAiProvider
                          : configured.first,
                      labelBuilder: (String id) => switch (id) {
                        'gemini' => 'Gemini',
                        'claude' => 'Claude',
                        'chatgpt' => 'ChatGPT',
                        _ => id,
                      },
                      onChanged: settings.setDefaultAiProvider,
                    ),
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

/// **Full-screen** setup wizard for configuring or updating the Google Gemini API Key:
/// - **Step 1 / 2** (first time only): Google Terms disclosure, off-device data
///   transmission notice, Google data-use summary, and 18+ consent
/// - **Step 2 / 2** (or direct screen when editing): API key input, direct Google
///   AI Studio portal link, Enable/Disable toggle, and Remove Key action
class GeminiSetupWizardScreen extends StatefulWidget {
  const GeminiSetupWizardScreen({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  State<GeminiSetupWizardScreen> createState() =>
      _GeminiSetupWizardScreenState();
}

class _GeminiSetupWizardScreenState extends State<GeminiSetupWizardScreen> {
  late int _step; // 0 = Terms & Privacy Consent, 1 = API Key & Status
  late final bool _needsConsentStep;
  bool _consentChecked = false;
  late final TextEditingController _keyCtrl;
  bool _obscureKey = true;
  late bool _enabledDraft;

  /// `null` while the key is being typed.
  KeyCheckStatus? _check;
  String? _checkDetail;
  int _checkRun = 0;

  @override
  void initState() {
    super.initState();
    _needsConsentStep = !widget.settings.geminiPrivacyConsentAccepted;
    _step = _needsConsentStep ? 0 : 1;
    _keyCtrl = TextEditingController(text: widget.settings.geminiApiKey ?? '');
    _enabledDraft =
        widget.settings.hasGeminiApiKey ? widget.settings.geminiEnabled : true;
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _acceptConsentAndContinue() async {
    if (!_consentChecked) return;
    HapticFeedback.mediumImpact();
    await widget.settings.acceptGeminiPrivacyConsent();
    if (!mounted) return;
    setState(() => _step = 1);
  }

  Future<void> _saveKey() async {
    final String clean = _keyCtrl.text.trim();
    if (clean.isEmpty || _check == KeyCheckStatus.checking) return;
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    // Turning Gemini off with the same key: nothing to check.
    if (!_enabledDraft && clean == widget.settings.geminiApiKey) {
      await _storeKey();
      if (mounted) Navigator.of(context).pop();
      return;
    }

    final int run = ++_checkRun;
    setState(() => _check = KeyCheckStatus.checking);
    // The animation stays readable even when Google answers at once.
    final (({String? errorCode, String? detail}) result, _) = await (
      GeminiReceiptService.verifyKey(clean),
      Future<void>.delayed(const Duration(milliseconds: 900)),
    ).wait;
    if (!mounted || run != _checkRun) return;
    final KeyCheckStatus status =
        KeyCheckStatus.fromErrorCode(result.errorCode);
    if (status.accepted) {
      await _storeKey();
      if (!mounted) return;
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.heavyImpact();
    }
    setState(() {
      _check = status;
      // Without a connection the detail is a system message, not Google's.
      _checkDetail = result.errorCode == 'network' ? null : result.detail;
    });
  }

  Future<void> _storeKey() async {
    await widget.settings.setGeminiApiKey(_keyCtrl.text.trim());
    await widget.settings.setGeminiEnabled(_enabledDraft);
  }

  Future<void> _storeUncheckedKey() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    await _storeKey();
    if (!mounted) return;
    showAppToast(
      context,
      l10n.aiKeySavedToast('Gemini'),
      icon: PixiiIcons.check,
    );
    Navigator.of(context).pop();
  }

  void _backToKey() {
    _checkRun++;
    setState(() => _check = null);
  }

  Future<void> _removeKey() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    HapticFeedback.selectionClick();
    await widget.settings.setGeminiApiKey(null);
    if (!mounted) return;
    showAppToast(context, l10n.aiKeyRemovedToast('Gemini'));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double progress = _needsConsentStep ? (_step == 0 ? 0.5 : 1.0) : 1.0;

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Wizard-style top progress header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 20, 8),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        FocusScope.of(context).unfocus();
                        if (_check != null && !_check!.accepted) {
                          _backToKey();
                        } else if (_check == null &&
                            _step == 1 &&
                            _needsConsentStep) {
                          setState(() => _step = 0);
                        } else {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: Icon(PixiiIcons.arrowLeft, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.surfaceContainerHigh,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 5,
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _needsConsentStep
                          ? '0${_step + 1} / 02'
                          : 'GEMINI',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _check != null
                      ? KeyCheckView(status: _check!, detail: _checkDetail)
                      : _step == 0
                      ? _buildConsentStep(context, l10n, scheme, textTheme)
                      : _buildKeyStep(context, l10n, scheme, textTheme),
                ),
              ),

              // Bottom primary action bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: _check != null
                    ? _buildCheckActions(l10n)
                    : _step == 0
                    ? FilledButton(
                        onPressed:
                            _consentChecked ? _acceptConsentAndContinue : null,
                        child: Text(l10n.aiGeminiConsentAcceptButton),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          FilledButton(
                            onPressed: _keyCtrl.text.trim().isNotEmpty
                                ? _saveKey
                                : null,
                            child: Text(l10n.commonSave),
                          ),
                          if (widget.settings.hasGeminiApiKey) ...<Widget>[
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: _removeKey,
                              child: Text(
                                l10n.aiRemoveKeyAction,
                                style: TextStyle(
                                  color:
                                      AppTheme.expenseColor(scheme.brightness),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckActions(AppLocalizations l10n) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: switch (_check!) {
        KeyCheckStatus.checking => <Widget>[
            TextButton(onPressed: _backToKey, child: Text(l10n.commonCancel)),
          ],
        KeyCheckStatus.working || KeyCheckStatus.quota => <Widget>[
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.commonDone),
            ),
          ],
        KeyCheckStatus.rejected => <Widget>[
            FilledButton(
              onPressed: _backToKey,
              child: Text(l10n.aiKeyFixAction),
            ),
          ],
        KeyCheckStatus.unreachable => <Widget>[
            FilledButton(
              onPressed: _saveKey,
              child: Text(l10n.aiKeyRetryAction),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _storeUncheckedKey,
              child: Text(l10n.aiKeySaveAnywayAction),
            ),
          ],
      },
    );
  }

  Widget _buildConsentStep(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme,
    TextTheme textTheme,
  ) {
    return ListView(
      key: const ValueKey<String>('gemini-step-consent'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(14),
              ),
              child: AiProviderIcon(
                provider: AiProviderKind.gemini,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const EditorialEyebrow('GOOGLE GEMINI · PRIVACY'),
                  Text(
                    l10n.aiGeminiConsentTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        AppleGroupedCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.aiGeminiConsentDataHeading,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.aiGeminiConsentDataBody,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        AppleGroupedCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.aiGeminiConsentTrainingHeading,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.aiGeminiConsentTrainingBody,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        AppleGroupedCard(
          tintSoft: true,
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.link,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.aiGeminiTermsLinkLabel,
            onTap: () => NativeFileService.openExternalUrl(
              'https://ai.google.dev/gemini-api/terms',
            ),
          ),
        ),
        const SizedBox(height: 14),

        AppleGroupedCard(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _consentChecked = !_consentChecked);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Checkbox(
                  value: _consentChecked,
                  onChanged: (bool? v) {
                    HapticFeedback.selectionClick();
                    setState(() => _consentChecked = v ?? false);
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10, right: 6),
                    child: Text(
                      l10n.aiGeminiConsentCheckbox,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                        height: 1.45,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyStep(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme,
    TextTheme textTheme,
  ) {
    return ListView(
      key: const ValueKey<String>('gemini-step-key'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(14),
              ),
              child: AiProviderIcon(
                provider: AiProviderKind.gemini,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const EditorialEyebrow('GOOGLE GEMINI · API KEY'),
                  Text(
                    widget.settings.hasGeminiApiKey
                        ? l10n.aiEditProviderTitle('Gemini')
                        : l10n.aiConfigureProviderTitle('Gemini'),
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          l10n.aiKeyGuideGemini,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 20),

        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'API Key',
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _keyCtrl,
                obscureText: _obscureKey,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'AIzaSy...',
                  prefixIcon: Icon(PixiiIcons.lock, size: 18),
                  suffixIcon: IconButton(
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      setState(() => _obscureKey = !_obscureKey);
                    },
                    icon: Icon(
                      _obscureKey ? PixiiIcons.eye : PixiiIcons.eyeSlash,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        AppleGroupedCard(
          tintSoft: true,
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.link,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: 'Google AI Studio',
            subtitle: 'aistudio.google.com/apikey',
            onTap: () => NativeFileService.openExternalUrl(
              'https://aistudio.google.com/apikey',
            ),
          ),
        ),

        if (widget.settings.hasGeminiApiKey) ...<Widget>[
          const SizedBox(height: 14),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: AppleListRow(
              icon: PixiiIcons.sparkles,
              leadingIcon: const AiProviderIcon(
                provider: AiProviderKind.gemini,
                size: 19,
              ),
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.aiGeminiEnableRow,
              subtitle: _enabledDraft
                  ? l10n.settingsNotificationsOn
                  : l10n.settingsNotificationsOff,
              trailing: Switch.adaptive(
                value: _enabledDraft,
                onChanged: (bool v) {
                  HapticFeedback.selectionClick();
                  setState(() => _enabledDraft = v);
                },
              ),
              onTap: () => setState(() => _enabledDraft = !_enabledDraft),
            ),
          ),
        ],
      ],
    );
  }
}

class _AiProviderRow extends StatelessWidget {
  const _AiProviderRow({
    required this.provider,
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

  /// `null` for the on-device OCR.
  final AiProviderKind? provider;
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
                  child: provider == null
                      ? const OcrMark(size: 21)
                      : AiProviderIcon(provider: provider!, size: 21),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.2,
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
