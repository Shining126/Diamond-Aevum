import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_distribution.dart';
import '../models/currencies.dart';
import '../models/finance_view.dart';
import '../models/receipt_engine.dart';
import '../services/local_receipt_service.dart';
import '../services/native_security_service.dart';
import '../utils/amount_input_formatter.dart';

/// Persistent user preferences and security state controller for Diamond-Aevum:
/// manages profile metadata, payday cycle setup, estimated income, spending
/// priorities, theme palettes, language selection, receipt scanning preferences,
/// calendar sync configuration, and hardware-backed secret storage.
class AppSettingsController extends ChangeNotifier {
  static const String _keyOnboardingDone = 'onboarding_completed_v3';
  static const String _keyFirstName = 'user_first_name';
  static const String _keyLastName = 'user_last_name';
  static const String _keyGender = 'user_gender';
  static const String _keyBirthDate = 'user_birth_date';
  static const String _keyEmail = 'user_email';
  static const String _keyMainIncomeSource = 'main_income_source';
  static const String _keyEstimatedIncome = 'estimated_monthly_income';
  static const String _keyPaydayDay = 'payday_day';
  static const String _keyTopSpending = 'top_spending_categories';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyCurrency = 'currency_symbol';
  static const String _keyCurrencyCode = 'currency_code_v1';
  static const String _keyLocaleCode = 'app_locale_code';
  static const String _keyDebugMode = 'debug_mode_enabled';
  static const String _keyPaydayReminder = 'payday_reminder_enabled_v1';
  static const String _keyNotifPromptSeen = 'notification_prompt_seen_v1';
  static const String _keyIntroSeen = 'first_launch_intro_seen_v1';
  static const String _keyNotifDismissedForever =
      'notification_prompt_dismissed_forever_v1';
  static const String _keyNotifEnabled = 'notifications_enabled_v1';
  static const String _keyAutoCheckUpdates = 'android_auto_check_updates_v1';
  static const String _keyUsageCounting = 'usage_counting_v1';
  static const String _keyUsageInstall = 'usage_install_id_v1';
  static const String _keyUsageDay = 'usage_counted_day_v1';
  static const String _keyFinanceView = 'finance_view_v1';
  static const String _keyLightThemeId = 'app_light_theme_id_v1';
  static const String _keyDarkThemeId = 'app_dark_theme_id_v1';
  static const String _keyPasscodeHash = 'security_passcode_hash_v1';
  static const String _keyPasscodeLength = 'security_passcode_length_v1';
  static const String _keyPasscodeTimeout = 'security_passcode_timeout_v1';
  static const String _keyBiometricsEnabled = 'security_biometrics_v1';
  static const String _keyShakeToHide = 'security_shake_to_hide_v1';
  static const String _keyNotificationDetails =
      'security_notification_details_v1';
  static const String _keyWidgetAmounts = 'security_widget_amounts_v1';
  static const String _keyAmountsHidden = 'privacy_amounts_hidden_v1';
  static const String _keyAvatarPresetId = 'profile_avatar_preset_v1';
  static const String _keyAvatarImagePath = 'profile_avatar_image_path_v1';
  static const String _keyCameraAsked = 'perm_camera_asked_v1';
  static const String _keyCameraGranted = 'perm_camera_granted_v1';
  static const String _keyGalleryAsked = 'perm_gallery_asked_v1';
  static const String _keyGalleryGranted = 'perm_gallery_granted_v1';
  static const String _keyDebugDistribution = 'debug_android_distribution_v1';
  static const String _keyGeminiApiKey = 'ai_gemini_api_key_v1';
  static const String _keyGeminiEnabled = 'ai_gemini_enabled_v1';
  static const String _keyGeminiConsent = 'ai_gemini_privacy_consent_v2';
  static const String _keyGeminiConsentAt = 'ai_gemini_privacy_consent_at_v2';
  static const String _keyClaudeApiKey = 'ai_claude_api_key_v1';
  static const String _keyClaudeEnabled = 'ai_claude_enabled_v1';
  static const String _keyClaudeConsent = 'ai_claude_privacy_consent_v1';
  static const String _keyClaudeConsentAt = 'ai_claude_privacy_consent_at_v1';
  static const String _keyChatGptApiKey = 'ai_chatgpt_api_key_v1';
  static const String _keyChatGptEnabled = 'ai_chatgpt_enabled_v1';
  static const String _keyChatGptConsent = 'ai_chatgpt_privacy_consent_v1';
  static const String _keyChatGptConsentAt = 'ai_chatgpt_privacy_consent_at_v1';
  static const String _keyLocalAddress = 'ai_local_address_v1';
  static const String _keyLocalModel = 'ai_local_model_v1';
  static const String _keyLocalApiKey = 'ai_local_api_key_v1';
  static const String _keyLocalEnabled = 'ai_local_enabled_v1';
  static const String _keyOcrReceiptEnabled = 'receipt_ocr_enabled_v1';
  static const String _keyOcrActivatedOnce = 'receipt_ocr_activated_once_v1';
  static const String _keyOcrEnhanceImage = 'receipt_ocr_enhance_v1';
  static const String _keyPreferredReceiptEngine =
      'receipt_preferred_engine_v1';
  static const String _keyCalendarSyncEnabled = 'calendar_sync_enabled_v1';
  // Replaced by the choice in the event editor; still read as its default.
  static const String _keyCalendarTwoWaySync = 'calendar_two_way_sync_v1';
  static const String _keyNewEntryOnDevice = 'calendar_new_entry_on_device_v1';
  static const String _keyCalendarSelectedIds = 'calendar_selected_ids_v1';
  static const String _keyCalendarWriteId = 'calendar_write_id_v1';

  SharedPreferences? _prefs;

  bool _loaded = false;
  bool _onboardingCompleted = false;

  String _firstName = '';
  String _lastName = '';
  String _gender = '';
  DateTime? _birthDate;
  String _email = '';

