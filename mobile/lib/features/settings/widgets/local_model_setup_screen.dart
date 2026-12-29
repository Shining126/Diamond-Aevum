import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/receipt_engine.dart';
import '../../../core/services/local_receipt_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/receipt_engine_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'key_check_view.dart';
import 'provider_setup_scaffold.dart';

/// Full-screen setup of the user's own model: address, optional key and model,
/// chosen from those the server offers. It is tried before being saved.
class LocalModelSetupScreen extends StatefulWidget {
  const LocalModelSetupScreen({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  State<LocalModelSetupScreen> createState() => _LocalModelSetupScreenState();
}

class _LocalModelSetupScreenState extends State<LocalModelSetupScreen> {
  late final TextEditingController _address;
  late final TextEditingController _key;
  late final TextEditingController _model;
  late bool _enabled;

  bool _obscureKey = true;
  bool _searching = false;
  List<String> _models = const <String>[];

  /// Shown under the address.
  String? _addressError;

  /// `null` while the fields are being filled in.
  KeyCheckStatus? _check;
  String? _errorCode;
  String? _detail;
  int _run = 0;

  bool get _configured => widget.settings.localModel != null;

  LocalModelConfig get _config => LocalModelConfig(
        address: _address.text.trim(),
        model: _model.text.trim(),
        apiKey: _key.text.trim(),
      );

  @override
  void initState() {
    super.initState();
    final LocalModelConfig? saved = widget.settings.localModel;
    _address = TextEditingController(text: saved?.address ?? '');
    _key = TextEditingController(text: saved?.apiKey ?? '');
    _model = TextEditingController(text: saved?.model ?? '');
    _enabled = !_configured || widget.settings.localModelEnabled;
  }

  @override
  void dispose() {
    _address.dispose();
    _key.dispose();
    _model.dispose();
    super.dispose();
  }

  String _message(AppLocalizations l10n, String? code) => switch (code) {
        'address_invalid' => l10n.localModelAddressInvalid,
        'address_needs_https' => l10n.localModelAddressHttps,
        'invalid_key' => l10n.localModelKeyRejected,
        'model_missing' => l10n.localModelMissing,
        'no_vision' => l10n.localModelNoVision,
        'network' => l10n.localModelUnreachableBody,
        _ => l10n.localModelIncompatible,
      };

  bool _checkAddress(AppLocalizations l10n) {
    final String? code =
        LocalReceiptService.parseAddress(_address.text).errorCode;
    setState(() => _addressError = code == null ? null : _message(l10n, code));
    return code == null;
  }

  Future<void> _findModels() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    HapticFeedback.selectionClick();
    if (!_checkAddress(l10n)) return;
    final int run = ++_run;
    setState(() {
      _searching = true;
      _models = const <String>[];
    });
    final ({List<String> models, String? errorCode, String? detail}) found =
        await LocalReceiptService.listModels(_config);
    if (!mounted || run != _run) return;
    setState(() {
      _searching = false;
      _models = found.models;
      _addressError = found.errorCode != null
          // Here "not found" is about the address, not a model.
          ? _message(
              l10n,
              found.errorCode == 'model_missing'
                  ? 'not_compatible'
                  : found.errorCode,
            )
          : found.models.isEmpty
              ? l10n.localModelNoneFound
              : null;
      if (found.models.length == 1) _model.text = found.models.single;
    });
  }

  Future<void> _save() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    if (!_checkAddress(l10n)) return;
    HapticFeedback.mediumImpact();
    if (!_enabled) {
      await _store();
      if (mounted) Navigator.of(context).pop();
      return;
    }
    final int run = ++_run;
    setState(() {
      _searching = false;
      _check = KeyCheckStatus.checking;
    });
    final (({String? errorCode, String? detail}) result, _) = await (
      LocalReceiptService.verify(_config),
      Future<void>.delayed(const Duration(milliseconds: 900)),
    ).wait;
    if (!mounted || run != _run) return;
    if (result.errorCode == null) await _store();
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _errorCode = result.errorCode;
      _detail = result.detail;
      _check = switch (result.errorCode) {
        null => KeyCheckStatus.working,
        'network' || 'server_overload' || 'quota' => KeyCheckStatus.unreachable,
        _ => KeyCheckStatus.rejected,
      };
    });
  }

  Future<void> _store() async {
    await widget.settings.setLocalModel(_config);
    await widget.settings.setLocalModelEnabled(_enabled);
  }

  Future<void> _storeUnchecked() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    await _store();
    if (!mounted) return;
    showAppToast(context, l10n.localModelSavedToast, icon: PixiiIcons.check);
    Navigator.of(context).pop();
  }

  Future<void> _remove() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    HapticFeedback.selectionClick();
    await widget.settings.setLocalModel(null);
    if (!mounted) return;
    showAppToast(context, l10n.localModelRemovedToast);
    Navigator.of(context).pop();
  }

  void _backToFields() {
    _run++;
    setState(() => _check = null);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return ProviderSetupScaffold(
      progress: 1,
      progressLabel: l10n.localModelShort.toUpperCase(),
      onBack: () {
        if (_check != null && !_check!.accepted) {
          _backToFields();
        } else {
          Navigator.of(context).pop();
        }
      },
      body: _check != null ? _buildCheck(l10n) : _buildFields(l10n, scheme),
      actions: switch (_check) {
        null => <Widget>[
            FilledButton(
              onPressed: _address.text.trim().isEmpty ||
                      _model.text.trim().isEmpty
                  ? null
                  : _save,
              child: Text(l10n.commonSave),
            ),
            if (_configured)
              TextButton(
                onPressed: _remove,
                child: Text(
                  l10n.localModelRemoveAction,
                  style: TextStyle(
                    color: AppTheme.expenseColor(scheme.brightness),
                  ),
                ),
              ),
          ],
        KeyCheckStatus.checking => <Widget>[
            TextButton(
              onPressed: _backToFields,
              child: Text(l10n.commonCancel),
            ),
          ],
        KeyCheckStatus.unreachable => <Widget>[
            FilledButton(
              onPressed: _save,
              child: Text(l10n.aiKeyRetryAction),
            ),
            TextButton(
              onPressed: _storeUnchecked,
              child: Text(l10n.aiKeySaveAnywayAction),
            ),
          ],
        KeyCheckStatus.rejected => <Widget>[
            FilledButton(
              onPressed: _backToFields,
              child: Text(l10n.localModelFixAction),
            ),
          ],
        _ => <Widget>[
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.commonDone),
            ),
          ],
      },
    );
  }

  Widget _buildCheck(AppLocalizations l10n) {
    final (String title, String body) = switch (_check!) {
      KeyCheckStatus.checking => (
          l10n.localModelCheckingTitle,
          l10n.localModelCheckingBody,
        ),
      KeyCheckStatus.rejected => (
          l10n.localModelFailedTitle,
          _message(l10n, _errorCode),
        ),
      KeyCheckStatus.unreachable => (
          l10n.localModelUnreachableTitle,
          l10n.localModelUnreachableBody,
        ),
      _ => (
          l10n.localModelWorkingTitle,
          l10n.aiKeyWorkingBody(_model.text.trim()),
        ),
    };
    return KeyCheckView(
      status: _check!,
      engine: ReceiptScanEngine.local,
      title: title,
      body: body,
      detail: _detail,
    );
  }

  Widget _buildFields(AppLocalizations l10n, ColorScheme scheme) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final TextStyle? label = textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final TextStyle? note = textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      height: 1.45,
    );
    return ListView(
      key: const ValueKey<String>('local-model-fields'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: <Widget>[
        ProviderSetupHeader(
          engine: ReceiptScanEngine.local,
          eyebrow: 'OLLAMA · LM STUDIO · LLAMA.CPP',
          title: l10n.localModelName,
        ),
        const SizedBox(height: 10),
        Text(l10n.localModelIntro, style: note),
        const SizedBox(height: 20),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(l10n.localModelAddressLabel, style: label),
              const SizedBox(height: 8),
              TextField(
                key: const ValueKey<String>('local-address'),
                controller: _address,
                autocorrect: false,
                enableSuggestions: false,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() => _addressError = null),
                decoration: InputDecoration(
                  hintText: '192.168.1.10:11434',
                  prefixIcon: Icon(PixiiIcons.link, size: 18),
                  errorText: _addressError,
                  errorMaxLines: 4,
                ),
              ),
              const SizedBox(height: 16),
              Text(l10n.localModelKeyLabel, style: label),
              const SizedBox(height: 8),
              TextField(
                controller: _key,
                obscureText: _obscureKey,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  prefixIcon: Icon(PixiiIcons.lock, size: 18),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscureKey = !_obscureKey),
                    icon: Icon(
                      _obscureKey ? PixiiIcons.eye : PixiiIcons.eyeSlash,
                      size: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(l10n.localModelModelLabel, style: label),
              const SizedBox(height: 8),
              TextField(
                key: const ValueKey<String>('local-model'),
                controller: _model,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: l10n.localModelModelHint,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.all(14),
                    child: ReceiptEngineIcon(
                      engine: ReceiptScanEngine.local,
                      size: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _searching || _address.text.trim().isEmpty
                      ? null
                      : _findModels,
                  icon: _searching
                      ? const SizedBox.square(
                          dimension: 15,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(PixiiIcons.search, size: 16),
                  label: Text(l10n.localModelFindAction),
                ),
              ),
              for (final String m in _models)
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _model.text = m);
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 11),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            m,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        if (m == _model.text.trim())
                          Icon(
                            PixiiIcons.check,
                            size: 18,
                            color: scheme.primary,
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (_configured) ...<Widget>[
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: AppleListRow(
              icon: PixiiIcons.server,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.aiEnableProviderRow(l10n.localModelName),
              trailing: Switch.adaptive(
                value: _enabled,
                onChanged: (bool v) {
                  HapticFeedback.selectionClick();
                  setState(() => _enabled = v);
                },
              ),
              onTap: () => setState(() => _enabled = !_enabled),
            ),
          ),
          const SizedBox(height: 14),
        ],
        Text(l10n.localModelHelp, style: note?.copyWith(fontSize: 13)),
      ],
    );
  }
}
