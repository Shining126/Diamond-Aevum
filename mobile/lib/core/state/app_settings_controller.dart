import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  static const String _keyNotifEnabled = 'notifications_enabled_v1';
  static const String _keyAutoCheckUpdates = 'android_auto_check_updates_v1';
  static const String _keyLightThemeId = 'app_light_theme_id_v1';
  static const String _keyDarkThemeId = 'app_dark_theme_id_v1';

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
  bool _notificationsEnabled = false;
  bool _autoCheckUpdates = true;
  String _lightThemeId = 'default_light';
  String _darkThemeId = 'default_dark';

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
  bool get notificationsEnabled => _notificationsEnabled;
  bool get autoCheckUpdates => _autoCheckUpdates;
  String get lightThemeId => _lightThemeId;
  String get darkThemeId => _darkThemeId;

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
    return 'DA';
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
    _notificationsEnabled = _prefs?.getBool(_keyNotifEnabled) ?? false;
    _autoCheckUpdates = _prefs?.getBool(_keyAutoCheckUpdates) ?? true;
    _lightThemeId = _prefs?.getString(_keyLightThemeId) ?? 'default_light';
    _darkThemeId = _prefs?.getString(_keyDarkThemeId) ?? 'default_dark';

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

  Future<void> markNotificationPromptSeen({required bool granted}) async {
    _notificationPromptSeen = true;
    _notificationsEnabled = granted;
    notifyListeners();
    await _prefs?.setBool(_keyNotifPromptSeen, true);
    await _prefs?.setBool(_keyNotifEnabled, granted);
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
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

  Future<void> completeOnboarding() async {
    _onboardingCompleted = true;
    notifyListeners();
    await _prefs?.setBool(_keyOnboardingDone, true);
  }

  Future<void> restartOnboarding() async {
    _onboardingCompleted = false;
    notifyListeners();
    await _prefs?.setBool(_keyOnboardingDone, false);
  }
}