  String _mainIncomeSource = 'salary';
  double _estimatedMonthlyIncome = 0;
  int _paydayDay = 15;
  List<String> _topSpendingCategoryIds = <String>[];

  ThemeMode _themeMode = ThemeMode.system;
  AppCurrency _currency = kCurrencies.first;
  String? _localeCode; // null = system language
  bool _debugMode = false;
  bool _notificationPromptSeen = false;
  bool _introSeen = false;
  bool _notificationPromptDismissedForever = false;
  bool _notificationPromptDeferredThisSession = false;
  bool _notificationsEnabled = false;
  bool _paydayReminderEnabled = true;
  bool _autoCheckUpdates = true;
  bool? _usageCounting;
  String? _usageInstallId;
  String? _usageCountedDay;
  FinanceView _financeView = FinanceView.columns;
  String _lightThemeId = 'default_light';
  String _darkThemeId = 'default_dark';
  String? _passcodeHash;
  int _passcodeLength = 4;
  int _passcodeTimeoutSeconds = 0; // 0 = Immediately on exit
  bool _biometricsEnabled = false;
  bool _shakeToHideEnabled = false;
  bool _notificationDetailsWithPasscode = false;
  bool _widgetAmountsWithPasscode = false;
  bool _amountsHidden = false;
  String? _avatarPresetId;
  String? _avatarImagePath;
  bool _cameraPermissionAsked = false;
  bool _cameraPermissionGranted = false;
  bool _galleryPermissionAsked = false;
  bool _galleryPermissionGranted = false;
  String? _debugDistributionOverride; // 'standalone' | 'playstore' | null
  String? _geminiApiKey;
  bool _geminiEnabled = true;
  bool _geminiPrivacyConsentAccepted = false;
  String? _geminiPrivacyConsentAt;
  String? _claudeApiKey;
  bool _claudeEnabled = true;
  bool _claudePrivacyConsentAccepted = false;
  String? _chatGptApiKey;
  bool _chatGptEnabled = true;
  bool _chatGptPrivacyConsentAccepted = false;
  LocalModelConfig? _localModel;
  bool _localModelEnabled = true;
  bool _ocrReceiptEnabled = false;
  bool _ocrEnhanceImage = true;
  ReceiptScanEngine _preferredReceiptEngine = ReceiptScanEngine.ocr;
  bool _calendarSyncEnabled = false;
  bool _newEntryOnDevice = true;
  List<String> _selectedCalendarIds = <String>[];
  String? _defaultWriteCalendarId;

  bool get isLoaded => _loaded;
  bool get onboardingCompleted => _onboardingCompleted;

  String get firstName => _firstName;
  String get lastName => _lastName;
  String get fullName => '$_firstName $_lastName'.trim();
  String get displayName {
    if (_firstName.trim().isNotEmpty) return _firstName.trim();
    if (_lastName.trim().isNotEmpty) return _lastName.trim();
    return 'Ospite';
  }

  String get gender => _gender;
  DateTime? get birthDate => _birthDate;
  String get email => _email;

  String get mainIncomeSource => _mainIncomeSource;
  double get estimatedMonthlyIncome => _estimatedMonthlyIncome;
  int get paydayDay => _paydayDay;
  List<String> get topSpendingCategoryIds =>
      List<String>.unmodifiable(_topSpendingCategoryIds);

  ThemeMode get themeMode => _themeMode;
  AppCurrency get currency => _currency;
  String get currencySymbol => _currency.symbol;
  String? get localeCode => _localeCode;
  Locale? get locale => _localeCode == null ? null : Locale(_localeCode!);
  bool get debugMode => _debugMode;
  bool get notificationPromptSeen => _notificationPromptSeen;
  bool get introSeen => _introSeen;
  bool get notificationPromptDismissedForever =>
      _notificationPromptDismissedForever;
  bool get shouldShowNotificationPrompt =>
      _onboardingCompleted &&
      !_notificationsEnabled &&
      !_notificationPromptDismissedForever &&
      !_notificationPromptDeferredThisSession;
  bool get notificationsEnabled => _notificationsEnabled;

  /// The user's choice; it has an effect only with [notificationsEnabled].
  bool get paydayReminderEnabled => _paydayReminderEnabled;
  bool get autoCheckUpdates => _autoCheckUpdates;

  /// Whether this installation may be counted among the active ones; null until
  /// the person has chosen.
  bool? get usageCounting => _usageCounting;

  /// Random number of this installation, which exists only while it is counted.
  String? get usageInstallId => _usageInstallId;

  /// Last day it was counted, `2027-01-31`.
  String? get usageCountedDay => _usageCountedDay;
  FinanceView get financeView => _financeView;
  String get lightThemeId => _lightThemeId;
  String get darkThemeId => _darkThemeId;
  bool get hasPasscode => _passcodeHash != null && _passcodeHash!.isNotEmpty;
  int get passcodeLength => _passcodeLength;
  int get passcodeTimeoutSeconds => _passcodeTimeoutSeconds;
  bool get biometricsEnabled => _biometricsEnabled;
  bool get shakeToHideEnabled => _shakeToHideEnabled;

  /// Whether notifications may show amounts and shops. With a passcode this is
  /// off until the user allows it; without one there is nothing to protect.
  bool get showNotificationDetails =>
      !hasPasscode || _notificationDetailsWithPasscode;

  /// The widget can be read without unlocking the app, so with a passcode it
  /// shows the amounts only if asked to.
  bool get showWidgetAmounts => !hasPasscode || _widgetAmountsWithPasscode;
  bool get amountsHidden => _amountsHidden;
  String? get avatarPresetId => _avatarPresetId;
  String? get avatarImagePath => _avatarImagePath;
  bool get cameraPermissionAsked => _cameraPermissionAsked;
  bool get cameraPermissionGranted => _cameraPermissionGranted;
  bool get galleryPermissionAsked => _galleryPermissionAsked;
  bool get galleryPermissionGranted => _galleryPermissionGranted;

