import 'dart:async';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_distribution.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/models/currencies.dart';
import '../../core/models/finance_models.dart';
import '../../core/services/native_security_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/adaptive_date_picker.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/biometric_icon.dart';
import '../../core/widgets/currency_picker.dart';
import '../../core/widgets/diamond_aevum_logo_3d.dart';
import '../../core/widgets/income_amount_slider.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/app_localizations.dart';
import '../profile/avatar_picker_sheet.dart';
import '../security/app_lock_screen.dart';
import '../settings/widgets/ai_receipts_sheet.dart';
import 'widgets/first_launch_intro.dart';
import 'widgets/receipt_scan_carousel.dart';
import 'widgets/step_progress_bar.dart';

/// Linear 10-step onboarding wizard (one focused topic per screen):
/// - Page 0: Welcome & quick language switcher
/// - Step 01/10: First name, last name & optional avatar
/// - Step 02/10: Gender
/// - Step 03/10: Date of birth
/// - Step 04/10: Email address
/// - Step 05/10: Primary income source, currency & estimated monthly income
/// - Step 06/10: Payday (`1–31` grid with live cycle preview)
/// - Step 07/10: Top spending categories
/// - Step 08/10: Receipt scanning (carousel + provider setup, OCR included)
/// - Step 09/10: Appearance (`Auto / Light / Dark`)
/// - Step 10/10: Passcode & Biometrics (optional final step)
class OnboardingWizardScreen extends StatefulWidget {
  const OnboardingWizardScreen({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<OnboardingWizardScreen> createState() => _OnboardingWizardScreenState();
}

class _OnboardingWizardScreenState extends State<OnboardingWizardScreen> {
  static const int _totalSteps = 10;
  static const List<String> _genderIds = <String>[
    'male',
    'female',
    'prefer_not',
  ];

  int _pageIndex = 0; // 0 = Welcome, 1..10 = Focused setup steps
  late bool _showIntro;
  late final TextEditingController _firstNameCtrl;
  late final TextEditingController _lastNameCtrl;
  late final TextEditingController _emailCtrl;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  DateTime? _birthDateDraft;
  String? _genderDraft;
  late String _incomeSourceDraft;
  late double _incomeAmountDraft;
  int? _paydayDraft;
  DeviceSecurityCapabilities _securityCaps =
      DeviceSecurityCapabilities.unsupported;

  @override
  void initState() {
    super.initState();
    final AppSettingsController s = widget.settings;
    _showIntro = !s.introSeen;
    // Recorded as soon as it starts: closing the app midway must not replay it.
    s.markIntroSeen();
    _firstNameCtrl = TextEditingController(text: s.firstName);
    _lastNameCtrl = TextEditingController(text: s.lastName);
    _emailCtrl = TextEditingController(text: s.email);
    _birthDateDraft = s.birthDate;
    // Options removed since the first setup have to be chosen again.
    _genderDraft = _genderIds.contains(s.gender) ? s.gender : null;
    _incomeSourceDraft = s.mainIncomeSource;
    _incomeAmountDraft = s.estimatedMonthlyIncome;
    _paydayDraft = s.onboardingCompleted ? s.paydayDay : null;
    NativeSecurityService.getCapabilities().then((
      DeviceSecurityCapabilities caps,
    ) {
      if (mounted) setState(() => _securityCaps = caps);
    });
  }

  String _biometricLabel(AppLocalizations l10n) {
    return switch (_securityCaps.biometryType) {
      'faceId' => 'Face ID',
      'touchId' => 'Touch ID',
      'fingerprint' => l10n.securityFingerprintLabel,
      _ => l10n.securityBiometricLabel,
    };
  }

  Future<void> _toggleWizardBiometrics(BuildContext context, bool enable) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!enable) {
      await widget.settings.setBiometricsEnabled(false);
      if (mounted) setState(() {});
      return;
    }
    final DeviceSecurityCapabilities fresh =
        await NativeSecurityService.getCapabilities();
    if (mounted) setState(() => _securityCaps = fresh);
    if (!context.mounted) return;
    if (!fresh.biometricsAvailable || !fresh.biometricsEnrolled) {
      showAppToast(
        context,
        l10n.securityBiometricNotEnrolledToast,
        icon: PixiiIcons.biometric,
      );
      return;
    }
    final bool ok = await NativeSecurityService.authenticate(
      reason: l10n.securityBiometricReason,
      cancelLabel: l10n.commonCancel,
    );
    if (ok) {
      await widget.settings.setBiometricsEnabled(true);
      if (mounted) setState(() {});
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduced motion: go straight to the welcome page.
    if (_showIntro && MediaQuery.disableAnimationsOf(context)) {
      _showIntro = false;
    }
  }

  void _finishIntro() {
    if (mounted) setState(() => _showIntro = false);
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _goTo(int next) {
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    setState(() => _pageIndex = next);
  }

  bool _canProceedFromStep(int step) {
    return switch (step) {
      1 =>
        _firstNameCtrl.text.trim().isNotEmpty &&
            _lastNameCtrl.text.trim().isNotEmpty,
      2 => _genderDraft != null && _genderDraft!.isNotEmpty,
      3 => _birthDateDraft != null,
      4 => _emailRegex.hasMatch(_emailCtrl.text.trim()),
      5 => _incomeSourceDraft.isNotEmpty && _incomeAmountDraft > 0,
      6 => _paydayDraft != null && _paydayDraft! >= 1 && _paydayDraft! <= 31,
      7 => widget.settings.topSpendingCategoryIds.isNotEmpty,
      _ => true,
    };
  }

  Future<void> _persistStepAndAdvance(int step) async {
    if (!_canProceedFromStep(step)) return;
    FocusScope.of(context).unfocus();
    switch (step) {
      case 1:
        await widget.settings.updateProfile(
          firstName: _firstNameCtrl.text,
          lastName: _lastNameCtrl.text,
        );
        _goTo(2);
      case 2:
        await widget.settings.updateProfile(gender: _genderDraft);
        _goTo(3);
      case 3:
        await widget.settings.updateProfile(
          birthDate: _birthDateDraft,
          clearBirthDate: _birthDateDraft == null,
        );
        _goTo(4);
      case 4:
        await widget.settings.updateProfile(email: _emailCtrl.text);
        _goTo(5);
      case 5:
        await widget.settings.updateIncomeSetup(
          mainIncomeSource: _incomeSourceDraft,
          estimatedMonthlyIncome: _incomeAmountDraft,
        );
        _goTo(6);
      case 6:
        await widget.settings.updateIncomeSetup(paydayDay: _paydayDraft);
        _goTo(7);
      case 7:
        _goTo(8);
      case 8:
        _goTo(9);
      case 9:
        _goTo(10);
      default:
        await _finishWizard();
    }
  }

  Future<void> _finishWizard() async {
    HapticFeedback.mediumImpact();
    FocusScope.of(context).unfocus();
    await widget.settings.updateProfile(
      firstName: _firstNameCtrl.text,
      lastName: _lastNameCtrl.text,
      gender: _genderDraft,
      birthDate: _birthDateDraft,
      clearBirthDate: _birthDateDraft == null,
      email: _emailCtrl.text,
    );
    await widget.settings.updateIncomeSetup(
      mainIncomeSource: _incomeSourceDraft,
      estimatedMonthlyIncome: _incomeAmountDraft,
      paydayDay: _paydayDraft ?? widget.settings.paydayDay,
    );
    await widget.settings.completeOnboarding();
  }

  /// Development shortcut, see [DevFlags.guestUser].
  Future<void> _enterAsGuest() async {
    HapticFeedback.heavyImpact();
    final AppSettingsController s = widget.settings;
    await s.updateProfile(
      firstName: 'Ospite',
      lastName: 'Test',
      gender: 'prefer_not',
      birthDate: DateTime(2000),
      email: 'ospite@example.com',
    );
    await s.updateIncomeSetup(
      mainIncomeSource: 'salary',
      estimatedMonthlyIncome: 1500,
      paydayDay: 15,
    );
    if (s.topSpendingCategoryIds.isEmpty) {
      await s.toggleTopSpendingCategory(
        widget.finance.categoriesByKind(TransactionKind.expense).first.id,
      );
    }
    await s.completeOnboarding();
  }

  Future<void> _pickBirthDate() async {
    final DateTime now = DateTime.now();
    final DateTime initial =
        _birthDateDraft ?? DateTime(now.year - 25, now.month, now.day);
    final DateTime? picked = await showAdaptiveDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _birthDateDraft = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget wizard = Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: _pageIndex == 0
                ? _buildWelcomePage(context)
                : _buildStepShell(context),
          ),
        ),
      ),
    );
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ExcludeSemantics(excluding: _showIntro, child: wizard),
        if (_showIntro) FirstLaunchIntro(onFinished: _finishIntro),
      ],
    );
  }

  Widget _buildWelcomePage(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      key: const ValueKey<String>('wizard-welcome'),
      builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - 32,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    _LanguageQuickPill(
                      currentCode: widget.settings.localeCode,
                      onChanged: widget.settings.setLocaleCode,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  child: Column(
                    children: <Widget>[
                      if (DevFlags.guestUser)
                        GuestLongPress(
                          onLongPress: _enterAsGuest,
                          child: const DiamondAevumLogo3D(size: 132),
                        )
                      else
                        const DiamondAevumLogo3D(size: 132),
                      const SizedBox(height: 16),
                      EditorialEyebrow('${l10n.appName} · ${l10n.appVersionTag}'),
                      const SizedBox(height: 8),
                      Text(
                        l10n.wizardWelcomeTitle,
                        textAlign: TextAlign.center,
                        style: textTheme.displaySmall?.copyWith(
                          fontSize: 36,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -1.1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Text(
                          l10n.wizardWelcomeSubtitle,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 15,
                      ),
                      child: _WelcomeHighlight(
                        icon: PixiiIcons.finance,
                        color: scheme.onSurface,
                        text: l10n.wizardStepIncomeSubtitle,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => _goTo(1),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              l10n.wizardStart,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(PixiiIcons.arrowRight, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepShell(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int step = _pageIndex;

    return Column(
      // Constant key: the header must survive step changes to animate them.
      key: const ValueKey<String>('wizard-steps'),
      children: <Widget>[
        // Linear header: Back button + segmented progress bar + monospace step index 01/10
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 20, 6),
          child: Row(
            children: <Widget>[
              IconButton(
                onPressed: () => _goTo(_pageIndex - 1),
                tooltip: l10n.commonBack,
                style: IconButton.styleFrom(
                  backgroundColor: scheme.surfaceContainerHigh,
                ),
                icon: Icon(PixiiIcons.arrowLeft, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: StepProgressBar(
                  step: step,
                  totalSteps: _totalSteps,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${step.toString().padLeft(2, '0')} / ${_totalSteps.toString().padLeft(2, '0')}',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            // The default layout centers short pages; keep every step at the top.
            layoutBuilder: (Widget? current, List<Widget> previous) => Stack(
              fit: StackFit.expand,
              children: <Widget>[...previous, ?current],
            ),
            child: SingleChildScrollView(
              key: ValueKey<int>(step),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: switch (step) {
                1 => _buildStepIdentity(context, l10n),
                2 => _buildStepGender(context, l10n),
                3 => _buildStepBirthDate(context, l10n),
                4 => _buildStepEmail(context, l10n),
                5 => _buildStepIncome(context, l10n),
                6 => _buildStepPayday(context, l10n),
                7 => _buildStepSpending(context, l10n),
                8 => _buildStepAiReceipts(context, l10n),
                9 => _buildStepAppearance(context, l10n),
                _ => _buildStepPasscode(context, l10n),
              },
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
          child: step == 8 && !widget.settings.isAnyReceiptScanningReady
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    FilledButton(
                      onPressed: _configureProviders,
                      child: Text(l10n.aiConfigureAction),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: () => _goTo(9),
                      child: Text(l10n.notificationsLaterButton),
                    ),
                  ],
                )
              : SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _canProceedFromStep(step)
                        ? () => _persistStepAndAdvance(step)
                        : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            step < _totalSteps
                                ? l10n.commonContinue
                                : l10n.wizardFinish,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          step < _totalSteps
                              ? PixiiIcons.arrowRight
                              : PixiiIcons.check,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Future<void> _configureProviders() async {
    HapticFeedback.selectionClick();
    final bool wasReady = widget.settings.isAnyReceiptScanningReady;
    await showAiReceiptsConfigScreen(
      context: context,
      settings: widget.settings,
    );
    if (!mounted) return;
    if (!wasReady && widget.settings.isAnyReceiptScanningReady) {
      _goTo(9); // Set up: nothing left to do here.
    } else {
      setState(() {});
    }
  }

  // ==================== STEP 1: FIRST & LAST NAME ====================
  Widget _buildStepIdentity(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Center(
          child: GestureDetector(
            onTap: () => showAvatarPickerSheet(
              context: context,
              settings: widget.settings,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                UserAvatar(
                  settings: widget.settings,
                  size: 76,
                  overrideInitials: _draftInitials(),
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: scheme.surface, width: 2),
                    ),
                    child: Icon(
                      PixiiIcons.camera,
                      size: 13,
                      color: scheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          l10n.wizardStepIdentityTitle,
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepIdentitySubtitle,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.wizardFirstName,
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _firstNameCtrl,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: l10n.wizardFirstNameHint,
                  prefixIcon: Icon(PixiiIcons.user, size: 18),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.wizardLastName,
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _lastNameCtrl,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: l10n.wizardLastNameHint,
                  prefixIcon: Icon(PixiiIcons.user, size: 18),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== STEP 2: GENDER ====================
  Widget _buildStepGender(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final List<({String id, String label})> genders =
        <({String id, String label})>[
      for (final String id in _genderIds)
        (
          id: id,
          label: switch (id) {
            'male' => l10n.wizardGenderMale,
            'female' => l10n.wizardGenderFemale,
            _ => l10n.wizardGenderPreferNot,
          },
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.wizardGender),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepGenderTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepGenderSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 26),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: List<Widget>.generate(genders.length, (int i) {
              final ({String id, String label}) g = genders[i];
              final bool selected = _genderDraft == g.id;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  InkWell(
                    onTap: () => setState(() => _genderDraft = g.id),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              g.label,
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                          Icon(
                            selected
                                ? PixiiIcons.checkCircle
                                : PixiiIcons.circle,
                            size: 20,
                            color: selected
                                ? scheme.onSurface
                                : scheme.onSurfaceVariant
                                    .withValues(alpha: 0.45),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (i < genders.length - 1)
                    Padding(
                      padding: const EdgeInsets.only(left: 18),
                      child: Divider(
                        height: 0.8,
                        thickness: 0.8,
                        color: scheme.outlineVariant,
                      ),
                    ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  // ==================== STEP 3: DATE OF BIRTH ====================
  Widget _buildStepBirthDate(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.wizardBirthDate),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepBirthTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepBirthSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.cake,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.wizardBirthDate,
            trailingText: _birthDateDraft != null
                ? DateFormat.yMMMd(localeName).format(_birthDateDraft!)
                : l10n.wizardBirthDateSelect,
            onTap: _pickBirthDate,
          ),
        ),
      ],
    );
  }

  // ==================== STEP 4: EMAIL ====================
  Widget _buildStepEmail(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.wizardEmail),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepEmailTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepEmailSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.wizardEmail,
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              AutofillGroup(
                child: TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const <String>[AutofillHints.email],
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: l10n.wizardEmailHint,
                    prefixIcon: Icon(PixiiIcons.mail, size: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== STEP 5: PRIMARY INCOME & ESTIMATED SALARY ====================
  Future<void> _pickCurrency() async {
    final AppCurrency old = widget.settings.currency;
    final AppCurrency? picked =
        await showCurrencyPicker(context: context, selected: old);
    if (picked == null || !mounted) return;
    await widget.settings.updateIncomeSetup(currencyCode: picked.code);
    if (!mounted) return;
    // The same income, expressed in the new currency.
    setState(() => _incomeAmountDraft =
        picked.fromEuros(_incomeAmountDraft / old.perEuro));
  }

  Widget _buildStepIncome(BuildContext context, AppLocalizations l10n) {
    final AppCurrency currency = widget.settings.currency;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final List<({String id, String label})> sources =
        <({String id, String label})>[
      (id: 'salary', label: l10n.incomeSourceSalary),
      (id: 'freelance', label: l10n.incomeSourceFreelance),
      (id: 'business', label: l10n.incomeSourceBusiness),
      (id: 'pension', label: l10n.incomeSourcePension),
      (id: 'other', label: l10n.incomeSourceOther),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.commonIncome),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepIncomeTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepIncomeSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 22),

        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.wizardMainIncomeSource,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final ({String id, String label}) src in sources)
                    ChoiceChip(
                      label: Text(src.label),
                      selected: _incomeSourceDraft == src.id,
                      onSelected: (_) =>
                          setState(() => _incomeSourceDraft = src.id),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                l10n.wizardCurrency,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _pickCurrency,
                child: Row(
                  children: <Widget>[
                    CurrencyFlag(currency: currency),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Text(
                        currency.name(
                          Localizations.localeOf(context).languageCode,
                        ),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      currency.symbol == currency.code
                          ? currency.code
                          : '${currency.code} ${currency.symbol}',
                      style: TextStyle(color: scheme.onSurfaceVariant),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      PixiiIcons.chevronRight,
                      size: 15,
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        AppleGroupedCard(
          child: IncomeAmountSlider(
            title: l10n.wizardEstimatedIncome,
            value: _incomeAmountDraft,
            currency: currency,
            onChanged: (double v) {
              setState(() => _incomeAmountDraft = v);
            },
          ),
        ),
      ],
    );
  }

  // ==================== STEP 6: PAYDAY (1–31 GRID) ====================
  Widget _buildStepPayday(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final PaydayCycle? previewCycle = _paydayDraft != null
        ? PaydayCycle.forDate(DateTime.now(), _paydayDraft!)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  EditorialEyebrow(l10n.financeCycleLabel),
                  const SizedBox(height: 6),
                  Text(
                    l10n.wizardStepPaydayTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.7,
                    ),
                  ),
                ],
              ),
            ),
            if (_paydayDraft != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      PixiiIcons.payday,
                      size: 14,
                      color: AppTheme.paydayAmber,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$_paydayDraft',
                      style: tabularAmountStyle(
                        const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.paydayAmber,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepPaydaySubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),

        if (previewCycle != null) ...<Widget>[
          AppleGroupedCard(
            tintSoft: true,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: <Widget>[
                Icon(
                  PixiiIcons.calendar,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${l10n.financeCycleLabel}: ${previewCycle.formatRange(localeName)}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        AppleGroupedCard(
          padding: const EdgeInsets.all(14),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1.15,
            ),
            itemCount: 31,
            itemBuilder: (BuildContext _, int index) {
              final int day = index + 1;
              final bool selected = day == _paydayDraft;
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _paydayDraft = day);
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? scheme.onSurface
                        : scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$day',
                    style: tabularAmountStyle(
                      TextStyle(
                        fontSize: 14,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? scheme.surface : scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ==================== STEP 7: TOP SPENDING CATEGORIES ====================
  Widget _buildStepSpending(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<FinanceCategory> expenseCategories =
        widget.finance.categoriesByKind(TransactionKind.expense);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.commonExpense),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepSpendingTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepSpendingSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 24),
        AppleGroupedCard(
          child: Wrap(
            spacing: 8,
            runSpacing: 10,
            children: <Widget>[
              for (final FinanceCategory cat in expenseCategories)
                Builder(
                  builder: (BuildContext context) {
                    final bool isSelected = widget
                        .settings.topSpendingCategoryIds
                        .contains(cat.id);
                    return FilterChip(
                      label: Text(
                        cat.localizedName(l10n),
                        style: TextStyle(
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: isSelected
                              ? scheme.onPrimary
                              : scheme.onSurface,
                        ),
                      ),
                      avatar: Icon(
                        PixiiIcons.resolveCategory(cat.iconKey),
                        size: 16,
                        color: isSelected ? scheme.onPrimary : cat.color,
                      ),
                      selected: isSelected,
                      onSelected: (_) =>
                          widget.settings.toggleTopSpendingCategory(cat.id),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== STEP 10: PASSCODE & BIOMETRICS (OPTIONAL) ====================
  Widget _buildStepPasscode(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool hasPin = widget.settings.hasPasscode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(
          '${l10n.securitySectionTitle} · ${l10n.commonOptional}',
        ),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepPasscodeTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepPasscodeSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: <Widget>[
              Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  hasPin ? PixiiIcons.lockShield : PixiiIcons.lock,
                  size: 28,
                  color: hasPin
                      ? AppTheme.incomeColor(scheme.brightness)
                      : scheme.onSurface,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                hasPin
                    ? '${l10n.securityPasscodeActive} · ${l10n.securityPinDigitsOption(widget.settings.passcodeLength)}'
                    : l10n.securityPasscodeNotSet,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () async {
                    if (hasPin) {
                      final bool verified = await showPasscodeVerifySheet(
                        context: context,
                        settings: widget.settings,
                        titleOverride: l10n.securityVerifyCurrentPinTitle,
                      );
                      if (!verified || !context.mounted) return;
                    }
                    final String? pin = await showPasscodeSetupSheet(
                      context: context,
                      titleOverride:
                          hasPin ? l10n.securityChangePasscode : null,
                      initialLength: widget.settings.passcodeLength,
                    );
                    if (pin != null) {
                      await widget.settings.setPasscode(pin);
                      if (mounted) setState(() {});
                    }
                  },
                  child: Text(
                    hasPin
                        ? l10n.securityChangePasscode
                        : l10n.securitySetPasscode,
                  ),
                ),
              ),
              if (hasPin) ...<Widget>[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () async {
                    final bool verified = await showPasscodeVerifySheet(
                      context: context,
                      settings: widget.settings,
                      titleOverride: l10n.securityVerifyToRemoveTitle,
                    );
                    if (!verified || !context.mounted) return;
                    await widget.settings.setPasscode(null);
                    if (mounted) setState(() {});
                  },
                  child: Text(
                    l10n.securityRemovePasscode,
                    style: TextStyle(
                      color: AppTheme.expenseColor(scheme.brightness),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (hasPin) ...<Widget>[
          const SizedBox(height: 14),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                AppleListRow(
                  icon: PixiiIcons.clock,
                  iconColor: scheme.onSurface,
                  useMonochromeIcon: true,
                  title: l10n.securityTimeoutRow,
                  trailingText: formatPasscodeTimeoutLabel(
                    l10n,
                    widget.settings.passcodeTimeoutSeconds,
                  ),
                  showDivider: _securityCaps.biometricsSupported ||
                      _securityCaps.biometricsAvailable,
                  onTap: () async {
                    final int? picked = await showPasscodeTimeoutSheet(
                      context: context,
                      currentSeconds: widget.settings.passcodeTimeoutSeconds,
                    );
                    if (picked != null) {
                      await widget.settings.setPasscodeTimeoutSeconds(picked);
                      if (mounted) setState(() {});
                    }
                  },
                ),
                if (_securityCaps.biometricsSupported ||
                    _securityCaps.biometricsAvailable)
                  AppleListRow(
                    icon: PixiiIcons.biometric,
                    leadingIcon: BiometricIcon(
                      biometryType: _securityCaps.biometryType,
                      size: 19,
                      color: scheme.onSurface,
                    ),
                    iconColor: scheme.onSurface,
                    useMonochromeIcon: true,
                    title: _biometricLabel(l10n),
                    subtitle: l10n.securityBiometricSub,
                    trailing: Switch.adaptive(
                      value: widget.settings.biometricsEnabled,
                      onChanged: (bool v) =>
                          _toggleWizardBiometrics(context, v),
                    ),
                    onTap: () => _toggleWizardBiometrics(
                      context,
                      !widget.settings.biometricsEnabled,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ==================== STEP 8: AI RECEIPT SCANNING (CAROUSEL) ====================
  Widget _buildStepAiReceipts(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<String> activeProviders = <String>[
      if (widget.settings.ocrReceiptEnabled) 'OCR',
      if (widget.settings.isAiReceiptScanningReady) 'Gemini',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(
          '${l10n.wizardReceiptsEyebrow} · ${l10n.commonOptional}',
        ),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepAiTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 27,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepAiSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 22),

        const ReceiptScanCarousel(),

        if (activeProviders.isNotEmpty) ...<Widget>[
          const SizedBox(height: 16),
          AppleGroupedCard(
            padding: EdgeInsets.zero,
            child: AppleListRow(
              icon: PixiiIcons.checkCircle,
              iconColor: AppTheme.incomeColor(scheme.brightness),
              title: activeProviders.join(', '),
              subtitle: l10n.wizardProvidersActive,
              trailingText: l10n.commonEdit,
              onTap: _configureProviders,
            ),
          ),
        ],
      ],
    );
  }

  // ==================== STEP 9: APPEARANCE ====================
  Widget _buildStepAppearance(BuildContext context, AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow(l10n.settingsSectionAppearance),
        const SizedBox(height: 6),
        Text(
          l10n.wizardStepAppearanceTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepAppearanceSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.settingsThemeMode,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              AppleSegmentedControl<ThemeMode>(
                values: const <ThemeMode>[
                  ThemeMode.system,
                  ThemeMode.light,
                  ThemeMode.dark,
                ],
                selected: widget.settings.themeMode,
                labelBuilder: (ThemeMode m) => switch (m) {
                  ThemeMode.system => l10n.settingsThemeAuto,
                  ThemeMode.light => l10n.settingsThemeLight,
                  ThemeMode.dark => l10n.settingsThemeDark,
                },
                onChanged: widget.settings.setThemeMode,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _draftInitials() {
    final String f = _firstNameCtrl.text.trim();
    final String l = _lastNameCtrl.text.trim();
    if (f.isNotEmpty && l.isNotEmpty) return '${f[0]}${l[0]}'.toUpperCase();
    if (f.isNotEmpty) {
      return f.length >= 2 ? f.substring(0, 2).toUpperCase() : f.toUpperCase();
    }
    return '?';
  }
}

/// Long press for the 3D logo, which claims every gesture to be rotated: raw
/// pointer events are the only ones left to a parent.
@visibleForTesting
class GuestLongPress extends StatefulWidget {
  const GuestLongPress({
    super.key,
    required this.onLongPress,
    required this.child,
  });

  final VoidCallback onLongPress;
  final Widget child;

  @override
  State<GuestLongPress> createState() => _GuestLongPressState();
}

class _GuestLongPressState extends State<GuestLongPress> {
  Timer? _timer;
  Offset _start = Offset.zero;

  void _cancel() => _timer?.cancel();

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (PointerDownEvent e) {
        _cancel();
        _start = e.position;
        _timer = Timer(const Duration(milliseconds: 700), widget.onLongPress);
      },
      onPointerMove: (PointerMoveEvent e) {
        if ((e.position - _start).distance > 18) _cancel();
      },
      onPointerUp: (_) => _cancel(),
      onPointerCancel: (_) => _cancel(),
      child: widget.child,
    );
  }
}

class _WelcomeHighlight extends StatelessWidget {
  const _WelcomeHighlight({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.4,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _LanguageQuickPill extends StatelessWidget {
  const _LanguageQuickPill({
    required this.currentCode,
    required this.onChanged,
  });

  final String? currentCode;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String label = switch (currentCode) {
      'it' => 'IT',
      'en' => 'EN',
      'es' => 'ES',
      _ => Localizations.localeOf(context).languageCode.toUpperCase(),
    };

    return PopupMenuButton<String?>(
      onSelected: onChanged,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String?>>[
        const PopupMenuItem<String?>(value: 'it', child: Text('Italiano')),
        const PopupMenuItem<String?>(value: 'en', child: Text('English')),
        const PopupMenuItem<String?>(value: 'es', child: Text('Español')),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(PixiiIcons.globe, size: 15, color: scheme.onSurface),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
