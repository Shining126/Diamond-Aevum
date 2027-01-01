import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_version.dart';
import '../../core/config/site.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_file_service.dart';
import '../../core/services/site_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/success_check.dart';
import '../../l10n/app_localizations.dart';

/// Writes an email to the developer; without a mail app it copies the address.
Future<void> _writeEmail(BuildContext context) async {
  if (await NativeFileService.writeEmail(
    Site.email,
    'Diamond-Aevum ${AppVersion.tag}',
  )) {
    return;
  }
  await Clipboard.setData(const ClipboardData(text: Site.email));
  if (!context.mounted) return;
  showAppToast(
    context,
    AppLocalizations.of(context).emailCopiedToast,
    icon: PixiiIcons.mail,
  );
}

/// Writes a private message to the developer.
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  static const int _maxMessage = 2000;
  static const int _maxEmail = 254;
  static final RegExp _emailShape = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final TextEditingController _message = TextEditingController();
  final TextEditingController _email = TextEditingController();
  String _system = '';
  bool _sending = false;
  FeedbackOutcome? _outcome;

  @override
  void initState() {
    super.initState();
    SiteService.systemLabel().then((String label) {
      if (mounted) setState(() => _system = label);
    });
  }

  @override
  void dispose() {
    _message.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending) return;
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    final String email = _email.text.trim();
    if (email.isNotEmpty && !_emailShape.hasMatch(email)) {
      setState(() => _outcome = FeedbackOutcome.invalidEmail);
      return;
    }
    setState(() {
      _sending = true;
      _outcome = null;
    });
    final FeedbackOutcome outcome = await SiteService.sendFeedback(
      message: _message.text,
      email: email,
      lang: Localizations.localeOf(context).languageCode,
      system: _system,
    );
    if (!mounted) return;
    if (outcome == FeedbackOutcome.sent) HapticFeedback.mediumImpact();
    setState(() {
      _sending = false;
      _outcome = outcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool sent = _outcome == FeedbackOutcome.sent;
    final String? error = switch (_outcome) {
      FeedbackOutcome.tooMany => l10n.feedbackErrorTooMany,
      FeedbackOutcome.failed => l10n.feedbackErrorFailed,
      _ => null,
    };

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: l10n.commonBack,
                    icon: Icon(PixiiIcons.arrowLeft, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: scheme.surfaceContainerHigh,
                    ),
                  ),
                ),
              ),
              Expanded(child: sent ? _buildSent(l10n) : _buildForm(l10n)),
              // Next to the button, so it is never out of sight.
              if (error != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 8, 22, 4),
                  child: Text(
                    error,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.expenseColor(scheme.brightness),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                child: sent
                    ? FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(l10n.commonDone),
                      )
                    : FilledButton(
                        onPressed: _sending || _message.text.trim().isEmpty
                            ? null
                            : _send,
                        child: _sending
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                ),
                              )
                            : Text(l10n.feedbackSend),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final TextStyle? label = textTheme.labelMedium?.copyWith(
      fontWeight: FontWeight.w600,
      color: scheme.onSurfaceVariant,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      children: <Widget>[
        Text(
          l10n.feedbackRowTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.feedbackIntro,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(l10n.feedbackMessageLabel, style: label),
              const SizedBox(height: 8),
              TextField(
                controller: _message,
                enabled: !_sending,
                minLines: 5,
                maxLines: 10,
                maxLength: _maxMessage,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(hintText: l10n.feedbackMessageHint),
              ),
              const SizedBox(height: 10),
              Text(
                '${l10n.feedbackEmailLabel} · ${l10n.commonOptional}',
                style: label,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _email,
                enabled: !_sending,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                inputFormatters: <TextInputFormatter>[
                  LengthLimitingTextInputFormatter(_maxEmail),
                ],
                onChanged: (_) {
                  if (_outcome == FeedbackOutcome.invalidEmail) {
                    setState(() => _outcome = null);
                  }
                },
                decoration: InputDecoration(
                  hintText: l10n.feedbackEmailHint,
                  errorText: _outcome == FeedbackOutcome.invalidEmail
                      ? l10n.feedbackErrorEmail
                      : null,
                  errorMaxLines: 2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.feedbackAttached(
            <String>[AppVersion.tag, if (_system.isNotEmpty) _system]
                .join(', '),
          ),
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 16),
        AppleGroupedCard(
          tintSoft: true,
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.mail,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: Site.email,
            subtitle: l10n.emailRowSub,
            onTap: () => _writeEmail(context),
          ),
        ),
      ],
    );
  }

  Widget _buildSent(AppLocalizations l10n) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const SuccessCheck(size: 72),
            const SizedBox(height: 20),
            Text(
              l10n.feedbackSentTitle,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.feedbackSentBody,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