  String? get geminiApiKey => _geminiApiKey;
  bool get hasGeminiApiKey =>
      _geminiApiKey != null && _geminiApiKey!.trim().isNotEmpty;
  bool get geminiEnabled => _geminiEnabled;
  bool get geminiPrivacyConsentAccepted => _geminiPrivacyConsentAccepted;
  String? get geminiPrivacyConsentAt => _geminiPrivacyConsentAt;

  String? get claudeApiKey => _claudeApiKey;
  bool get hasClaudeApiKey =>
      _claudeApiKey != null && _claudeApiKey!.trim().isNotEmpty;
  bool get claudeEnabled => _claudeEnabled;
  bool get claudePrivacyConsentAccepted => _claudePrivacyConsentAccepted;

  /// The user's own model, `null` until it is set up.
  String? get chatGptApiKey => _chatGptApiKey;
  bool get hasChatGptApiKey =>
      _chatGptApiKey != null && _chatGptApiKey!.trim().isNotEmpty;
  bool get chatGptEnabled => _chatGptEnabled;
  bool get chatGptPrivacyConsentAccepted => _chatGptPrivacyConsentAccepted;

  /// The user's own model, `null` until it is set up.
  LocalModelConfig? get localModel => _localModel;
  bool get localModelEnabled => _localModelEnabled;

  bool get ocrReceiptEnabled => _ocrReceiptEnabled;
  bool get ocrEnhanceImage => _ocrEnhanceImage;

  /// Engines set up and switched on, in the order they are listed.
  List<ReceiptScanEngine> get readyReceiptEngines => <ReceiptScanEngine>[
        if (_ocrReceiptEnabled) ReceiptScanEngine.ocr,
        if (hasGeminiApiKey && _geminiEnabled && _geminiPrivacyConsentAccepted)
          ReceiptScanEngine.gemini,
        if (hasClaudeApiKey && _claudeEnabled && _claudePrivacyConsentAccepted)
          ReceiptScanEngine.claude,
        if (hasChatGptApiKey && _chatGptEnabled && _chatGptPrivacyConsentAccepted)
          ReceiptScanEngine.chatgpt,
        if (_localModel != null && _localModelEnabled) ReceiptScanEngine.local,
      ];

  bool get isAnyReceiptScanningReady => readyReceiptEngines.isNotEmpty;

  /// The preferred engine, or the first one ready if that one is not.
  ReceiptScanEngine get effectiveReceiptEngine {
    final List<ReceiptScanEngine> ready = readyReceiptEngines;
    if (ready.isEmpty || ready.contains(_preferredReceiptEngine)) {
      return _preferredReceiptEngine;
    }
    return ready.first;
  }

  bool get calendarSyncEnabled => _calendarSyncEnabled;

  /// Last choice made in the event editor: a real event in the phone's
  /// calendar, or a checklist item that stays in the app.
  bool get newEntryOnDevice => _newEntryOnDevice;
  List<String> get selectedCalendarIds =>
      List<String>.unmodifiable(_selectedCalendarIds);
  String? get defaultWriteCalendarId => _defaultWriteCalendarId;

  /// Effective Android distribution channel:
  /// uses the compile-time `ANDROID_DISTRIBUTION` flag in production, with an
  /// optional runtime override when **Debug Mode** is active.
  AndroidDistributionChannel get effectiveAndroidDistribution {
    if (_debugMode && _debugDistributionOverride != null) {
      return _debugDistributionOverride == 'playstore'
          ? AndroidDistributionChannel.playstore
          : AndroidDistributionChannel.standalone;
    }
    return AppDistribution.buildChannel;
  }

  bool get isPlayStoreBuild =>
      effectiveAndroidDistribution == AndroidDistributionChannel.playstore;

  /// Displays the in-app "Updates" section only on standalone Android builds.
  bool get showStandaloneAndroidUpdates =>
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android &&
      !isPlayStoreBuild;

  String get initials {
    final String f = _firstName.trim();
    final String l = _lastName.trim();
    if (f.isNotEmpty && l.isNotEmpty) {
      return '${f[0]}${l[0]}'.toUpperCase();
    }
    if (f.isNotEmpty) {
      return f.length >= 2 ? f.substring(0, 2).toUpperCase() : f.toUpperCase();
    }
    if (l.isNotEmpty) {
      return l.length >= 2 ? l.substring(0, 2).toUpperCase() : l.toUpperCase();
    }
    return '?';
  }

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    await _clearSecretsLeftByPreviousInstall();
    _onboardingCompleted = _prefs?.getBool(_keyOnboardingDone) ?? false;

    _firstName = _prefs?.getString(_keyFirstName) ??
        _prefs?.getString('user_display_name') ??
        '';
    _lastName = _prefs?.getString(_keyLastName) ?? '';
    _gender = _prefs?.getString(_keyGender) ?? '';
    final String? rawBirth = _prefs?.getString(_keyBirthDate);
    _birthDate = rawBirth == null ? null : DateTime.tryParse(rawBirth);
    _email = _prefs?.getString(_keyEmail) ?? '';

    _mainIncomeSource = _prefs?.getString(_keyMainIncomeSource) ?? 'salary';
    _estimatedMonthlyIncome = _prefs?.getDouble(_keyEstimatedIncome) ?? 0;
    _paydayDay = (_prefs?.getInt(_keyPaydayDay) ?? 15).clamp(1, 31);
    _topSpendingCategoryIds =
        _prefs?.getStringList(_keyTopSpending) ?? <String>[];

