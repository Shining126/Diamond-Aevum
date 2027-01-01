import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/receipt_engine.dart';
import '../../../core/services/chatgpt_receipt_service.dart';
import '../../../core/services/claude_receipt_service.dart';
import '../../../core/services/gemini_receipt_service.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/receipt_engine_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'key_check_view.dart';
import 'provider_setup_scaffold.dart';

/// What differs between the services used with the user's own key.
enum ApiKeyProvider {
  gemini(
    engine: ReceiptScanEngine.gemini,
    name: 'Gemini',
    fullName: 'Google Gemini',
    company: 'Google',
    keyHint: 'AIzaSy...',
    portalLabel: 'Google AI Studio',
    portalUrl: 'https://aistudio.google.com/apikey',
    termsUrl: 'https://ai.google.dev/gemini-api/terms',
  ),
  claude(
    engine: ReceiptScanEngine.claude,
    name: 'Claude',
    fullName: 'Anthropic Claude',
    company: 'Anthropic',
    keyHint: 'sk-ant-...',
    portalLabel: 'Claude Console',
    portalUrl: 'https://platform.claude.com/settings/keys',
    termsUrl: 'https://www.anthropic.com/legal/commercial-terms',
  ),
  chatgpt(
    engine: ReceiptScanEngine.chatgpt,
    name: 'ChatGPT',
    fullName: 'OpenAI ChatGPT',
    company: 'OpenAI',
    keyHint: 'sk-...',
    portalLabel: 'OpenAI Platform',
    portalUrl: 'https://platform.openai.com/settings/organization/api-keys',
    termsUrl: 'https://openai.com/policies/services-agreement/',
  );

  const ApiKeyProvider({
    required this.engine,
    required this.name,
    required this.fullName,
    required this.company,
    required this.keyHint,
    required this.portalLabel,
    required this.portalUrl,
    required this.termsUrl,
  });

  static const List<ApiKeyProvider> all = values;

  final ReceiptScanEngine engine;
  final String name;
  final String fullName;
  final String company;
  final String keyHint;
  final String portalLabel;
  final String portalUrl;
  final String termsUrl;

  String guide(AppLocalizations l10n) => switch (this) {
        gemini => l10n.aiKeyGuideGemini,
        claude => l10n.aiKeyGuideClaude,
        chatgpt => l10n.aiKeyGuideChatGpt,
      };
  String dataBody(AppLocalizations l10n) => switch (this) {
        gemini => l10n.aiGeminiConsentDataBody,
        claude => l10n.aiClaudeConsentDataBody,
        chatgpt => l10n.aiChatGptConsentDataBody,
      };
  String usageBody(AppLocalizations l10n) => switch (this) {
        gemini => l10n.aiGeminiConsentTrainingBody,
        claude => l10n.aiClaudeConsentUsageBody,
        chatgpt => l10n.aiChatGptConsentUsageBody,
      };

  String savedKey(AppSettingsController s) =>
      switch (this) {
        gemini => s.geminiApiKey,
        claude => s.claudeApiKey,
        chatgpt => s.chatGptApiKey,
      } ??
      '';
  bool isEnabled(AppSettingsController s) => switch (this) {
        gemini => s.geminiEnabled,
        claude => s.claudeEnabled,
        chatgpt => s.chatGptEnabled,
      };
  bool consentGiven(AppSettingsController s) => switch (this) {
        gemini => s.geminiPrivacyConsentAccepted,
        claude => s.claudePrivacyConsentAccepted,
        chatgpt => s.chatGptPrivacyConsentAccepted,
      };

  Future<void> giveConsent(AppSettingsController s) => switch (this) {
        gemini => s.acceptGeminiPrivacyConsent(),
        claude => s.acceptClaudePrivacyConsent(),
        chatgpt => s.acceptChatGptPrivacyConsent(),
      };
  Future<void> saveKey(AppSettingsController s, String? key) => switch (this) {
        gemini => s.setGeminiApiKey(key),
        claude => s.setClaudeApiKey(key),
        chatgpt => s.setChatGptApiKey(key),
      };
  Future<void> setEnabled(AppSettingsController s, bool enabled) => switch (this) {
        gemini => s.setGeminiEnabled(enabled),
        claude => s.setClaudeEnabled(enabled),
        chatgpt => s.setChatGptEnabled(enabled),
      };
  Future<({String? errorCode, String? detail})> verify(String key) => switch (this) {
        gemini => GeminiReceiptService.verifyKey(key),
        claude => ClaudeReceiptService.verifyKey(key),
        chatgpt => ChatGptReceiptService.verifyKey(key),
      };
}

