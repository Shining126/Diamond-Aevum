// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Фінанси';

  @override
  String get navBudget => 'Графік';

  @override
  String get navHome => 'Головна';

  @override
  String get navCalendar => 'Календар';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonAdd => 'Додати';

  @override
  String get commonEdit => 'Змінити';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonContinue => 'Продовжити';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonOptional => 'Необов\'язково';

  @override
  String get commonIncome => 'Доходи';

  @override
  String get commonExpense => 'Витрати';

  @override
  String get commonIncomeSingle => 'Дохід';

  @override
  String get commonExpenseSingle => 'Витрата';

  @override
  String get commonBalance => 'Баланс';

  @override
  String get commonCategory => 'Категорія';

  @override
  String get commonCategories => 'Категорії';

  @override
  String get commonNote => 'Нотатка';

  @override
  String get commonDate => 'Дата';

  @override
  String get commonNoData => 'Немає операцій у цьому циклі';

  @override
  String get wizardWelcomeTitle => 'Вітаємо';

  @override
  String get wizardWelcomeSubtitle =>
      'Записуй, що прийшло і що пішло, і дивись, скільки залишилося до наступної зарплати.';

  @override
  String get wizardStart => 'Почати налаштування';

  @override
  String get wizardStepIdentityTitle => 'Як тебе звати?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Ім\'я та прізвище зберігаються лише на твоєму пристрої.';

  @override
  String get wizardFirstName => 'Ім\'я';

  @override
  String get wizardLastName => 'Прізвище';

  @override
  String get wizardFirstNameHint => 'напр. Саша';

  @override
  String get wizardLastNameHint => 'напр. Шевченко';

  @override
  String get wizardStepGenderTitle => 'Як ти себе визначаєш?';

  @override
  String get wizardStepGenderSubtitle =>
      'Невелика деталь, щоб налаштувати профіль.';

  @override
  String get wizardStepBirthTitle => 'Коли в тебе день народження?';

  @override
  String get wizardStepBirthSubtitle =>
      'Дата народження залишається приватною та зберігається лише на цьому пристрої.';

  @override
  String get wizardStepPaydayTitle => 'Коли приходить зарплата?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Застосунок рахує від зарплати до зарплати, а не з 1-го по 31-ше. Так видно, скільки можна витратити насправді.';

  @override
  String get wizardStepAppearanceTitle => 'Обери вигляд';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Перемикайся між світлим, темним і автоматичним будь-коли.';

  @override
  String get wizardGender => 'Стать';

  @override
  String get wizardGenderMale => 'Чоловіча';

  @override
  String get wizardGenderFemale => 'Жіноча';

  @override
  String get wizardGenderPreferNot => 'Не хочу вказувати';

  @override
  String get wizardBirthDate => 'Дата народження';

  @override
  String get wizardBirthDateSelect => 'Обрати дату';

  @override
  String get wizardEmail => 'Ел. пошта';

  @override
  String get wizardEmailHint => 'name@example.com';

  @override
  String get wizardStepIncomeTitle => 'Доходи й зарплата';

  @override
  String get wizardStepIncomeSubtitle =>
      'Обери день, коли приходить зарплата: з нього застосунок починає рахувати кожен місяць.';

  @override
  String get wizardMainIncomeSource => 'Основне джерело доходу';

  @override
  String get wizardEstimatedIncome => 'Орієнтовний дохід на місяць';

  @override
  String wizardPaydayHelper(int day) {
    return 'Твій фінансовий цикл починається $day-го числа кожного місяця.';
  }

  @override
  String get wizardCurrency => 'Валюта';

  @override
  String get wizardStepSpendingTitle => 'На що ти витрачаєш найбільше?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Обери найчастіші категорії витрат: їх можна змінити будь-коли.';

  @override
  String get wizardFinish => 'Увійти в Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Зарплата';

  @override
  String get incomeSourceFreelance => 'Фриланс';

  @override
  String get incomeSourceBusiness => 'Бізнес';

  @override
  String get incomeSourcePension => 'Пенсія';

  @override
  String get incomeSourceOther => 'Інше';

  @override
  String homeGreeting(String name) {
    return 'Привіт, $name';
  }

  @override
  String get homeCycleNet => 'Доступно';

  @override
  String get homeVsLastMonth => 'порівняно з минулим місяцем';

  @override
  String get homeNextPaydayLabel => 'Наступна зарплата';

  @override
  String commonDaysShort(int days) {
    return '$days дн.';
  }

  @override
  String get homeQuickAddEvent => 'Подія';

  @override
  String get homeTodayAgenda => 'План на сьогодні';

  @override
  String get homeNoEventsToday => 'На сьогодні подій немає.';

  @override
  String get homeRecentCategories => 'Останні категорії';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count операції',
      many: '$count операцій',
      few: '$count операції',
      one: '$count операція',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Показати все';

  @override
  String get homeNoMovements => 'Додай перший дохід або витрату, щоб почати.';

  @override
  String get financeTitle => 'Фінанси';

  @override
  String get financeViewTitle => 'Вигляд розділу «Фінанси»';

  @override
  String get financeViewColumns => 'Стовпці';

  @override
  String get financeViewColumnsSub => 'Порівняння доходів і витрат';

  @override
  String get financeViewTrend => 'Динаміка';

  @override
  String get financeViewTrendSub => 'Скільки залишається, день за днем';

  @override
  String get financeViewDays => 'Дні';

  @override
  String get financeViewDaysSub => 'У які дні ти витрачаєш найбільше';

  @override
  String get financeViewCompact => 'Компактний';

  @override
  String get financeViewCompactSub => 'Без графіка, одразу операції';

  @override
  String get financeTrendLeft => 'Залишилося';

  @override
  String get financeTrendToday => 'Сьогодні';

  @override
  String get financeDaysTitle => 'Витрати за днями';

  @override
  String get financeDaysLess => 'Менше';

  @override
  String get financeDaysMore => 'Більше';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня до наступної зарплати',
      many: '$count днів до наступної зарплати',
      few: '$count дні до наступної зарплати',
      one: '$count день до наступної зарплати',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Зарплатний цикл';

  @override
  String get financeChartTitle => 'Доходи й витрати за періодами';

  @override
  String get financeTransactionsTitle => 'Операції циклу';

  @override
  String get financeAddTransaction => 'Нова операція';

  @override
  String get financeEditTransaction => 'Змінити операцію';

  @override
  String get financeNoteHint => 'напр. продукти, оренда, зарплата...';

  @override
  String get financeAllFilter => 'Усі';

  @override
  String get budgetTitle => 'Графік';

  @override
  String get budgetTabBoth => 'Разом';

  @override
  String get budgetTabExpenses => 'Витрати';

  @override
  String get budgetTabIncome => 'Доходи';

  @override
  String get budgetDetailExpenses => 'Витрати докладно';

  @override
  String get budgetDetailIncome => 'Доходи докладно';

  @override
  String get budgetTotalIncome => 'Усього доходів';

  @override
  String get budgetTotalExpenses => 'Усього витрат';

  @override
  String get budgetSavingsRate => 'Заощадження';

  @override
  String get budgetManageCategories => 'Керування категоріями';

  @override
  String get budgetAddCategory => 'Нова категорія';

  @override
  String get budgetEditCategory => 'Змінити категорію';

  @override
  String get budgetCategoryName => 'Назва категорії';

  @override
  String get budgetCategoryColor => 'Колір';

  @override
  String get budgetCategoryIcon => 'Значок';

  @override
  String get budgetNoExpensesCycle => 'У цьому циклі немає витрат.';

  @override
  String get budgetNoIncomeCycle => 'У цьому циклі немає доходів.';

  @override
  String get budgetPageTitle => 'Бюджет';

  @override
  String get budgetPeriodCycle => 'Зарплатний цикл';

  @override
  String get budgetPeriodMonth => 'Місяць';

  @override
  String get budgetOverallTitle => 'Огляд бюджету';

  @override
  String get budgetEmptyHint =>
      'Торкнися категорії нижче, щоб задати ліміт витрат, якого хочеш дотримуватися.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Залишилося $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Бюджет перевищено на $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Ліміти за категоріями';

  @override
  String get budgetLimitAmountLabel => 'Ліміт витрат';

  @override
  String get budgetRemoveLimit => 'Прибрати ліміт';

  @override
  String get budgetNoLimitSet => 'Без ліміту';

  @override
  String get budgetTapToSetLimit => 'Торкнися, щоб задати бюджет';

  @override
  String get calendarTitle => 'Календар';

  @override
  String get calendarViewYear => 'Рік';

  @override
  String get calendarAddEvent => 'Нова подія';

  @override
  String get calendarEditEvent => 'Змінити подію';

  @override
  String get calendarEventTitle => 'Назва';

  @override
  String get calendarEventTitleHint => 'напр. оплата оренди, спортзал...';

  @override
  String get calendarEventTime => 'Час';

  @override
  String get calendarPaydayMarker => 'День зарплати';

  @override
  String get calendarEventsForDay => 'Події цього дня';

  @override
  String get calendarMovementsForDay => 'Операції цього дня';

  @override
  String get calendarNoEventsDay => 'Цього дня подій немає.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsSectionProfile => 'Профіль';

  @override
  String get settingsSectionFinance => 'Цикл і фінанси';

  @override
  String get settingsSectionAppearance => 'Вигляд';

  @override
  String get settingsSectionLanguage => 'Мова';

  @override
  String get settingsSectionPermissions => 'Дозволи';

  @override
  String get settingsSectionAdvanced => 'Додатково';

  @override
  String get settingsSectionInfo => 'Про застосунок';

  @override
  String get settingsCameraRow => 'Камера';

  @override
  String get settingsGalleryRow => 'Галерея';

  @override
  String get settingsAuthorRow => 'Автор';

  @override
  String get settingsLicenseRow => 'Ліцензія';

  @override
  String get settingsSectionDebug => 'Інструменти тестування (Debug)';

  @override
  String get settingsEditProfile => 'Змінити профіль';

  @override
  String get settingsPaydayRow => 'День зарплати';

  @override
  String get financeChooseCategory => 'Обери категорію';

  @override
  String get financeShowMore => 'Показати більше';

  @override
  String financeSavedInPeriod(String range) {
    return 'Збережено в періоді $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return '$day-го числа кожного місяця';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Орієнтовний дохід на місяць';

  @override
  String get settingsCurrencyRow => 'Валюта';

  @override
  String get settingsCategoriesRow => 'Керування категоріями';

  @override
  String get settingsThemeMode => 'Яскравість';

  @override
  String get settingsThemeAuto => 'Авто';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsLanguageRow => 'Мова застосунку';

  @override
  String get settingsLanguageSystem => 'Як у системі';

  @override
  String get settingsDebugEnabledToast => 'Режим Debug увімкнено';

  @override
  String get settingsDebugDisabledToast => 'Режим Debug вимкнено';

  @override
  String get settingsDebugSeedData => 'Завантажити тестові дані';

  @override
  String get settingsDebugSeedDataSub =>
      'Додає приклади доходів, витрат і подій у поточний цикл';

  @override
  String get settingsDebugSeedDone => 'Тестові дані додано в поточний цикл';

  @override
  String get settingsDebugClearData => 'Очистити операції та календар';

  @override
  String get settingsDebugClearDataSub =>
      'Видаляє всі збережені операції та події';

  @override
  String get settingsDebugClearDone => 'Операції та події видалено';

  @override
  String get settingsDebugResetCategories => 'Скинути категорії';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Повертає 12 категорій доходів і 12 витрат';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Стандартні категорії відновлено';

  @override
  String get settingsRestartWizard => 'Пройти налаштування знову';

  @override
  String get settingsRestartWizardSub =>
      'Налаштувати заново профіль, день зарплати й уподобання';

  @override
  String get settingsSectionDataSync => 'Синхронізація даних';

  @override
  String get settingsSearchHint => 'Пошук у налаштуваннях...';

  @override
  String settingsSearchEmpty(String query) {
    return 'За запитом «$query» нічого не знайдено';
  }

  @override
  String get settingsProServerRow => 'Обліковий запис і власний сервер';

  @override
  String get settingsProServerRowSub =>
      'Під\'єднай свій сервер для синхронізації та резервних копій';

  @override
  String get settingsProServerSubtitle =>
      'Під\'єднай обліковий запис до власного сервера, щоб синхронізувати дані та резервні копії між пристроями.';

  @override
  String get settingsProServerUrlLabel => 'Адреса сервера';

  @override
  String get settingsProServerTokenLabel => 'Обліковий запис / Токен';

  @override
  String get settingsProAiRow => 'Читання чеків';

  @override
  String get settingsProAiRowSub => 'Хто читає твої чеки: телефон чи ШІ';

  @override
  String get settingsProAiEyebrow => 'СКАНУВАННЯ ЧЕКІВ ІЗ ШІ';

  @override
  String get settingsProAiSheetTitle => 'Читання чеків';

  @override
  String get settingsProAiSubtitle =>
      'Сфотографуй чек, і застосунок сам впише суму, дату й магазин. Обери, хто його читає: можна ввімкнути кілька варіантів.';

  @override
  String get settingsProUnavailableNotice =>
      'Ця функція PRO ще не працює: вона з\'явиться в одному з оновлень.';

  @override
  String get aiConfigureAction => 'Налаштувати';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Налаштування $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Змінити $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Як отримати ключ API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Ключ API — це особистий код: з ним застосунок використовує Gemini через твій обліковий запис. Відкрий Google AI Studio, увійди через Google, натисни «Create API key», скопіюй код і встав його сюди.';

  @override
  String get aiKeyGuideClaude =>
      'Ключ API — це особистий код: з ним застосунок використовує Claude через твій обліковий запис. Відкрий Claude Console, перейди в API Keys, створи ключ і встав його сюди. Це платно: потрібні кошти на рахунку, і кожен чек чогось коштує.';

  @override
  String get aiKeyGuideChatGpt =>
      'Ключ API — це особистий код: з ним застосунок використовує ChatGPT через твій обліковий запис. Відкрий OpenAI Platform, перейди в API Keys, створи ключ і встав його сюди. Це платно: потрібні кошти на рахунку, і кожен чек чогось коштує. Підписка ChatGPT не містить API.';

  @override
  String get aiGeminiConsentTitle => 'Умови та конфіденційність';

  @override
  String get aiGeminiConsentDataHeading => 'Дані залишають пристрій';

  @override
  String get aiGeminiConsentDataBody =>
      '• Коли ти скануєш чек, фото залишає телефон і надсилається напряму через HTTPS до API Google Gemini з твоїм особистим ключем API.\n• Застосунок не використовує проміжних серверів: отримані дані й ключ зберігаються лише на твоєму пристрої.\n• Перед зйомкою закрий зайві особисті дані (наприклад, номер картки).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Європейська економічна зона, Швейцарія та Велика Британія: за умовами Google надіслані фото й дані не використовуються для поліпшення його продуктів.\n• Інші країни: з безкоштовною квотою Google може використовувати фото й дані для поліпшення своїх продуктів і моделей ШІ, і їх можуть читати люди.\n• Ліміти й можливі витрати залежать від твого облікового запису Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Прийняти й продовжити';

  @override
  String get aiRemoveKeyAction => 'Видалити ключ API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Ключ API $provider збережено';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Ключ API $provider видалено';
  }

  @override
  String get receiptScanButton => 'Сканувати чек';

  @override
  String get receiptScanButtonSub =>
      'Прочитає суму, дату й магазин із камери або галереї';

  @override
  String get receiptScanAnalyzing => 'Аналізую чек...';

  @override
  String get receiptScanAnalyzingSub =>
      'Якщо вийдеш із застосунку, ми надішлемо сповіщення';

  @override
  String get receiptScanConfirmHint =>
      'Дані з чека прочитано: перевір поля й натисни «Зберегти».';

  @override
  String get receiptScanMissingAmountHint =>
      'Не вдалося точно прочитати суму: введи її вручну або зроби чіткіше фото.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider відхилив ключ API. Перевір його: Налаштування → Додатково.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Ліміт запитів $provider вичерпано. Спробуй пізніше.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider не відповідає: перевір з\'єднання та спробуй ще раз трохи згодом.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Не вдалося прочитати чек. Спробуй чіткіше фото.';

  @override
  String get receiptScanNotifTitle => 'Чек відскановано';

  @override
  String get receiptScanNotifReadyFallback =>
      'Відкрий застосунок, щоб підтвердити';

  @override
  String get receiptScanNotifError =>
      'Не вдалося прочитати чек. Відкрий застосунок і спробуй знову.';

  @override
  String get settingsOcrRowTitle => 'OCR на пристрої';

  @override
  String get settingsOcrRowSubAndroid =>
      'Телефон сам читає чек. Це безкоштовно, і фото залишається тут.';

  @override
  String get settingsOcrRowSubIos =>
      'Телефон сам читає чек. Це безкоштовно, і фото залишається тут.';

  @override
  String get settingsOcrEnhanceTitle => 'Поліпшити читабельність зображення';

  @override
  String get settingsOcrEnhanceSub =>
      'Вирівнює й освітлює фото, щоб його було легше прочитати';

  @override
  String get settingsReceiptEngineTitle => 'Типовий спосіб';

  @override
  String get receiptScanButtonSubOcr =>
      'Зроби фото: телефон впише суму, дату й магазин';

  @override
  String get receiptScanAnalyzingOcr => 'Читаю чек через OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Читає сам телефон: фото залишається тут';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Читабельний текст не знайдено. Спробуй чітке фото при гарному світлі.';

  @override
  String get settingsSectionCalendar => 'Календар';

  @override
  String get settingsCalendarSyncRow => 'Календарі пристрою';

  @override
  String get settingsCalendarSyncRowSub =>
      'Тут видно й події з Google, iCloud та Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Скоро';

  @override
  String get settingsCalendarSyncSubtitle =>
      'У застосунку видно події, які вже є в телефоні. Створені тут з\'являться і у твоєму календарі.';

  @override
  String get calendarSyncNativeExplain =>
      'Дозвіл потрібно дати один раз: знову входити в облікові записи не доведеться, і все працює без інтернету.';

  @override
  String get calendarSyncGrantButton => 'Під\'єднати календарі';

  @override
  String get calendarSyncConnectedToast => 'Календарі пристрою під\'єднано';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Синхронізовано подій: $count';
  }

  @override
  String get calendarSyncToggleTitle => 'Синхронізувати календарі';

  @override
  String get calendarSyncToggleSub =>
      'Показує події пристрою в Календарі та на Головній';

  @override
  String get calendarSyncVisibleHeading => 'ВИДИМІ КАЛЕНДАРІ';

  @override
  String get calendarSyncRefreshAction => 'Оновити';

  @override
  String get calendarSyncNoCalendarsFound =>
      'На пристрої немає календарів. Спершу додай обліковий запис Google, iCloud або Outlook у налаштуваннях системи.';

  @override
  String get calendarSyncDefaultWriteHeading => 'ЗБЕРІГАТИ НОВІ ПОДІЇ В';

  @override
  String get settingsNotificationsRow => 'Сповіщення';

  @override
  String get settingsNotificationsOn => 'Увімкнено';

  @override
  String get settingsNotificationsOff => 'Вимкнено';

  @override
  String get notificationsEyebrow => 'Сповіщення';

  @override
  String get notificationsTitle => 'Стеж за своїм циклом';

  @override
  String get notificationsSubtitle =>
      'Нагадування в день зарплати й коли чек готовий. І нічого більше.';

  @override
  String get notificationsBenefitPayday =>
      'Нагадування в день зарплати, коли починається новий цикл';

  @override
  String get notificationsAllowButton => 'Увімкнути сповіщення';

  @override
  String get notificationsDisableButton => 'Вимкнути сповіщення';

  @override
  String get notificationsActiveBadge => 'Сповіщення ввімкнено';

  @override
  String get notificationsLaterButton => 'Не зараз';

  @override
  String get notificationsDontAskAgainButton => 'Більше не питати';

  @override
  String get permissionDisableInApp => 'Вимкнути дозвіл';

  @override
  String get permissionOpenSystemSettings => 'Відкрити налаштування пристрою';

  @override
  String get settingsUpdatesSection => 'Оновлення';

  @override
  String get settingsUpdatesRow => 'Оновлення застосунку';

  @override
  String get settingsUpdatesRowSub => 'Перевірка нових версій для Android';

  @override
  String get settingsUpdatesChannel => 'Стабільний канал';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Доступна нова версія: v$version (збірка $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Зараз не вдається перевірити оновлення';

  @override
  String get wizardStepPasscodeTitle => 'Захисти кодом';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Задай код із 4 або 6 цифр зараз чи пропусти й налаштуй пізніше в розділі «Безпека».';

  @override
  String get wizardStepAiTitle => 'Скануй чеки';

  @override
  String get wizardStepAiSubtitle =>
      'Сфотографуй чек, і витрата заповниться сама.';

  @override
  String get wizardAiSlide1Title => 'Одне фото — і записано';

  @override
  String get wizardAiSlide1Body =>
      'Сфотографуй чек або обери фото з галереї: сума, дата, час і магазин заповняться самі.';

  @override
  String get wizardAiSlide2Title =>
      'Потрібно точніше? Скористайся штучним інтелектом';

  @override
  String get wizardAiSlide2Body =>
      'Сервіс на кшталт Gemini, Claude або ChatGPT може прочитати чек замість телефона. Потрібен ключ API: особистий код, який ти створюєш на їхньому сайті і вставляєш сюди.';

  @override
  String get wizardAiSlide3Title => 'Повний контроль і швидке підтвердження';

  @override
  String get wizardAiSlide3Body =>
      'Перед збереженням ти завжди перевіряєш дані. Змінити або вимкнути сервіс можна будь-коли: Налаштування → Додатково.';

  @override
  String get wizardReceiptsEyebrow => 'ЧЕКИ';

  @override
  String get wizardOcrSlideTitle => 'Усе на телефоні, без ключів';

  @override
  String get wizardOcrSlideBody =>
      'Телефон розпізнає текст на чеку й знаходить суму, дату й магазин. Фото нікому не надсилається.';

  @override
  String get ocrIntroTitle => 'Як працює OCR';

  @override
  String get ocrIntroBody =>
      'OCR — це оптичне розпізнавання символів: телефон перетворює текст із фото на слова й числа, зрозумілі застосунку.';

  @override
  String get ocrIntroStep1 => 'Ти фотографуєш чек або обираєш фото з галереї.';

  @override
  String get ocrIntroStep2 =>
      'Телефон читає текст, а застосунок шукає суму, дату й магазин.';

  @override
  String get ocrIntroStep3 => 'Ти перевіряєш дані та зберігаєш витрату.';

  @override
  String get ocrIntroNote =>
      'Це безкоштовно, і фото читається на телефоні. На вицвілих або зім\'ятих чеках можливі помилки: там ШІ зазвичай точніший.';

  @override
  String get ocrIntroActivate => 'Увімкнути OCR';

  @override
  String get ocrIntroEnabled => 'OCR увімкнено';

  @override
  String get ocrIntroDeactivate => 'Вимкнути OCR';

  @override
  String get wizardProvidersActive => 'Увімкнені способи';

  @override
  String get wizardOcrRowSub => 'Читає сам телефон, безкоштовно';

  @override
  String get securityNotifDetailsRow => 'Показувати вміст сповіщень';

  @override
  String get securityNotifDetailsSub =>
      'Якщо вимкнено, суми й магазину немає у сповіщеннях';

  @override
  String get securitySectionTitle => 'Безпека';

  @override
  String get securityPasscodeRow => 'Блокування кодом';

  @override
  String get securityPasscodeActive => 'Код увімкнено';

  @override
  String get securityPasscodeNotSet => 'Код не задано';

  @override
  String get securitySetPasscode => 'Задати код';

  @override
  String get securityChangePasscode => 'Змінити код';

  @override
  String get securityRemovePasscode => 'Видалити код';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Придумай код із $digits цифр';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits цифр';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Введи поточний код';

  @override
  String get securityVerifyToRemoveTitle => 'Введи код, щоб видалити його';

  @override
  String get securityTimeoutRow => 'Запитувати код';

  @override
  String get securityTimeoutImmediate => 'Одразу';

  @override
  String get securityTimeout1Min => 'Через 1 хвилину';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Через $minutes хв';
  }

  @override
  String get securityConfirmPinTitle => 'Підтвердь код';

  @override
  String get securityEnterPinTitle => 'Введи код';

  @override
  String get securityPinWrong => 'Неправильний код, спробуй ще раз';

  @override
  String get securityPinMismatch => 'Коди не збігаються';

  @override
  String get securityPasscodeSavedToast => 'Код збережено';

  @override
  String get securityPasscodeRemovedToast => 'Код видалено';

  @override
  String get securityBiometricLabel => 'Вхід за біометрією';

  @override
  String get securityFingerprintLabel => 'Відбиток пальця';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Спершу додай відбиток або обличчя в налаштуваннях пристрою';

  @override
  String get securityBiometricSub =>
      'Швидке розблокування обличчям або відбитком';

  @override
  String get securityBiometricReason =>
      'Підтвердь особу, щоб відкрити Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Струсити, щоб приховати суми';

  @override
  String get securityShakeToHideSub =>
      'Хтось дивиться? Струси телефон, і суми зникнуть. Струси ще раз, щоб їх побачити.';

  @override
  String get securityHideAmountsRow => 'Приховати суми';

  @override
  String get securityHideAmountsSub => 'Замість цифр видно крапки';

  @override
  String get exportRowTitle => 'Експорт даних';

  @override
  String get exportRowSub => 'Збережи копію операцій, щоб відкрити її в Excel';

  @override
  String get importRowTitle => 'Імпорт даних';

  @override
  String get importRowSub =>
      'Перенеси операції з іншого застосунку, банку або Excel';

  @override
  String get exportSheetTitle => 'Експорт операцій';

  @override
  String get exportFormatLabel => 'Формат файлу';

  @override
  String get exportPeriodLabel => 'Період';

  @override
  String get exportRange30 => 'Останні 30 днів';

  @override
  String get exportRange60 => 'Останні 60 днів';

  @override
  String get exportRange365 => 'Останні 365 днів';

  @override
  String get exportRangeAll => 'Увесь час';

  @override
  String get exportRangeCustom => 'Власний період';

  @override
  String get exportDateFrom => 'З';

  @override
  String get exportDateTo => 'До';

  @override
  String exportCountPreview(int count) {
    return 'Обрано операцій для експорту: $count';
  }

  @override
  String get exportActionButton => 'Експортувати файл';

  @override
  String get exportNoTransactions => 'За обраний період операцій немає.';

  @override
  String exportSuccessMessage(int count) {
    return 'Експортовано операцій: $count';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Імпортовано операцій: $count';
  }

  @override
  String get avatarPickerTitle => 'Фото профілю';

  @override
  String get avatarChangePhoto => 'Змінити фото профілю';

  @override
  String get avatarChooseGallery => 'Галерея';

  @override
  String get avatarTakePhoto => 'Зробити фото';

  @override
  String get avatarCameraErrorToast =>
      'Не вдається відкрити камеру на цьому пристрої';

  @override
  String get debugLogsTitle => 'Системні журнали';

  @override
  String get debugLogsSub => 'Перегляд та експорт локальних журналів';

  @override
  String get debugLogsExportAction => 'Експорт';

  @override
  String get debugLogsClearAction => 'Очистити журнали';

  @override
  String get debugLogsExportedToast => 'Файл журналу експортовано';

  @override
  String get debugLogsClearedToast => 'Журнали очищено';

  @override
  String get debugLogsEmpty => 'Немає записів для обраного фільтра';

  @override
  String get debugDistributionTitle => 'Канал Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Імітує окремий APK або версію з Google Play';

  @override
  String get debugPlayIntro => 'Показати стартову анімацію';

  @override
  String get debugPlayIntroSub =>
      'Повторює анімацію першого запуску, не чіпаючи дані';

  @override
  String get debugTestUpdatePrompt => 'Перевірити вікно оновлення';

  @override
  String get debugTestUpdatePromptSub =>
      'Попередній перегляд вікна для поточної платформи й каналу';

  @override
  String get updatePromptTitle => 'Доступне оновлення';

  @override
  String get updatePromptIosBody =>
      'Вийшла нова версія Diamond-Aevum. Онови застосунок, щоб отримати нові функції та поліпшення.';

  @override
  String get updatePromptPlayStoreBody =>
      'Нова версія Diamond-Aevum доступна в Google Play. Онови застосунок у магазині.';

  @override
  String get updatePromptStandaloneBody =>
      'Доступна нова версія. Її можна завантажити й установити прямо в застосунку.';

  @override
  String get updateStandaloneDownloadAction => 'Завантажити й оновити';

  @override
  String get updateInstallNowAction => 'Установити оновлення';

  @override
  String get updateStandaloneReadyBody =>
      'APK завантажено: можна встановлювати.';

  @override
  String get updateChangelogTitle => 'Що нового';

  @override
  String get updateDownloadFailed => 'Не вдалося завантажити. Спробуй пізніше.';

  @override
  String get updateInstallPermissionToast =>
      'Дозволь установлення з цього джерела та знову натисни «Установити».';

  @override
  String get permissionCameraGrantedToast => 'Доступ до камери ввімкнено';

  @override
  String get permissionCameraDeniedToast => 'Доступ до камери заборонено';

  @override
  String get permissionGalleryGrantedToast => 'Доступ до фото ввімкнено';

  @override
  String get permissionGalleryDeniedToast => 'Доступ до фото заборонено';

  @override
  String get avatarResetDefault => 'Типове';

  @override
  String get avatarTabMesh => 'Градієнти';

  @override
  String get avatarTabPalettes => 'Палітри кольорів';

  @override
  String get avatarCropSquareTitle => 'Квадратне обрізання 1:1';

  @override
  String get avatarCropSquareHint =>
      'Масштабуй або рухай фото всередині квадрата: у профілі воно буде круглим.';

  @override
  String get settingsThemesLightGroup => 'Світлі теми';

  @override
  String get settingsThemesDarkGroup => 'Темні теми';

  @override
  String get settingsThemesShowMore => 'Показати більше';

  @override
  String get settingsThemesShowLess => 'Показати менше';

  @override
  String get themeClassicWhite => 'Класична біла';

  @override
  String get themeClassicDark => 'Класична темна';

  @override
  String get themeLightPorcelain => 'Порцеляна';

  @override
  String get themeLightGlacier => 'Льодовик';

  @override
  String get themeLightCashmere => 'Кашемір';

  @override
  String get themeLightRoseQuartz => 'Рожевий кварц';

  @override
  String get themeLightBotanical => 'Ботаніка';

  @override
  String get themeLightBordeaux => 'Слонова кістка й рубін';

  @override
  String get themeLightPeachAqua => 'Персик і шавлія';

  @override
  String get themeLightSkyCream => 'Кремове небо';

  @override
  String get themeDarkObsidian => 'Бурштиновий сланець';

  @override
  String get themeDarkNightfall => 'Північ';

  @override
  String get themeDarkPinewood => 'Сосновий ліс';

  @override
  String get themeDarkVelvetPlum => 'Нічний рубін';

  @override
  String get themeDarkTwilight => 'Лаванда';

  @override
  String get themeDarkMochaGold => 'Шампань';

  @override
  String get themeDarkCobalt => 'Кобальт';

  @override
  String get themeDarkEmerald => 'Смарагд';

  @override
  String get settingsUpdatesAutoCheck => 'Автоматична перевірка';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Під час запуску застосунок скаже, чи є нова версія';

  @override
  String get settingsUpdatesCheckNow => 'Перевірити оновлення';

  @override
  String get settingsUpdatesUpToDate => 'У тебе остання версія Diamond-Aevum';

  @override
  String get catIncSalary => 'Зарплата';

  @override
  String get catIncGifts => 'Подарунки';

  @override
  String get catIncOtherIncome => 'Інші доходи';

  @override
  String get catIncLoan => 'Позика';

  @override
  String get catIncParentalLeave => 'Відпустка для догляду за дитиною';

  @override
  String get catIncInsurance => 'Страхова виплата';

  @override
  String get catIncRefunds => 'Повернення коштів';

  @override
  String get catIncSales => 'Продажі';

  @override
  String get catIncInvestments => 'Інвестиції';

  @override
  String get catIncBonus => 'Премія';

  @override
  String get catIncRent => 'Дохід від оренди';

  @override
  String get catIncOther => 'Інше';

  @override
  String get catExpGroceries => 'Продукти';

  @override
  String get catExpHome => 'Дім';

  @override
  String get catExpLeisure => 'Дозвілля';

  @override
  String get catExpHealth => 'Здоров\'я';

  @override
  String get catExpShopping => 'Покупки';

  @override
  String get catExpTransport => 'Транспорт';

  @override
  String get catExpStudy => 'Навчання';

  @override
  String get catExpGifts => 'Подарунки';

  @override
  String get catExpBeauty => 'Краса';

  @override
  String get catExpWork => 'Робота';

  @override
  String get catExpOther => 'Інше';

  @override
  String get catExpFuel => 'Пальне';

  @override
  String get settingsSectionPrivacy => 'Конфіденційність';

  @override
  String get settingsSectionFeedback => 'Відгуки';

  @override
  String get privacyRowTitle => 'Політика конфіденційності';

  @override
  String get privacyRowSub =>
      'Які дані використовує застосунок і куди вони йдуть';

  @override
  String get legalNotesRowTitle => 'Правова інформація';

  @override
  String get legalNotesRowSub =>
      'Гроші, чеки й торгові марки: що потрібно знати';

  @override
  String get legalUpdated => 'Останнє оновлення: 1 січня 2027 р.';

  @override
  String get legalStorageTitle => 'Твої дані залишаються на пристрої';

  @override
  String get legalStorageBody =>
      'Профіль, операції, бюджети, категорії, події та налаштування зберігаються лише на цьому пристрої. Розробник не має серверів, що їх отримують, не бачить їх і не збирає. Код доступу (у вигляді гешу) і твої ключі API лежать у захищеному сховищі системи.';

  @override
  String get legalNetworkTitle => 'Коли застосунок виходить в інтернет';

  @override
  String get legalNetworkBody =>
      '• Оновлення: застосунок читає файл версії з GitHub і, якщо захочеш, завантажує звідти оновлення. GitHub отримує технічні дані, наприклад твою IP-адресу.\n• Сканування через Gemini, Claude або ChatGPT, лише якщо ти його ввімкнеш: фото чека надсилається до Google, Anthropic або OpenAI із твоїм ключем API.\n• Локальна модель, лише якщо ти її ввімкнеш: фото надсилається на вказану тобою адресу.\n• OCR на пристроях Android: фото й текст обробляються на телефоні, але компонент Google ML Kit надсилає Google технічні дані про використання та продуктивність. На iPhone розпізнавання виконує Apple Vision на пристрої.\n• Активні користувачі, лише якщо ти погодишся: раз на день застосунок повідомляє сайту розробника, що його відкрили, а першого разу — що це нове встановлення. Він не надсилає ані ідентифікаторів, ані твоїх даних: сайт зберігає лише загальну кількість відкриттів за кожен день. Як за будь-якого з\'єднання, Cloudflare, де розміщено сайт, отримує IP-адресу; розробник її не зберігає.\n• Відгуки, лише коли ти натискаєш «Надіслати»: той самий сайт отримує повідомлення, email, якщо ти його вкажеш, мову, версію застосунку та систему.';

  @override
  String get legalPermissionsTitle => 'Дозволи';

  @override
  String get legalPermissionsBody =>
      'Камера, фото, календар, сповіщення та біометрія необов\'язкові й потрібні лише для своїх функцій. Застосунок ніколи не отримує даних відбитка чи обличчя. Відкликати дозволи можна будь-коли в налаштуваннях системи.';

  @override
  String get legalRightsTitle => 'Ти керуєш своїми даними';

  @override
  String get legalRightsBody =>
      'Дані можна змінити в застосунку, експортувати операції у CSV або Excel і видалити все: Налаштування → Небезпечна зона → Видалити всі дані. Для даних, які обробляють Google, Anthropic, OpenAI або GitHub, діють їхні власні правила.';

  @override
  String get legalFinanceTitle => 'Не фінансова консультація';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum — інструмент для особистих записів. Він не дає фінансових, податкових, бухгалтерських чи інвестиційних порад, не під\'єднується до банківських рахунків і не переказує гроші.';

  @override
  String get legalReceiptsTitle => 'Чеки й автоматичне читання';

  @override
  String get legalReceiptsBody =>
      'Значення, прочитані ШІ або OCR, можуть бути неправильними: завжди перевіряй їх перед збереженням. Скан не замінює оригінал: зберігай його, якщо він потрібен для гарантії, знижок чи податків.';

  @override
  String get legalTrademarksTitle => 'Торговельні марки';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple та інші назви й логотипи належать їхнім власникам. Diamond-Aevum — незалежний проєкт, не пов\'язаний із ними й не схвалений ними.';

  @override
  String get legalContactTitle => 'Контакти';

  @override
  String get legalContactBody =>
      'Із запитаннями пиши через «Надіслати відгук»: Налаштування → Відгуки. Повідомлення надійде розробнику особисто. Можна також створити звернення на GitHub, але там воно публічне: не вказуй особистих даних.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Відкрити проєкт на GitHub';

  @override
  String get licensesRowTitle => 'Ліцензії відкритого ПЗ';

  @override
  String get licensesRowSub => 'Шрифт Inter, Flutter і бібліотеки';

  @override
  String get settingsSectionDanger => 'Небезпечна зона';

  @override
  String get eraseRowTitle => 'Видалити всі дані';

  @override
  String get eraseRowSub => 'Стерти все й почати заново';

  @override
  String get eraseConfirmTitle => 'Видалити всі дані?';

  @override
  String get eraseConfirmBody =>
      'Профіль, операції, бюджети, категорії, події застосунку, фото, код, ключі API, налаштування та журнали буде видалено з цього пристрою.\n\nЕкспортовані файли й події в календарях телефона залишаться. Якщо потрібна копія, спершу експортуй дані.';

  @override
  String get eraseVerifyTitle => 'Введи код, щоб видалити дані';

  @override
  String get eraseFinalTitle => 'Цю дію не можна скасувати';

  @override
  String get eraseFinalBody =>
      'Відновити дані буде неможливо. Видалити їх назавжди?';

  @override
  String get eraseFinalAction => 'Видалити все';

  @override
  String get currencyCommonHeading => 'НАЙЧАСТІШІ';

  @override
  String get currencyAllHeading => 'УСІ ВАЛЮТИ';

  @override
  String get currencySearchHint => 'Пошук валюти або країни';

  @override
  String get currencySearchEmpty => 'Валюту не знайдено.';

  @override
  String get currencyNoConversionNote =>
      'Уже збережені суми не перераховуються.';

  @override
  String get calendarTypeEvent => 'Подія';

  @override
  String get calendarTypeChecklist => 'Список';

  @override
  String get calendarTypeEventSub =>
      'Зберігається в календарі телефона, з нагадуванням.';

  @override
  String get calendarTypeChecklistSub =>
      'Залишається лише в цьому застосунку, пункти можна позначати. Не надсилає нагадувань.';

  @override
  String get calendarReminderRow => 'Нагадування';

  @override
  String get calendarReminderNone => 'Немає';

  @override
  String get calendarReminderAtTime => 'У момент події';

  @override
  String calendarReminderMinutesBefore(int count) {
    return 'За $count хв';
  }

  @override
  String get calendarReminderHourBefore => 'За 1 годину';

  @override
  String get calendarReminderDayBefore => 'За 1 день';

  @override
  String get calendarReminderDayBeforeAt9 => 'Напередодні о 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Збережено в календарі $name';
  }

  @override
  String get calendarErrorPermission =>
      'Щоб зберегти подію на телефоні, потрібен доступ до календаря. Дозволь його або обери «Список».';

  @override
  String get calendarErrorSave =>
      'Календар телефона не прийняв зміну. Спробуй ще раз або зміни подію в застосунку календаря.';

  @override
  String get betaDialogTitle => 'Бета-версія';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum ще в розробці: щось може змінюватися або працювати не ідеально. Про всяк випадок час від часу експортуй дані в Налаштуваннях.';

  @override
  String get aiKeyCheckingTitle => 'Перевіряю ключ…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Надсилаю до $provider маленький тестовий запит.';
  }

  @override
  String get aiKeyWorkingTitle => 'Ключ працює';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider відповів. Тепер можна сканувати чеки.';
  }

  @override
  String get aiKeyQuotaTitle => 'Ключ правильний, ліміт вичерпано';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company упізнає ключ, але доступні запити поки закінчилися. Ключ збережено: спробуй пізніше.';
  }

  @override
  String get aiKeyRejectedTitle => 'Ключ не працює';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company відхилив його, тому він не збережений. Перевір, чи ключ скопійовано повністю.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Не вдалося перевірити ключ';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider не відповів. Перевір з\'єднання та спробуй ще раз.';
  }

  @override
  String get aiKeyFixAction => 'Виправити ключ';

  @override
  String get aiKeyRetryAction => 'Спробувати знову';

  @override
  String get aiKeySaveAnywayAction => 'Зберегти без перевірки';

  @override
  String get checklistNewTitle => 'Новий список';

  @override
  String get checklistEditTitle => 'Змінити список';

  @override
  String get checklistTitleHint => 'Напр. покупки, рахунки до сплати...';

  @override
  String get checklistItemsLabel => 'Пункти';

  @override
  String checklistItemHint(int number) {
    return 'Пункт $number';
  }

  @override
  String get checklistAddItem => 'Додати пункт';

  @override
  String get paydayReminderRow => 'Нагадування про зарплату';

  @override
  String get paydayReminderRowSub => 'Близько 9:00 у день зарплати';

  @override
  String get paydayReminderTitle => 'Сьогодні день зарплати';

  @override
  String get paydayReminderBody =>
      'Починається новий період. Коли вона прийде, запиши дохід.';

  @override
  String get notificationsBenefitReceipt => 'Сповіщення, коли чек прочитано';

  @override
  String get paydaySnoozeAction => 'Нагадати ввечері';

  @override
  String get paydaySnoozedLabel => 'Нагадаю сьогодні ввечері, близько 20:00.';

  @override
  String get paydayCardAdd => 'Записати дохід';

  @override
  String get paydayEveningTitle => 'Зарплата прийшла?';

  @override
  String get paydayEveningBody => 'Якщо прийшла, запиши дохід.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Коли ти скануєш чек, фото залишає телефон і надсилається напряму через HTTPS до API Anthropic з твоїм особистим ключем API.\n• Застосунок не використовує проміжних серверів: отримані дані й ключ зберігаються лише на твоєму пристрої.\n• Перед зйомкою закрий зайві особисті дані (наприклад, номер картки).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Як $company використовує фото';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• За комерційними умовами Anthropic дані, надіслані через API, не використовуються для навчання моделей без твоєї згоди.\n• Зазвичай Anthropic зберігає їх 30 днів, а довше — лише в особливих випадках, наприклад за законом або через зловживання.\n• Сервіс платний: витрати списуються з твого облікового запису Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Коли ти скануєш чек, фото залишає телефон і надсилається напряму через HTTPS до API OpenAI з твоїм особистим ключем API.\n• Застосунок не використовує проміжних серверів: отримані дані й ключ зберігаються лише на твоєму пристрої.\n• Перед зйомкою закрий зайві особисті дані (наприклад, номер картки).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• За комерційними умовами OpenAI дані, надіслані через API, не використовуються для навчання моделей без твоєї згоди.\n• Зазвичай OpenAI зберігає їх 30 днів, а довше — лише в особливих випадках, наприклад за законом або через зловживання.\n• Сервіс платний: витрати списуються з твого облікового запису OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Прочитати умови $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Мені є 18 років, я приймаю умови $company і розумію, що фото чеків надсилаються з мого пристрою до $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Увімкнути $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Ключ правильний, немає коштів';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company упізнає ключ, але на обліковому записі немає коштів. Ключ збережено: поповни рахунок, щоб сканувати.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'На обліковому записі $company закінчилися кошти. Поповни його або обери інший спосіб.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Модель більше не доступна на сервері або не читає зображень. Перевір її: Налаштування → Додатково.';

  @override
  String get localModelName => 'Локальна модель';

  @override
  String get localModelShort => 'Локально';

  @override
  String get localModelRowSub => 'Для досвідчених: ШІ на твоєму комп\'ютері';

  @override
  String get localModelIntro =>
      'Використовуй модель, що працює на твоєму комп\'ютері, сервері або телефоні. Фото надсилається лише на вказану тут адресу.';

  @override
  String get localModelHelp =>
      'Працює з Ollama, LM Studio, llama.cpp та іншими програмами, сумісними з API OpenAI. Модель має вміти читати зображення. Телефон і комп\'ютер мають бути в одній мережі, а програма — приймати з\'єднання з мережі (в Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Адреса сервера';

  @override
  String get localModelKeyLabel => 'Ключ API (необов\'язково)';

  @override
  String get localModelModelLabel => 'Модель';

  @override
  String get localModelModelHint => 'Назва моделі';

  @override
  String get localModelFindAction => 'Знайти моделі';

  @override
  String get localModelNoneFound =>
      'Сервер відповідає, але моделей на ньому немає. Завантаж модель або впиши назву.';

  @override
  String get localModelAddressInvalid =>
      'Неправильна адреса. Приклад: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Поза домашньою мережею потрібна адреса https, інакше фото передавалися б без захисту.';

  @override
  String get localModelCheckingTitle => 'Перевіряю модель…';

  @override
  String get localModelCheckingBody =>
      'Перший запуск може тривати кілька хвилин.';

  @override
  String get localModelWorkingTitle => 'Модель працює';

  @override
  String get localModelFailedTitle => 'Модель відповідає неправильно';

  @override
  String get localModelUnreachableTitle => 'Сервер недоступний';

  @override
  String get localModelUnreachableBody =>
      'Перевір, чи програму запущено, чи адреса правильна й чи телефон у тій самій мережі.';

  @override
  String get localModelKeyRejected => 'Сервер відхилив ключ API.';

  @override
  String get localModelMissing =>
      'Сервер не знає цієї моделі. Перевір назву або адресу.';

  @override
  String get localModelNoVision =>
      'Ця модель не читає зображень. Обери ту, яка вміє.';

  @override
  String get localModelIncompatible =>
      'Застосунок не розуміє відповіді сервера.';

  @override
  String get localModelFixAction => 'Змінити дані';

  @override
  String get localModelRemoveAction => 'Видалити модель';

  @override
  String get localModelSavedToast => 'Локальну модель збережено';

  @override
  String get localModelRemovedToast => 'Локальну модель видалено';

  @override
  String get importTitle => 'Імпорт операцій';

  @override
  String get importReading => 'Читаю файл…';

  @override
  String get importSaving => 'Зберігаю операції…';

  @override
  String importFoundTitle(int count) {
    return 'Операцій для імпорту: $count';
  }

  @override
  String get importNothingTitle => 'Нічого нового для імпорту';

  @override
  String importPeriod(String start, String end) {
    return 'З $start до $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Доходи ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Витрати ($count)';
  }

  @override
  String get importSkippedTitle => 'Пропущені рядки';

  @override
  String get importSkippedDuplicates => 'Уже є в застосунку';

  @override
  String get importSkippedTransfers => 'Перекази між своїми рахунками';

  @override
  String get importSkippedUnfinished => 'В очікуванні, скасовані або відхилені';

  @override
  String get importSkippedUnreadable => 'Без правильної дати або суми';

  @override
  String get importForeignTitle => 'Додати суми в інших валютах';

  @override
  String importForeignSub(int count, String currencies) {
    return 'Операцій у $currencies: $count. Число залишиться тим самим, без перерахунку.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Створити відсутні категорії ($count)';
  }

  @override
  String get importMonthFirst => 'Місяць стоїть перед днем';

  @override
  String get importMonthFirstSub =>
      'Дати у файлі можна прочитати двома способами: перевір період вище.';

  @override
  String get importColumnsTitle => 'Стовпці файлу';

  @override
  String get importColumnsHint =>
      'Якщо щось не так, торкнися рядка й обери потрібний стовпець.';

  @override
  String get importColumnsNeeded =>
      'Не вдалося розпізнати всі стовпці. Вкажи хоча б дату й суму.';

  @override
  String get importColumnNone => 'Немає';

  @override
  String importColumnNumber(int number) {
    return 'Стовпець $number';
  }

  @override
  String get importFieldDate => 'Дата';

  @override
  String get importFieldAmount => 'Сума';

  @override
  String get importFieldIncome => 'Сума доходів';

  @override
  String get importFieldExpense => 'Сума витрат';

  @override
  String get importFieldType => 'Дохід або витрата';

  @override
  String get importFieldCategory => 'Категорія';

  @override
  String get importFieldNote => 'Нотатка';

  @override
  String get importFieldCurrency => 'Валюта';

  @override
  String get importAction => 'Імпортувати';

  @override
  String get importDoneTitle => 'Імпорт завершено';

  @override
  String get importErrorTitle => 'Не вдається прочитати файл';

  @override
  String get importErrorOldExcel =>
      'Це старий файл Excel (.xls) або він захищений паролем. Відкрий його в Excel, Google Таблицях або LibreOffice, збережи як .xlsx або CSV і спробуй знову.';

  @override
  String get importErrorEmpty => 'Файл порожній або більший за 20 МБ.';

  @override
  String get importErrorUnreadable =>
      'Це не таблиця, яку знає застосунок. Потрібен файл CSV, Excel (.xlsx) або OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Надіслати відгук';

  @override
  String get feedbackRowSub => 'Повідом про проблему або запропонуй функцію';

  @override
  String get languageSearchHint => 'Пошук мови';

  @override
  String get languageSearchEmpty => 'Мову не знайдено.';

  @override
  String get amountsHiddenToast => 'Дані приховано';

  @override
  String get amountsShownToast => 'Дані видно';

  @override
  String get helpRowTitle => 'Як працює застосунок';

  @override
  String get helpRowSub => 'Головне простими словами';

  @override
  String get helpCycleTitle => 'Від зарплати до зарплати';

  @override
  String get helpCycleBody =>
      'Обери день, коли приходить зарплата. Якщо це 27-ме, то для застосунку місяць триває з 27-го по 26-те. Велика сума на вкладці «Головна» — це те, що залишилося: доходи мінус витрати.';

  @override
  String get helpMoneyTitle => 'Доходи й витрати';

  @override
  String get helpMoneyBody =>
      'На вкладці «Фінанси» натисни «Додати» і впиши, скільки витрачено або отримано. На вкладці «Графік» видно, куди йдуть гроші, і можна задати ліміт для кожної категорії.';

  @override
  String get helpReceiptsTitle => 'Чеки';

  @override
  String get helpReceiptsBody =>
      'Сфотографуй чек, і застосунок спробує сам вписати суму, дату й магазин. Він може помилитися: завжди перевіряй перед збереженням.';

  @override
  String get helpCalendarTitle => 'Події та списки';

  @override
  String get helpCalendarBody =>
      'На вкладці «Календар» видно, скільки витрачено за кожен день. Там само можна записувати події та вести списки з позначками.';

  @override
  String get helpDataTitle => 'Де зберігаються дані';

  @override
  String get helpDataBody =>
      'Лише на цьому телефоні, без облікового запису. Якщо загубити телефон або видалити застосунок, дані теж зникнуть: час від часу зберігай копію через «Експорт даних».';

  @override
  String get usageRowTitle => 'Підрахунок активних користувачів';

  @override
  String get usageRowSub =>
      'Рахує, хто користується застосунком, без імені та сум';

  @override
  String get usageStepTitle =>
      'Можна порахувати тебе серед тих, хто користується застосунком?';

  @override
  String get usageStepSubtitle =>
      'Так ми дізнаємося лише, скільки людей користується Diamond-Aevum. Більше нічого.';

  @override
  String get usageSentTitle => 'Що надсилається раз на день';

  @override
  String get usageSentBody =>
      'Лише те, що застосунок відкрили, а першого разу — що це нове встановлення.';

  @override
  String get usageNotSentTitle => 'Що не надсилається';

  @override
  String get usageNotSentBody =>
      'Ім\'я, email, суми, операції, події та те, що ти робиш у застосунку.';

  @override
  String get usageChangeNote =>
      'Передумати можна будь-коли: Налаштування → Конфіденційність.';

  @override
  String get usageAccept => 'Так, порахуйте мене';

  @override
  String get usageDecline => 'Ні, дякую';

  @override
  String get feedbackIntro => 'Повідомлення надійде розробнику особисто.';

  @override
  String get feedbackMessageLabel => 'Повідомлення';

  @override
  String get feedbackMessageHint => 'Що не працює або чого бракує?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Лише якщо потрібна відповідь';

  @override
  String feedbackAttached(String details) {
    return 'Разом із повідомленням надсилаються мова, версія застосунку та система: $details.';
  }

  @override
  String get feedbackSend => 'Надіслати';

  @override
  String get feedbackSentTitle => 'Дякуємо!';

  @override
  String get feedbackSentBody => 'Повідомлення доставлено.';

  @override
  String get feedbackErrorEmail => 'Перевір email: схоже, у ньому помилка.';

  @override
  String get feedbackErrorTooMany =>
      'Забагато повідомлень за короткий час. Спробуй за кілька хвилин.';

  @override
  String get feedbackErrorFailed =>
      'Не вдалося надіслати. Текст залишився тут: перевір з\'єднання і спробуй ще раз.';

  @override
  String get recurringTitle => 'Регулярні платежі';

  @override
  String get recurringIntro =>
      'Оренда, підписки, рахунки: запиши їх один раз, і потрібного дня застосунок сам додасть їх до операцій. Гроші нікуди не переказуються, просто облік лишається точним.';

  @override
  String get recurringNoteHint => 'Напр. Оренда';

  @override
  String get recurringEveryLabel => 'Повторюється';

  @override
  String get repeatWeek => 'Щотижня';

  @override
  String get repeatMonth => 'Щомісяця';

  @override
  String get repeatTwoMonths => 'Кожні 2 місяці';

  @override
  String get repeatThreeMonths => 'Кожні 3 місяці';

  @override
  String get repeatYear => 'Щороку';

  @override
  String get recurringNextLabel => 'Наступного разу';

  @override
  String get recurringDeleteNote => 'Уже додані операції залишаться.';

  @override
  String recurringUpcoming(String amount) {
    return 'До сплати перед зарплатою: $amount';
  }

  @override
  String get widgetDescription => 'Скільки лишається до наступної зарплати';

  @override
  String get widgetStale => 'Відкрий застосунок, щоб оновити';

  @override
  String get securityWidgetRow => 'Показувати суми у віджеті';

  @override
  String get securityWidgetSub =>
      'Якщо вимкнено, віджет показує крапки: його видно й без коду';

  @override
  String get helpRecurringTitle => 'Регулярні платежі';

  @override
  String get helpRecurringBody =>
      'У розділі «Фінанси» відкрий регулярні платежі та запиши те, що завжди платиш однаково, наприклад оренду. Потрібного дня застосунок додасть це сам.';

  @override
  String get helpWidgetTitle => 'Віджет';

  @override
  String get helpWidgetBody =>
      'Утримуй палець на головному екрані телефона, вибери «Віджети» і знайди Diamond Aevum: видно, скільки лишається, не відкриваючи застосунок.';

  @override
  String widgetPayday(String days) {
    return '$days до зарплати';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'До сплати $amount';
  }

  @override
  String get emailRowSub => 'Або напиши на пошту';

  @override
  String get emailCopiedToast => 'Адресу пошти скопійовано';
}