    _setCurrency(resolveCurrency(
      code: _prefs?.getString(_keyCurrencyCode),
      symbol: _prefs?.getString(_keyCurrency),
    ));
    _localeCode = _prefs?.getString(_keyLocaleCode);
    _debugMode = _prefs?.getBool(_keyDebugMode) ?? false;
    _notificationPromptSeen = _prefs?.getBool(_keyNotifPromptSeen) ?? false;
    _introSeen = _prefs?.getBool(_keyIntroSeen) ?? false;
    _notificationPromptDismissedForever =
        _prefs?.getBool(_keyNotifDismissedForever) ?? false;
    _notificationsEnabled = _prefs?.getBool(_keyNotifEnabled) ?? false;
    _paydayReminderEnabled = _prefs?.getBool(_keyPaydayReminder) ?? true;
    _autoCheckUpdates = _prefs?.getBool(_keyAutoCheckUpdates) ?? true;
    _usageCounting = _prefs?.getBool(_keyUsageCounting);
    _usageInstallId = _prefs?.getString(_keyUsageInstall);
    _usageCountedDay = _prefs?.getString(_keyUsageDay);
    _financeView =
        FinanceView.values.asNameMap()[_prefs?.getString(_keyFinanceView)] ??
            FinanceView.columns;
    _lightThemeId = _prefs?.getString(_keyLightThemeId) ?? 'default_light';
    _darkThemeId = _prefs?.getString(_keyDarkThemeId) ?? 'default_dark';
    _passcodeHash =
        await NativeSecurityService.readSecureValue(_keyPasscodeHash);
    final String? legacyPasscodeHash = _prefs?.getString(_keyPasscodeHash);
    if ((_passcodeHash == null || _passcodeHash!.isEmpty) &&
        legacyPasscodeHash != null &&
        legacyPasscodeHash.isNotEmpty) {
      _passcodeHash = legacyPasscodeHash;
      if (await NativeSecurityService.writeSecureValue(
        _keyPasscodeHash,
        legacyPasscodeHash,
      )) {
        await _prefs?.remove(_keyPasscodeHash);
      }
    }
    _passcodeLength =
        (_prefs?.getInt(_keyPasscodeLength) ?? 4) == 6 ? 6 : 4;
    _passcodeTimeoutSeconds = _prefs?.getInt(_keyPasscodeTimeout) ?? 0;
    _biometricsEnabled = _prefs?.getBool(_keyBiometricsEnabled) ?? false;
    _shakeToHideEnabled = _prefs?.getBool(_keyShakeToHide) ?? false;
    _widgetAmountsWithPasscode = _prefs?.getBool(_keyWidgetAmounts) ?? false;
    _notificationDetailsWithPasscode =
        _prefs?.getBool(_keyNotificationDetails) ?? false;
    _amountsHidden = _prefs?.getBool(_keyAmountsHidden) ?? false;
    _avatarPresetId = _prefs?.getString(_keyAvatarPresetId);
    _avatarImagePath = _prefs?.getString(_keyAvatarImagePath);
    _cameraPermissionAsked = _prefs?.getBool(_keyCameraAsked) ?? false;
    _cameraPermissionGranted = _prefs?.getBool(_keyCameraGranted) ?? false;
    _galleryPermissionAsked = _prefs?.getBool(_keyGalleryAsked) ?? false;
    _galleryPermissionGranted = _prefs?.getBool(_keyGalleryGranted) ?? false;
    _debugDistributionOverride = _prefs?.getString(_keyDebugDistribution);
    _geminiApiKey =
        await NativeSecurityService.readSecureValue(_keyGeminiApiKey);
    final String? legacyGeminiKey = _prefs?.getString(_keyGeminiApiKey);
    if ((_geminiApiKey == null || _geminiApiKey!.isEmpty) &&
        legacyGeminiKey != null &&
        legacyGeminiKey.isNotEmpty) {
      _geminiApiKey = legacyGeminiKey;
      if (await NativeSecurityService.writeSecureValue(
        _keyGeminiApiKey,
        legacyGeminiKey,
      )) {
        await _prefs?.remove(_keyGeminiApiKey);
      }
    }
    _geminiEnabled = _prefs?.getBool(_keyGeminiEnabled) ?? true;
    _geminiPrivacyConsentAccepted =
        _prefs?.getBool(_keyGeminiConsent) ?? false;
    _geminiPrivacyConsentAt = _prefs?.getString(_keyGeminiConsentAt);
    _claudeApiKey = await _readSecret(_keyClaudeApiKey);
    _claudeEnabled = _prefs?.getBool(_keyClaudeEnabled) ?? true;
    _claudePrivacyConsentAccepted =
        _prefs?.getBool(_keyClaudeConsent) ?? false;
    _chatGptApiKey = await _readSecret(_keyChatGptApiKey);
    _chatGptEnabled = _prefs?.getBool(_keyChatGptEnabled) ?? true;
    _chatGptPrivacyConsentAccepted =
        _prefs?.getBool(_keyChatGptConsent) ?? false;
    final String? localAddress = _prefs?.getString(_keyLocalAddress);
    _localModel = localAddress == null
        ? null
        : LocalModelConfig(
            address: localAddress,
            model: _prefs?.getString(_keyLocalModel) ?? '',
            apiKey: await _readSecret(_keyLocalApiKey) ?? '',
          );
    _localModelEnabled = _prefs?.getBool(_keyLocalEnabled) ?? true;
    _ocrReceiptEnabled = _prefs?.getBool(_keyOcrReceiptEnabled) ?? false;
    _ocrEnhanceImage = _prefs?.getBool(_keyOcrEnhanceImage) ?? true;
    final String? engine = _prefs?.getString(_keyPreferredReceiptEngine);
    _preferredReceiptEngine = engine == 'ai'
        // Up to 0.4.6 Gemini was the only AI.
        ? ReceiptScanEngine.gemini
        : ReceiptScanEngine.values.asNameMap()[engine] ?? ReceiptScanEngine.ocr;
    _calendarSyncEnabled = _prefs?.getBool(_keyCalendarSyncEnabled) ?? false;
    _newEntryOnDevice = _prefs?.getBool(_keyNewEntryOnDevice) ??
        _prefs?.getBool(_keyCalendarTwoWaySync) ??
        true;
    _selectedCalendarIds =
        _prefs?.getStringList(_keyCalendarSelectedIds) ?? <String>[];
    _defaultWriteCalendarId = _prefs?.getString(_keyCalendarWriteId);