/// **Full-screen** setup of a service used with the user's own API key:
/// - **Step 1 / 2** (first time only): what leaves the device, how the provider
///   uses it, and 18+ consent
/// - **Step 2 / 2** (or direct screen when editing): key, link to the provider's
///   portal, on/off switch and removal
class ApiKeySetupScreen extends StatefulWidget {
  const ApiKeySetupScreen({
    super.key,
    required this.settings,
    required this.provider,
  });

  final AppSettingsController settings;
  final ApiKeyProvider provider;

  @override
  State<ApiKeySetupScreen> createState() =>
      _ApiKeySetupScreenState();
}

class _ApiKeySetupScreenState extends State<ApiKeySetupScreen> {
  ApiKeyProvider get _provider => widget.provider;
  bool get _hasKey => _provider.savedKey(widget.settings).isNotEmpty;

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
    _needsConsentStep = !_provider.consentGiven(widget.settings);
    _step = _needsConsentStep ? 0 : 1;
    _keyCtrl = TextEditingController(text: _provider.savedKey(widget.settings));
    _enabledDraft = !_hasKey || _provider.isEnabled(widget.settings);
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _acceptConsentAndContinue() async {
    if (!_consentChecked) return;
    HapticFeedback.mediumImpact();
    await _provider.giveConsent(widget.settings);
    if (!mounted) return;
    setState(() => _step = 1);
  }

