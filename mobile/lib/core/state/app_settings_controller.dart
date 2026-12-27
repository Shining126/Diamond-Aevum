import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_distribution.dart';

/// Controller persistente delle preferenze di Diamond-Aevum (`v0.0.3`):
/// profilo completo (nome, cognome, sesso, data di nascita, email),
/// ciclo stipendio, entrate stimate, spese principali, aspetto e lingua.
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
  static const String _keyLocaleCode = 'app_locale_code';
  static const String _keyDebugMode = 'debug_mode_enabled';
  static const String _keyNotifPromptSeen = 'notification_prompt_seen_v1';
  static const String _keyNotifDismissedForever =
      'notification_prompt_dismissed_forever_v1';
  static const String _keyNotifEnabled = 'notifications_enabled_v1';
  static const String _keyAutoCheckUpdates = 'android_auto_check_updates_v1';
  static const String _keyLightThemeId = 'app_light_theme_id_v1';
  static const String _keyDarkThemeId = 'app_dark_theme_id_v1';
  static const String _keyPasscodeHash = 'security_passcode_hash_v1';
  static const String _keyPasscodeLength = 'security_passcode_length_v1';
  static const String _keyPasscodeTimeout = 'security_passcode_timeout_v1';
  static const String _keyBiometricsEnabled = 'security_biometrics_v1';
  static const String _keyShakeToHide = 'security_shake_to_hide_v1';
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
  static const String _keyGeminiConsent = 'ai_gemini_privacy_consent_v1';
  static const String _keyGeminiConsentAt = 'ai_gemini_privacy_consent_at_v1';
  static const String _keyDefaultAiProvider = 'ai_default_provider_v1';
  static const String _keyOcrReceiptEnabled = 'receipt_ocr_enabled_v1';
  static const String _keyOcrActivatedOnce = 'receipt_ocr_activated_once_v1';
  static const String _keyOcrEnhanceImage = 'receipt_ocr_enhance_v1';
  static const String _keyPreferredReceiptEngine =
      'receipt_preferred_engine_v1';
  static const String _keyCalendarSyncEnabled = 'calendar_sync_enabled_v1';
  static const String _keyCalendarTwoWaySync = 'calendar_two_way_sync_v1';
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
  String _currencySymbol = '€';
  String? _localeCode; // null = lingua di sistema
  bool _debugMode = false;
  bool _notificationPromptSeen = false;
  bool _notificationPromptDismissedForever = false;
  bool _notificationPromptDeferredThisSession = false;
  bool _notificationsEnabled = false;
  bool _autoCheckUpdates = true;
  String _lightThemeId = 'default_light';
  String _darkThemeId = 'default_dark';
  String? _passcodeHash;
  int _passcodeLength = 4;
  int _passcodeTimeoutSeconds = 0; // 0 = Appena uscito
  bool _biometricsEnabled = false;
  bool _shakeToHideEnabled = false;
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
  String _defaultAiProvider = 'gemini';
  bool _ocrReceiptEnabled = false;
  bool _ocrEnhanceImage = true;
  String _preferredReceiptEngine = 'ocr'; // 'ocr' | 'ai'
  bool _calendarSyncEnabled = false;
  bool _calendarTwoWaySync = true;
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
  String get currencySymbol => _currencySymbol;
  String? get localeCode => _localeCode;
  Locale? get locale => _localeCode == null ? null : Locale(_localeCode!);
  bool get debugMode => _debugMode;
  bool get notificationPromptSeen => _notificationPromptSeen;
  bool get notificationPromptDismissedForever =>
      _notificationPromptDismissedForever;
  bool get shouldShowNotificationPrompt =>
      _onboardingCompleted &&
      !_notificationsEnabled &&
      !_notificationPromptDismissedForever &&
      !_notificationPromptDeferredThisSession;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get autoCheckUpdates => _autoCheckUpdates;
  String get lightThemeId => _lightThemeId;
  String get darkThemeId => _darkThemeId;
  bool get hasPasscode => _passcodeHash != null && _passcodeHash!.isNotEmpty;
  int get passcodeLength => _passcodeLength;
  int get passcodeTimeoutSeconds => _passcodeTimeoutSeconds;
  bool get biometricsEnabled => _biometricsEnabled;
  bool get shakeToHideEnabled => _shakeToHideEnabled;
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
  String get defaultAiProvider => _defaultAiProvider;

  /// Lista dei provider AI attualmente configurati e attivi (pronta per multi-provider).
  List<String> get configuredAiProviders => <String>[
        if (hasGeminiApiKey) 'gemini',
      ];

  /// `true` quando la scansione scontrini AI è pronta all'uso nella sezione Finanza.
  bool get isAiReceiptScanningReady =>
      hasGeminiApiKey && _geminiEnabled && _geminiPrivacyConsentAccepted;

  bool get ocrReceiptEnabled => _ocrReceiptEnabled;
  bool get ocrEnhanceImage => _ocrEnhanceImage;
  String get preferredReceiptEngine => _preferredReceiptEngine;

  /// `true` se è disponibile almeno un motore di scansione scontrini (OCR locale o AI).
  bool get isAnyReceiptScanningReady =>
      _ocrReceiptEnabled || isAiReceiptScanningReady;

  /// Motore effettivo predefinito (`'ocr'` o `'ai'`).
  String get effectiveReceiptEngine {
    if (_ocrReceiptEnabled && isAiReceiptScanningReady) {
      return _preferredReceiptEngine == 'ai' ? 'ai' : 'ocr';
    }
    if (isAiReceiptScanningReady) return 'ai';
    return 'ocr';
  }

  bool get calendarSyncEnabled => _calendarSyncEnabled;
  bool get calendarTwoWaySync => _calendarTwoWaySync;
  List<String> get selectedCalendarIds =>
      List<String>.unmodifiable(_selectedCalendarIds);
  String? get defaultWriteCalendarId => _defaultWriteCalendarId;

  /// Canale di distribuzione Android effettivo:
  /// in produzione usa la variabile compile-time `ANDROID_DISTRIBUTION` (`standalone` / `playstore`);
  /// in **Modalità Debug** può essere sovrascritto al volo per testare entrambi i comportamenti.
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

  /// Mostra la voce "Aggiornamenti app" nelle Impostazioni SOLO su Android
  /// scaricata online (`standalone`), nascondendola sulla build Play Store e su iOS.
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

    _currencySymbol = _prefs?.getString(_keyCurrency) ?? '€';
    _localeCode = _prefs?.getString(_keyLocaleCode);
    _debugMode = _prefs?.getBool(_keyDebugMode) ?? false;
    _notificationPromptSeen = _prefs?.getBool(_keyNotifPromptSeen) ?? false;
    _notificationPromptDismissedForever =
        _prefs?.getBool(_keyNotifDismissedForever) ?? false;
    _notificationsEnabled = _prefs?.getBool(_keyNotifEnabled) ?? false;
    _autoCheckUpdates = _prefs?.getBool(_keyAutoCheckUpdates) ?? true;
    _lightThemeId = _prefs?.getString(_keyLightThemeId) ?? 'default_light';
    _darkThemeId = _prefs?.getString(_keyDarkThemeId) ?? 'default_dark';
    _passcodeHash = _prefs?.getString(_keyPasscodeHash);
    _passcodeLength =
        (_prefs?.getInt(_keyPasscodeLength) ?? 4) == 6 ? 6 : 4;
    _passcodeTimeoutSeconds = _prefs?.getInt(_keyPasscodeTimeout) ?? 0;
    _biometricsEnabled = _prefs?.getBool(_keyBiometricsEnabled) ?? false;
    _shakeToHideEnabled = _prefs?.getBool(_keyShakeToHide) ?? false;
    _amountsHidden = _prefs?.getBool(_keyAmountsHidden) ?? false;
    _avatarPresetId = _prefs?.getString(_keyAvatarPresetId);
    _avatarImagePath = _prefs?.getString(_keyAvatarImagePath);
    _cameraPermissionAsked = _prefs?.getBool(_keyCameraAsked) ?? false;
    _cameraPermissionGranted = _prefs?.getBool(_keyCameraGranted) ?? false;
    _galleryPermissionAsked = _prefs?.getBool(_keyGalleryAsked) ?? false;
    _galleryPermissionGranted = _prefs?.getBool(_keyGalleryGranted) ?? false;
    _debugDistributionOverride = _prefs?.getString(_keyDebugDistribution);
    _geminiApiKey = _prefs?.getString(_keyGeminiApiKey);
    _geminiEnabled = _prefs?.getBool(_keyGeminiEnabled) ?? true;
    _geminiPrivacyConsentAccepted =
        _prefs?.getBool(_keyGeminiConsent) ?? false;
    _geminiPrivacyConsentAt = _prefs?.getString(_keyGeminiConsentAt);
    _defaultAiProvider =
        _prefs?.getString(_keyDefaultAiProvider) ?? 'gemini';
    _ocrReceiptEnabled = _prefs?.getBool(_keyOcrReceiptEnabled) ?? false;
    _ocrEnhanceImage = _prefs?.getBool(_keyOcrEnhanceImage) ?? true;
    _preferredReceiptEngine =
        _prefs?.getString(_keyPreferredReceiptEngine) ?? 'ocr';
    _calendarSyncEnabled = _prefs?.getBool(_keyCalendarSyncEnabled) ?? false;
    _calendarTwoWaySync = _prefs?.getBool(_keyCalendarTwoWaySync) ?? true;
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

  Future<void> updateIncomeSetup({
    String? mainIncomeSource,
    double? estimatedMonthlyIncome,
    int? paydayDay,
    String? currencySymbol,
  }) async {
    if (mainIncomeSource != null) {
      _mainIncomeSource = mainIncomeSource;
      await _prefs?.setString(_keyMainIncomeSource, _mainIncomeSource);
    }
    if (estimatedMonthlyIncome != null) {
      _estimatedMonthlyIncome = estimatedMonthlyIncome.clamp(0, 1000000);
      await _prefs?.setDouble(_keyEstimatedIncome, _estimatedMonthlyIncome);
    }
    if (paydayDay != null) {
      _paydayDay = paydayDay.clamp(1, 31);
      await _prefs?.setInt(_keyPaydayDay, _paydayDay);
    }
    if (currencySymbol != null) {
      _currencySymbol = currencySymbol;
      await _prefs?.setString(_keyCurrency, _currencySymbol);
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
      await _prefs?.remove(_keyGeminiApiKey);
      await _prefs?.setBool(_keyGeminiEnabled, false);
    } else {
      _geminiApiKey = trimmed;
      _geminiEnabled = true;
      notifyListeners();
      await _prefs?.setString(_keyGeminiApiKey, trimmed);
      await _prefs?.setBool(_keyGeminiEnabled, true);
    }
  }

  Future<void> setGeminiEnabled(bool enabled) async {
    if (_geminiEnabled == enabled) return;
    _geminiEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyGeminiEnabled, enabled);
  }

  Future<void> setDefaultAiProvider(String providerId) async {
    if (_defaultAiProvider == providerId) return;
    _defaultAiProvider = providerId;
    notifyListeners();
    await _prefs?.setString(_keyDefaultAiProvider, providerId);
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

  Future<void> setPreferredReceiptEngine(String engine) async {
    final String normalized = engine == 'ai' ? 'ai' : 'ocr';
    if (_preferredReceiptEngine == normalized) return;
    _preferredReceiptEngine = normalized;
    notifyListeners();
    await _prefs?.setString(_keyPreferredReceiptEngine, normalized);
  }

  Future<void> setCalendarSyncEnabled(bool enabled) async {
    if (_calendarSyncEnabled == enabled) return;
    _calendarSyncEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyCalendarSyncEnabled, enabled);
  }

  Future<void> setCalendarTwoWaySync(bool enabled) async {
    if (_calendarTwoWaySync == enabled) return;
    _calendarTwoWaySync = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyCalendarTwoWaySync, enabled);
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

  Future<void> markNotificationPromptSeen({required bool granted}) async {
    _notificationPromptSeen = true;
    _notificationsEnabled = granted;
    _notificationPromptDeferredThisSession = true;
    notifyListeners();
    await _prefs?.setBool(_keyNotifPromptSeen, true);
    await _prefs?.setBool(_keyNotifEnabled, granted);
  }

  /// Nasconde la schermata notifiche solo per la sessione corrente:
  /// verrà riproposta al prossimo avvio finché le notifiche non saranno attive
  /// o l'utente non sceglierà "Non chiederlo più".
  void deferNotificationPromptForSession() {
    if (_notificationPromptDeferredThisSession) return;
    _notificationPromptDeferredThisSession = true;
    notifyListeners();
  }

  /// Salva permanentemente la scelta "Non chiederlo più".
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

  Future<void> setAutoCheckUpdates(bool enabled) async {
    _autoCheckUpdates = enabled;
    notifyListeners();
    await _prefs?.setBool(_keyAutoCheckUpdates, enabled);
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

  /// Hash deterministico salato per salvare il codice di accesso senza esporlo in chiaro.
  static String _hashPin(String pin) {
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

  bool verifyPasscode(String pin) {
    if (!hasPasscode) return true;
    return _hashPin(pin) == _passcodeHash;
  }

  Future<void> setPasscode(String? pin) async {
    if (pin == null || pin.isEmpty) {
      _passcodeHash = null;
      _passcodeLength = 4;
      _biometricsEnabled = false;
      notifyListeners();
      await _prefs?.remove(_keyPasscodeHash);
      await _prefs?.remove(_keyPasscodeLength);
      await _prefs?.setBool(_keyBiometricsEnabled, false);
    } else {
      _passcodeLength = pin.length == 6 ? 6 : 4;
      _passcodeHash = _hashPin(pin);
      notifyListeners();
      await _prefs?.setString(_keyPasscodeHash, _passcodeHash!);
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

  Future<void> restartOnboarding() async {
    _onboardingCompleted = false;
    _notificationPromptDeferredThisSession = false;
    _notificationPromptDismissedForever = false;
    notifyListeners();
    await _prefs?.setBool(_keyOnboardingDone, false);
    await _prefs?.setBool(_keyNotifDismissedForever, false);
  }
}