    final String savedMode = _prefs?.getString(_keyThemeMode) ?? 'system';
    _themeMode = switch (savedMode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    _loaded = true;
    notifyListeners();
  }

  static const List<String> _secretKeys = <String>[
    _keyPasscodeHash,
    _keyGeminiApiKey,
    _keyClaudeApiKey,
    _keyChatGptApiKey,
    _keyLocalApiKey,
  ];

  /// Secrets live in the system's secure storage; the preferences are used
  /// only where that is not available.
  Future<String?> _readSecret(String key) async =>
      await NativeSecurityService.readSecureValue(key) ??
      _prefs?.getString(key);

  Future<void> _writeSecret(String key, String value) async {
    if (value.isEmpty) {
      await NativeSecurityService.deleteSecureValue(key);
      await _prefs?.remove(key);
    } else if (await NativeSecurityService.writeSecureValue(key, value)) {
      await _prefs?.remove(key);
    } else {
      await _prefs?.setString(key, value);
    }
  }

  /// The iOS Keychain survives app uninstalls while preferences do not. On a fresh
  /// install (no stored preferences at all), removes any passcode or API key left
  /// by a previous installation. Updates keep their preferences, so are unaffected.
  Future<void> _clearSecretsLeftByPreviousInstall() async {
    if (_prefs == null || _prefs!.getKeys().isNotEmpty) return;
    for (final String key in _secretKeys) {
      final String? leftover = await NativeSecurityService.readSecureValue(key);
      if (leftover != null) {
        await NativeSecurityService.deleteSecureValue(key);
      }
    }
  }

  Future<void> updateProfile({
    String? firstName,
    String? lastName,
    String? gender,
    DateTime? birthDate,
    bool clearBirthDate = false,
    String? email,
  }) async {
    if (firstName != null) {
      _firstName = firstName.trim();
      await _prefs?.setString(_keyFirstName, _firstName);
    }
    if (lastName != null) {
      _lastName = lastName.trim();
      await _prefs?.setString(_keyLastName, _lastName);
    }
    if (gender != null) {
      _gender = gender;
      await _prefs?.setString(_keyGender, _gender);
    }
    if (clearBirthDate) {
      _birthDate = null;
      await _prefs?.remove(_keyBirthDate);
    } else if (birthDate != null) {
      _birthDate = birthDate;
      await _prefs?.setString(_keyBirthDate, birthDate.toIso8601String());
    }
    if (email != null) {
      _email = email.trim();
      await _prefs?.setString(_keyEmail, _email);
    }
    notifyListeners();
  }

  void _setCurrency(AppCurrency currency) {
    _currency = currency;
    currencyDecimals = currency.decimals;
  }

  Future<void> updateIncomeSetup({
    String? mainIncomeSource,
    double? estimatedMonthlyIncome,
    int? paydayDay,
    String? currencyCode,
  }) async {
    if (mainIncomeSource != null) {
      _mainIncomeSource = mainIncomeSource;
      await _prefs?.setString(_keyMainIncomeSource, _mainIncomeSource);
    }
    if (estimatedMonthlyIncome != null) {
      _estimatedMonthlyIncome = estimatedMonthlyIncome.clamp(0, 999999999999);
      await _prefs?.setDouble(_keyEstimatedIncome, _estimatedMonthlyIncome);
    }
    if (paydayDay != null) {
      _paydayDay = paydayDay.clamp(1, 31);
      await _prefs?.setInt(_keyPaydayDay, _paydayDay);
    }
    if (currencyCode != null) {
      _setCurrency(resolveCurrency(code: currencyCode));
      await _prefs?.setString(_keyCurrencyCode, _currency.code);
      await _prefs?.setString(_keyCurrency, _currency.symbol);
    }
    notifyListeners();
  }

  Future<void> toggleTopSpendingCategory(String categoryId) async {
    final List<String> next = List<String>.from(_topSpendingCategoryIds);
    if (next.contains(categoryId)) {
      next.remove(categoryId);
    } else {
      next.add(categoryId);
    }
    _topSpendingCategoryIds = next;
    notifyListeners();
    await _prefs?.setStringList(_keyTopSpending, _topSpendingCategoryIds);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    final String serialized = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs?.setString(_keyThemeMode, serialized);
  }

  Future<void> setLocaleCode(String? code) async {
    _localeCode = code;
    notifyListeners();
    if (code == null) {
      await _prefs?.remove(_keyLocaleCode);
    } else {
      await _prefs?.setString(_keyLocaleCode, code);
    }
  }