  Future<void> _saveKey() async {
    final String clean = _keyCtrl.text.trim();
    if (clean.isEmpty || _check == KeyCheckStatus.checking) return;
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    // Turning it off with the same key: nothing to check.
    if (!_enabledDraft && clean == _provider.savedKey(widget.settings)) {
      await _storeKey();
      if (mounted) Navigator.of(context).pop();
      return;
    }

    final int run = ++_checkRun;
    setState(() => _check = KeyCheckStatus.checking);
    // The animation stays readable even when the answer comes at once.
    final (({String? errorCode, String? detail}) result, _) = await (
      _provider.verify(clean),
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
      // Without a connection the detail is a system message, not the provider's.
      _checkDetail = result.errorCode == 'network' ? null : result.detail;
    });
  }

  Future<void> _storeKey() async {
    await _provider.saveKey(widget.settings, _keyCtrl.text.trim());
    await _provider.setEnabled(widget.settings, _enabledDraft);
  }

  Future<void> _storeUncheckedKey() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    await _storeKey();
    if (!mounted) return;
    showAppToast(
      context,
      l10n.aiKeySavedToast(_provider.name),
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
    await _provider.saveKey(widget.settings, null);
    if (!mounted) return;
    showAppToast(context, l10n.aiKeyRemovedToast(_provider.name));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double progress = _needsConsentStep ? (_step == 0 ? 0.5 : 1.0) : 1.0;

    return ProviderSetupScaffold(
      progress: progress,
      progressLabel: _needsConsentStep
          ? '0${_step + 1} / 02'
          : _provider.name.toUpperCase(),
      onBack: () {
        if (_check != null && !_check!.accepted) {
          _backToKey();
        } else if (_check == null && _step == 1 && _needsConsentStep) {
          setState(() => _step = 0);
        } else {
          Navigator.of(context).pop();
        }
      },
      body: _check != null
          ? _buildCheck(l10n)
          : _step == 0
              ? _buildConsentStep(context, l10n, scheme, textTheme)
              : _buildKeyStep(context, l10n, scheme, textTheme),
      actions: _check != null
          ? _checkActions(l10n)
          : _step == 0
              ? <Widget>[
                  FilledButton(
                    onPressed:
                        _consentChecked ? _acceptConsentAndContinue : null,
                    child: Text(l10n.aiGeminiConsentAcceptButton),
                  ),
                ]
              : <Widget>[
                  FilledButton(
                    onPressed:
                        _keyCtrl.text.trim().isNotEmpty ? _saveKey : null,
                    child: Text(l10n.commonSave),
                  ),
                  if (_hasKey)
                    TextButton(
                      onPressed: _removeKey,
                      child: Text(
                        l10n.aiRemoveKeyAction,
                        style: TextStyle(
                          color: AppTheme.expenseColor(scheme.brightness),
                        ),
                      ),
                    ),
                ],
    );
  }

  Widget _buildCheck(AppLocalizations l10n) {
    final String name = _provider.name;
    final String company = _provider.company;
    final (String title, String body) = switch (_check!) {
      KeyCheckStatus.checking => (
          l10n.aiKeyCheckingTitle,
          l10n.aiKeyCheckingBody(name),
        ),
      KeyCheckStatus.working => (
          l10n.aiKeyWorkingTitle,
          l10n.aiKeyWorkingBody(name),
        ),
      KeyCheckStatus.quota => (
          l10n.aiKeyQuotaTitle,
          l10n.aiKeyQuotaBody(company),
        ),
      KeyCheckStatus.noCredit => (
          l10n.aiKeyNoCreditTitle,
          l10n.aiKeyNoCreditBody(company),
        ),
      KeyCheckStatus.rejected => (
          l10n.aiKeyRejectedTitle,
          l10n.aiKeyRejectedBody(company),
        ),
      KeyCheckStatus.unreachable => (
          l10n.aiKeyUnreachableTitle,
          l10n.aiKeyUnreachableBody(name),
        ),
    };
    return KeyCheckView(
      status: _check!,
      engine: _provider.engine,
      title: title,
      body: body,
      detail: _checkDetail == null ? null : '$company: $_checkDetail',
    );
  }

  List<Widget> _checkActions(AppLocalizations l10n) {
    return switch (_check!) {
        KeyCheckStatus.checking => <Widget>[
            TextButton(onPressed: _backToKey, child: Text(l10n.commonCancel)),
          ],
        KeyCheckStatus.working ||
        KeyCheckStatus.quota ||
        KeyCheckStatus.noCredit => <Widget>[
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
            TextButton(
              onPressed: _storeUncheckedKey,
              child: Text(l10n.aiKeySaveAnywayAction),
            ),
          ],
      };
  }

  Widget _buildConsentStep(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme,
    TextTheme textTheme,
  ) {
    return ListView(
      key: const ValueKey<String>('step-consent'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: <Widget>[
        ProviderSetupHeader(
          engine: _provider.engine,
          eyebrow: '${_provider.fullName.toUpperCase()} · PRIVACY',
          title: l10n.aiGeminiConsentTitle,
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
                _provider.dataBody(l10n),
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
                l10n.aiConsentUsageHeading(_provider.company),
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _provider.usageBody(l10n),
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
            title: l10n.aiTermsLinkLabel(_provider.company),
            onTap: () => NativeFileService.openExternalUrl(_provider.termsUrl),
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
                      l10n.aiConsentCheckbox(_provider.company),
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
      key: const ValueKey<String>('step-key'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: <Widget>[
        ProviderSetupHeader(
          engine: _provider.engine,
          eyebrow: '${_provider.fullName.toUpperCase()} · API KEY',
          title: _hasKey
              ? l10n.aiEditProviderTitle(_provider.name)
              : l10n.aiConfigureProviderTitle(_provider.name),
        ),
        const SizedBox(height: 10),
        Text(
          _provider.guide(l10n),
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
                  hintText: _provider.keyHint,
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
            title: _provider.portalLabel,
            subtitle: _provider.portalUrl.replaceFirst('https://', ''),
            onTap: () => NativeFileService.openExternalUrl(_provider.portalUrl),
          ),
        ),

        if (_hasKey) ...<Widget>[
          const SizedBox(height: 14),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: AppleListRow(
              icon: PixiiIcons.sparkles,
              leadingIcon: ReceiptEngineIcon(
                engine: _provider.engine,
                size: 19,
              ),
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.aiEnableProviderRow(_provider.name),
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