  Future<void> setDebugMode(bool enabled) async {
    _debugMode = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyDebugMode, enabled);
  }

  Future<void> setDebugAndroidDistribution(
    AndroidDistributionChannel? channel,
  ) async {
    _debugDistributionOverride = channel?.name;
    notifyListeners();
    if (channel == null) {
      await _prefs?.remove(_keyDebugDistribution);
    } else {
      await _prefs?.setString(_keyDebugDistribution, channel.name);
    }
  }

  Future<void> acceptGeminiPrivacyConsent() async {
    _geminiPrivacyConsentAccepted = true;
    _geminiPrivacyConsentAt = DateTime.now().toIso8601String();
    notifyListeners();
    await _prefs?.setBool(_keyGeminiConsent, true);
    await _prefs?.setString(_keyGeminiConsentAt, _geminiPrivacyConsentAt!);
  }

  Future<void> setGeminiApiKey(String? key) async {
    final String trimmed = key?.trim() ?? '';
    if (trimmed.isEmpty) {
      _geminiApiKey = null;
      _geminiEnabled = false;
      notifyListeners();
      await NativeSecurityService.deleteSecureValue(_keyGeminiApiKey);
      await _prefs?.remove(_keyGeminiApiKey);
      await _prefs?.setBool(_keyGeminiEnabled, false);
    } else {
      _geminiApiKey = trimmed;
      _geminiEnabled = true;
      notifyListeners();
      final bool storedNatively = await NativeSecurityService.writeSecureValue(
        _keyGeminiApiKey,
        trimmed,
      );
      if (storedNatively) {
        await _prefs?.remove(_keyGeminiApiKey);
      } else {
        await _prefs?.setString(_keyGeminiApiKey, trimmed);
      }
      await _prefs?.setBool(_keyGeminiEnabled, true);
    }
  }

  Future<void> setGeminiEnabled(bool enabled) async {
    if (_geminiEnabled == enabled) return;
    _geminiEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyGeminiEnabled, enabled);
  }

  Future<void> acceptClaudePrivacyConsent() async {
    _claudePrivacyConsentAccepted = true;
    notifyListeners();
    await _prefs?.setBool(_keyClaudeConsent, true);
    await _prefs?.setString(
      _keyClaudeConsentAt,
      DateTime.now().toIso8601String(),
    );
  }

  Future<void> setClaudeApiKey(String? key) async {
    final String clean = key?.trim() ?? '';
    _claudeApiKey = clean.isEmpty ? null : clean;
    _claudeEnabled = clean.isNotEmpty;
    notifyListeners();
    await _writeSecret(_keyClaudeApiKey, clean);
    await _prefs?.setBool(_keyClaudeEnabled, _claudeEnabled);
  }

  Future<void> setClaudeEnabled(bool enabled) async {
    if (_claudeEnabled == enabled) return;
    _claudeEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyClaudeEnabled, enabled);
  }

  Future<void> acceptChatGptPrivacyConsent() async {
    _chatGptPrivacyConsentAccepted = true;
    notifyListeners();
    await _prefs?.setBool(_keyChatGptConsent, true);
    await _prefs?.setString(
      _keyChatGptConsentAt,
      DateTime.now().toIso8601String(),
    );
  }

  Future<void> setChatGptApiKey(String? key) async {
    final String clean = key?.trim() ?? '';
    _chatGptApiKey = clean.isEmpty ? null : clean;
    _chatGptEnabled = clean.isNotEmpty;
    notifyListeners();
    await _writeSecret(_keyChatGptApiKey, clean);
    await _prefs?.setBool(_keyChatGptEnabled, _chatGptEnabled);
  }

  Future<void> setChatGptEnabled(bool enabled) async {
    if (_chatGptEnabled == enabled) return;
    _chatGptEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyChatGptEnabled, enabled);
  }

  Future<void> setLocalModel(LocalModelConfig? config) async {
    _localModel = config;
    _localModelEnabled = config != null;
    notifyListeners();
    await _writeSecret(_keyLocalApiKey, config?.apiKey.trim() ?? '');
    await _prefs?.setBool(_keyLocalEnabled, _localModelEnabled);
    if (config == null) {
      await _prefs?.remove(_keyLocalAddress);
      await _prefs?.remove(_keyLocalModel);
    } else {
      await _prefs?.setString(_keyLocalAddress, config.address.trim());
      await _prefs?.setString(_keyLocalModel, config.model.trim());
    }
  }

  Future<void> setLocalModelEnabled(bool enabled) async {
    if (_localModelEnabled == enabled) return;
    _localModelEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyLocalEnabled, enabled);
  }

  Future<void> setOcrReceiptEnabled(bool enabled) async {
    if (_ocrReceiptEnabled == enabled) return;
    _ocrReceiptEnabled = enabled;
    if (enabled && !(_prefs?.getBool(_keyOcrActivatedOnce) ?? false)) {
      _ocrEnhanceImage = true;
      await _prefs?.setBool(_keyOcrActivatedOnce, true);
      await _prefs?.setBool(_keyOcrEnhanceImage, true);
    }
    notifyListeners();
    await _prefs?.setBool(_keyOcrReceiptEnabled, enabled);
  }

  Future<void> setOcrEnhanceImage(bool enabled) async {
    if (_ocrEnhanceImage == enabled) return;
    _ocrEnhanceImage = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyOcrEnhanceImage, enabled);
  }

  Future<void> setPreferredReceiptEngine(ReceiptScanEngine engine) async {
    if (_preferredReceiptEngine == engine) return;
    _preferredReceiptEngine = engine;
    notifyListeners();
    await _prefs?.setString(_keyPreferredReceiptEngine, engine.name);
  }

  Future<void> setCalendarSyncEnabled(bool enabled) async {
    if (_calendarSyncEnabled == enabled) return;
    _calendarSyncEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyCalendarSyncEnabled, enabled);
  }

  Future<void> setNewEntryOnDevice(bool enabled) async {
    if (_newEntryOnDevice == enabled) return;
    _newEntryOnDevice = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyNewEntryOnDevice, enabled);
  }

  Future<void> setSelectedCalendarIds(List<String> ids) async {
    _selectedCalendarIds = List<String>.from(ids);
    notifyListeners();
    await _prefs?.setStringList(_keyCalendarSelectedIds, _selectedCalendarIds);
  }

  Future<void> toggleSelectedCalendarId(
    String id, {
    required List<String> allAvailableIds,
  }) async {
    final Set<String> current = _selectedCalendarIds.isEmpty
        ? allAvailableIds.toSet()
        : _selectedCalendarIds.toSet();
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    await setSelectedCalendarIds(current.toList());
  }

  Future<void> setDefaultWriteCalendarId(String? calendarId) async {
    _defaultWriteCalendarId =
        (calendarId == null || calendarId.isEmpty) ? null : calendarId;
    notifyListeners();
    if (_defaultWriteCalendarId == null) {
      await _prefs?.remove(_keyCalendarWriteId);
    } else {
      await _prefs?.setString(_keyCalendarWriteId, _defaultWriteCalendarId!);
    }
  }

  /// The opening animation plays once per installation (or data deletion).
  Future<void> markIntroSeen() async {
    if (_introSeen) return;
    _introSeen = true;
    await _prefs?.setBool(_keyIntroSeen, true);
  }

  Future<void> markNotificationPromptSeen({required bool granted}) async {
    _notificationPromptSeen = true;
    _notificationsEnabled = granted;
    _notificationPromptDeferredThisSession = true;
    notifyListeners();
    await _prefs?.setBool(_keyNotifPromptSeen, true);
    await _prefs?.setBool(_keyNotifEnabled, granted);
  }

  /// Defers the startup notification prompt for the active session only;
  /// it will reappear on subsequent launches until notifications are enabled
  /// or permanently dismissed.
  void deferNotificationPromptForSession() {
    if (_notificationPromptDeferredThisSession) return;
    _notificationPromptDeferredThisSession = true;
    notifyListeners();
  }

  /// Permanently persists the user's "Don't ask again" choice for notifications.
  Future<void> dismissNotificationPromptForever() async {
    _notificationPromptDismissedForever = true;
    _notificationPromptDeferredThisSession = true;
    _notificationPromptSeen = true;
    notifyListeners();
    await _prefs?.setBool(_keyNotifDismissedForever, true);
    await _prefs?.setBool(_keyNotifPromptSeen, true);
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    if (_notificationsEnabled == enabled) return;
    _notificationsEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyNotifEnabled, enabled);
  }

  Future<void> setPaydayReminderEnabled(bool enabled) async {
    if (_paydayReminderEnabled == enabled) return;
    _paydayReminderEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyPaydayReminder, enabled);
  }

  Future<void> setAutoCheckUpdates(bool enabled) async {
    _autoCheckUpdates = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyAutoCheckUpdates, enabled);
  }

  /// Saying no also deletes the random number: saying yes again makes a new one.
  Future<void> setUsageCounting(bool allowed) async {
    _usageCounting = allowed;
    if (allowed) {
      _usageInstallId ??= _randomInstallId();
    } else {
      _usageInstallId = null;
      _usageCountedDay = null;
    }
    final String? install = _usageInstallId;
    notifyListeners();
    await _prefs?.setBool(_keyUsageCounting, allowed);
    if (install != null) {
      await _prefs?.setString(_keyUsageInstall, install);
    } else {
      await _prefs?.remove(_keyUsageInstall);
      await _prefs?.remove(_keyUsageDay);
    }
  }

  /// 32 random hexadecimal digits, with nothing about the person or the phone.
  static String _randomInstallId() {
    final Random rng = Random.secure();
    return List<String>.generate(
      16,
      (_) => rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  Future<void> markUsageCounted(String install, String day) async {
    // The person may have said no in the meantime.
    if (_usageInstallId != install) return;
    _usageCountedDay = day;
    await _prefs?.setString(_keyUsageDay, day);
  }

  Future<void> setFinanceView(FinanceView view) async {
    if (_financeView == view) return;
    _financeView = view;
    notifyListeners();
    await _prefs?.setString(_keyFinanceView, view.name);
  }

  Future<void> setLightThemeId(String id) async {
    _lightThemeId = id;
    _themeMode = ThemeMode.light;
    notifyListeners();
    await _prefs?.setString(_keyLightThemeId, id);
    await _prefs?.setString(_keyThemeMode, 'light');
  }

  Future<void> setDarkThemeId(String id) async {
    _darkThemeId = id;
    _themeMode = ThemeMode.dark;
    notifyListeners();
    await _prefs?.setString(_keyDarkThemeId, id);
    await _prefs?.setString(_keyThemeMode, 'dark');
  }

  /// Legacy v1 passcode digest kept solely for backward-compatible verification.
  static String _legacyHashPin(String pin) {
    int h1 = 0x811C9DC5;
    int h2 = 0x9E3779B9;
    final String salted = 'da_v1_pin:$pin:aevum';
    for (int i = 0; i < salted.length; i++) {
      final int code = salted.codeUnitAt(i);
      h1 = ((h1 ^ code) * 0x01000193) & 0xFFFFFFFF;
      h2 = ((h2 + code * 31) ^ (h1 >>> 5)) & 0xFFFFFFFF;
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}${h2.toRadixString(16).padLeft(8, '0')}';
  }

  static String _generateSaltHex() {
    final Random rng = Random.secure();
    final StringBuffer sb = StringBuffer();
    for (int i = 0; i < 16; i++) {
      sb.write(rng.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }

  /// Multi-round salted passcode derivation (`v2$<salt>$<digest>`) stored inside
  /// hardware-backed platform storage (Android Keystore / iOS Keychain).
  static String _deriveSaltedPasscode(String pin, String saltHex) {
    int s0 = 0x6A09E667;
    int s1 = 0xBB67AE85;
    int s2 = 0x3C6EF372;
    int s3 = 0xA54FF53A;
    final List<int> material = '$saltHex:$pin:diamond_aevum_v2'.codeUnits;
    for (int round = 0; round < 4096; round++) {
      for (int i = 0; i < material.length; i++) {
        final int v = material[i] ^ (round & 0xFF);
        s0 = ((s0 + v + 0x9E3779B9) * 0x85EBCA6B) & 0xFFFFFFFF;
        s1 = ((s1 ^ s0) * 0xC2B2AE35) & 0xFFFFFFFF;
        s2 = ((s2 + s1 + round) ^ (s0 >>> 13)) & 0xFFFFFFFF;
        s3 = ((s3 ^ s2) * 0x27D4EB2F) & 0xFFFFFFFF;
      }
    }
    final String digest = '${s0.toRadixString(16).padLeft(8, '0')}'
        '${s1.toRadixString(16).padLeft(8, '0')}'
        '${s2.toRadixString(16).padLeft(8, '0')}'
        '${s3.toRadixString(16).padLeft(8, '0')}';
    return 'v2\$$saltHex\$$digest';
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    int diff = 0;
    for (int i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  /// Verifies [pin] against the persisted passcode record using constant-time comparison.
  bool verifyPasscode(String pin) {
    if (!hasPasscode) return true;
    final String stored = _passcodeHash!;
    if (stored.startsWith('v2\$')) {
      final List<String> parts = stored.split('\$');
      if (parts.length != 3) return false;
      final String candidate = _deriveSaltedPasscode(pin, parts[1]);
      return _constantTimeEquals(candidate, stored);
    }
    return _constantTimeEquals(_legacyHashPin(pin), stored);
  }

  Future<void> setPasscode(String? pin) async {
    if (pin == null || pin.isEmpty) {
      _passcodeHash = null;
      _passcodeLength = 4;
      _biometricsEnabled = false;
      notifyListeners();
      await NativeSecurityService.deleteSecureValue(_keyPasscodeHash);
      await _prefs?.remove(_keyPasscodeHash);
      await _prefs?.remove(_keyPasscodeLength);
      await _prefs?.setBool(_keyBiometricsEnabled, false);
    } else {
      _passcodeLength = pin.length == 6 ? 6 : 4;
      _passcodeHash = _deriveSaltedPasscode(pin, _generateSaltHex());
      notifyListeners();
      final bool storedNatively = await NativeSecurityService.writeSecureValue(
        _keyPasscodeHash,
        _passcodeHash!,
      );
      if (storedNatively) {
        await _prefs?.remove(_keyPasscodeHash);
      } else {
        await _prefs?.setString(_keyPasscodeHash, _passcodeHash!);
      }
      await _prefs?.setInt(_keyPasscodeLength, _passcodeLength);
    }
  }

  Future<void> setPasscodeTimeoutSeconds(int seconds) async {
    if (_passcodeTimeoutSeconds == seconds) return;
    _passcodeTimeoutSeconds = seconds;
    notifyListeners();
    await _prefs?.setInt(_keyPasscodeTimeout, seconds);
  }

  Future<void> saveCameraPermission({required bool granted}) async {
    _cameraPermissionAsked = true;
    _cameraPermissionGranted = granted;
    notifyListeners();
    await _prefs?.setBool(_keyCameraAsked, true);
    await _prefs?.setBool(_keyCameraGranted, granted);
  }

  Future<void> saveGalleryPermission({required bool granted}) async {
    _galleryPermissionAsked = true;
    _galleryPermissionGranted = granted;
    notifyListeners();
    await _prefs?.setBool(_keyGalleryAsked, true);
    await _prefs?.setBool(_keyGalleryGranted, granted);
  }

  Future<void> setBiometricsEnabled(bool enabled) async {
    _biometricsEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyBiometricsEnabled, enabled);
  }

  Future<void> setShakeToHideEnabled(bool enabled) async {
    _shakeToHideEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyShakeToHide, enabled);
  }

  Future<void> setShowWidgetAmounts(bool enabled) async {
    _widgetAmountsWithPasscode = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyWidgetAmounts, enabled);
  }

  Future<void> setShowNotificationDetails(bool enabled) async {
    _notificationDetailsWithPasscode = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyNotificationDetails, enabled);
  }

  Future<void> toggleAmountsHidden() async {
    _amountsHidden = !_amountsHidden;
    notifyListeners();
    await _prefs?.setBool(_keyAmountsHidden, _amountsHidden);
  }

  Future<void> setAmountsHidden(bool hidden) async {
    if (_amountsHidden == hidden) return;
    _amountsHidden = hidden;
    notifyListeners();
    await _prefs?.setBool(_keyAmountsHidden, hidden);
  }

  Future<void> setAvatarPreset(String presetId) async {
    _avatarPresetId = presetId;
    _avatarImagePath = null;
    notifyListeners();
    await _prefs?.setString(_keyAvatarPresetId, presetId);
    await _prefs?.remove(_keyAvatarImagePath);
  }

  Future<void> setCustomAvatarImage(String path) async {
    _avatarImagePath = path;
    _avatarPresetId = null;
    notifyListeners();
    await _prefs?.setString(_keyAvatarImagePath, path);
    await _prefs?.remove(_keyAvatarPresetId);
  }

  Future<void> clearAvatar() async {
    _avatarImagePath = null;
    _avatarPresetId = null;
    notifyListeners();
    await _prefs?.remove(_keyAvatarImagePath);
    await _prefs?.remove(_keyAvatarPresetId);
  }

  Future<void> completeOnboarding() async {
    _onboardingCompleted = true;
    _notificationPromptDeferredThisSession = false;
    notifyListeners();
    await _prefs?.setBool(_keyOnboardingDone, true);
  }

  /// Deletes all preferences and secrets, then reloads the first-launch defaults,
  /// which sends the app back to the setup wizard.
  Future<void> eraseAllData() async {
    for (final String key in _secretKeys) {
      await NativeSecurityService.deleteSecureValue(key);
    }
    await _prefs?.clear();
    _notificationPromptDeferredThisSession = false;
    await load();
  }

  Future<void> restartOnboarding() async {
    // Reopening the wizard is not a first launch, even for users who updated
    // from a version without the opening animation.
    await markIntroSeen();
    _onboardingCompleted = false;
    _notificationPromptDeferredThisSession = false;
    _notificationPromptDismissedForever = false;
    notifyListeners();
    await _prefs?.setBool(_keyOnboardingDone, false);
    await _prefs?.setBool(_keyNotifDismissedForever, false);
  }
}
