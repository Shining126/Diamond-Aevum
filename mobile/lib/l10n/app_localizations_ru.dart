// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Финансы';

  @override
  String get navBudget => 'График';

  @override
  String get navHome => 'Главная';

  @override
  String get navCalendar => 'Календарь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonAdd => 'Добавить';

  @override
  String get commonEdit => 'Изменить';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonContinue => 'Продолжить';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonOptional => 'Необязательно';

  @override
  String get commonIncome => 'Доходы';

  @override
  String get commonExpense => 'Расходы';

  @override
  String get commonIncomeSingle => 'Доход';

  @override
  String get commonExpenseSingle => 'Расход';

  @override
  String get commonBalance => 'Баланс';

  @override
  String get commonCategory => 'Категория';

  @override
  String get commonCategories => 'Категории';

  @override
  String get commonNote => 'Заметка';

  @override
  String get commonDate => 'Дата';

  @override
  String get commonNoData => 'Нет операций в этом цикле';

  @override
  String get wizardWelcomeTitle => 'Добро пожаловать';

  @override
  String get wizardWelcomeSubtitle =>
      'Записывай, что пришло и что ушло, и смотри, сколько осталось до следующей зарплаты.';

  @override
  String get wizardStart => 'Начать настройку';

  @override
  String get wizardStepIdentityTitle => 'Как тебя зовут?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Имя и фамилия хранятся только на твоём устройстве.';

  @override
  String get wizardFirstName => 'Имя';

  @override
  String get wizardLastName => 'Фамилия';

  @override
  String get wizardFirstNameHint => 'напр. Саша';

  @override
  String get wizardLastNameHint => 'напр. Иваненко';

  @override
  String get wizardStepGenderTitle => 'Как ты себя определяешь?';

  @override
  String get wizardStepGenderSubtitle =>
      'Небольшая деталь, чтобы настроить профиль.';

  @override
  String get wizardStepBirthTitle => 'Когда у тебя день рождения?';

  @override
  String get wizardStepBirthSubtitle =>
      'Дата рождения остаётся личной и хранится только на этом устройстве.';

  @override
  String get wizardStepPaydayTitle => 'Когда приходит зарплата?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Приложение считает от зарплаты до зарплаты, а не с 1-го по 31-е. Так видно, сколько можно потратить на самом деле.';

  @override
  String get wizardStepAppearanceTitle => 'Выбери оформление';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Переключайся между светлым, тёмным и автоматическим в любой момент.';

  @override
  String get wizardGender => 'Пол';

  @override
  String get wizardGenderMale => 'Мужской';

  @override
  String get wizardGenderFemale => 'Женский';

  @override
  String get wizardGenderPreferNot => 'Не хочу указывать';

  @override
  String get wizardBirthDate => 'Дата рождения';

  @override
  String get wizardBirthDateSelect => 'Выбрать дату';

  @override
  String get wizardEmail => 'Эл. почта';

  @override
  String get wizardEmailHint => 'name@example.com';

  @override
  String get wizardStepIncomeTitle => 'Доходы и зарплата';

  @override
  String get wizardStepIncomeSubtitle =>
      'Выбери день, когда приходит зарплата: с него приложение начинает считать каждый месяц.';

  @override
  String get wizardMainIncomeSource => 'Основной источник дохода';

  @override
  String get wizardEstimatedIncome => 'Примерный доход в месяц';

  @override
  String wizardPaydayHelper(int day) {
    return 'Твой финансовый цикл начинается $day-го числа каждого месяца.';
  }

  @override
  String get wizardCurrency => 'Валюта';

  @override
  String get wizardStepSpendingTitle => 'На что ты тратишь больше всего?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Выбери самые частые категории расходов: их можно изменить в любой момент.';

  @override
  String get wizardFinish => 'Войти в Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Зарплата';

  @override
  String get incomeSourceFreelance => 'Фриланс';

  @override
  String get incomeSourceBusiness => 'Бизнес';

  @override
  String get incomeSourcePension => 'Пенсия';

  @override
  String get incomeSourceOther => 'Другое';

  @override
  String homeGreeting(String name) {
    return 'Привет, $name';
  }

  @override
  String get homeCycleNet => 'Доступно';

  @override
  String get homeVsLastMonth => 'к прошлому месяцу';

  @override
  String get homeNextPaydayLabel => 'Следующая зарплата';

  @override
  String commonDaysShort(int days) {
    return '$days дн.';
  }

  @override
  String get homeQuickAddEvent => 'Событие';

  @override
  String get homeTodayAgenda => 'План на сегодня';

  @override
  String get homeNoEventsToday => 'На сегодня событий нет.';

  @override
  String get homeRecentCategories => 'Последние категории';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count операции',
      many: '$count операций',
      few: '$count операции',
      one: '$count операция',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Показать всё';

  @override
  String get homeNoMovements => 'Добавь первый доход или расход, чтобы начать.';

  @override
  String get financeTitle => 'Финансы';

  @override
  String get financeViewTitle => 'Вид раздела «Финансы»';

  @override
  String get financeViewColumns => 'Столбцы';

  @override
  String get financeViewColumnsSub => 'Сравнение доходов и расходов';

  @override
  String get financeViewTrend => 'Динамика';

  @override
  String get financeViewTrendSub => 'Сколько остаётся, день за днём';

  @override
  String get financeViewDays => 'Дни';

  @override
  String get financeViewDaysSub => 'В какие дни ты тратишь больше всего';

  @override
  String get financeViewCompact => 'Компактный';

  @override
  String get financeViewCompactSub => 'Без графика, сразу операции';

  @override
  String get financeTrendLeft => 'Осталось';

  @override
  String get financeTrendToday => 'Сегодня';

  @override
  String get financeDaysTitle => 'Расходы по дням';

  @override
  String get financeDaysLess => 'Меньше';

  @override
  String get financeDaysMore => 'Больше';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня до следующей зарплаты',
      many: '$count дней до следующей зарплаты',
      few: '$count дня до следующей зарплаты',
      one: '$count день до следующей зарплаты',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Зарплатный цикл';

  @override
  String get financeChartTitle => 'Доходы и расходы по периодам';

  @override
  String get financeTransactionsTitle => 'Операции цикла';

  @override
  String get financeAddTransaction => 'Новая операция';

  @override
  String get financeEditTransaction => 'Изменить операцию';

  @override
  String get financeNoteHint => 'напр. продукты, аренда, зарплата...';

  @override
  String get financeAllFilter => 'Все';

  @override
  String get budgetTitle => 'График';

  @override
  String get budgetTabBoth => 'Всё вместе';

  @override
  String get budgetTabExpenses => 'Расходы';

  @override
  String get budgetTabIncome => 'Доходы';

  @override
  String get budgetDetailExpenses => 'Расходы подробно';

  @override
  String get budgetDetailIncome => 'Доходы подробно';

  @override
  String get budgetTotalIncome => 'Всего доходов';

  @override
  String get budgetTotalExpenses => 'Всего расходов';

  @override
  String get budgetSavingsRate => 'Сбережения';

  @override
  String get budgetManageCategories => 'Управление категориями';

  @override
  String get budgetAddCategory => 'Новая категория';

  @override
  String get budgetEditCategory => 'Изменить категорию';

  @override
  String get budgetCategoryName => 'Название категории';

  @override
  String get budgetCategoryColor => 'Цвет';

  @override
  String get budgetCategoryIcon => 'Значок';

  @override
  String get budgetNoExpensesCycle => 'В этом цикле нет расходов.';

  @override
  String get budgetNoIncomeCycle => 'В этом цикле нет доходов.';

  @override
  String get budgetPageTitle => 'Бюджет';

  @override
  String get budgetPeriodCycle => 'Зарплатный цикл';

  @override
  String get budgetPeriodMonth => 'Месяц';

  @override
  String get budgetOverallTitle => 'Обзор бюджета';

  @override
  String get budgetEmptyHint =>
      'Нажми на категорию ниже, чтобы задать лимит расходов, который ты хочешь соблюдать.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Осталось $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Бюджет превышен на $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Лимиты по категориям';

  @override
  String get budgetLimitAmountLabel => 'Лимит расходов';

  @override
  String get budgetRemoveLimit => 'Убрать лимит';

  @override
  String get budgetNoLimitSet => 'Без лимита';

  @override
  String get budgetTapToSetLimit => 'Нажми, чтобы задать бюджет';

  @override
  String get calendarTitle => 'Календарь';

  @override
  String get calendarViewYear => 'Год';

  @override
  String get calendarAddEvent => 'Новое событие';

  @override
  String get calendarEditEvent => 'Изменить событие';

  @override
  String get calendarEventTitle => 'Название';

  @override
  String get calendarEventTitleHint => 'напр. оплата аренды, спортзал...';

  @override
  String get calendarEventTime => 'Время';

  @override
  String get calendarPaydayMarker => 'День зарплаты';

  @override
  String get calendarEventsForDay => 'События в этот день';

  @override
  String get calendarMovementsForDay => 'Операции в этот день';

  @override
  String get calendarNoEventsDay => 'В этот день событий нет.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSectionProfile => 'Профиль';

  @override
  String get settingsSectionFinance => 'Цикл и финансы';

  @override
  String get settingsSectionAppearance => 'Оформление';

  @override
  String get settingsSectionLanguage => 'Язык';

  @override
  String get settingsSectionPermissions => 'Разрешения';

  @override
  String get settingsSectionAdvanced => 'Дополнительно';

  @override
  String get settingsSectionInfo => 'О приложении';

  @override
  String get settingsCameraRow => 'Камера';

  @override
  String get settingsGalleryRow => 'Галерея';

  @override
  String get settingsAuthorRow => 'Автор';

  @override
  String get settingsLicenseRow => 'Лицензия';

  @override
  String get settingsSectionDebug => 'Инструменты тестирования (Debug)';

  @override
  String get settingsEditProfile => 'Изменить профиль';

  @override
  String get settingsPaydayRow => 'День зарплаты';

  @override
  String get financeChooseCategory => 'Выбери категорию';

  @override
  String get financeShowMore => 'Показать ещё';

  @override
  String financeSavedInPeriod(String range) {
    return 'Сохранено в периоде $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return '$day-го числа каждого месяца';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Примерный доход в месяц';

  @override
  String get settingsCurrencyRow => 'Валюта';

  @override
  String get settingsCategoriesRow => 'Управление категориями';

  @override
  String get settingsThemeMode => 'Яркость';

  @override
  String get settingsThemeAuto => 'Авто';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsLanguageRow => 'Язык приложения';

  @override
  String get settingsLanguageSystem => 'Как в системе';

  @override
  String get settingsDebugEnabledToast => 'Режим Debug включён';

  @override
  String get settingsDebugDisabledToast => 'Режим Debug выключен';

  @override
  String get settingsDebugSeedData => 'Загрузить тестовые данные';

  @override
  String get settingsDebugSeedDataSub =>
      'Добавляет примеры доходов, расходов и событий в текущий цикл';

  @override
  String get settingsDebugSeedDone =>
      'Тестовые данные добавлены в текущий цикл';

  @override
  String get settingsDebugClearData => 'Очистить операции и календарь';

  @override
  String get settingsDebugClearDataSub =>
      'Удаляет все сохранённые операции и события';

  @override
  String get settingsDebugClearDone => 'Операции и события удалены';

  @override
  String get settingsDebugResetCategories => 'Сбросить категории';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Возвращает 12 категорий доходов и 12 расходов';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Стандартные категории восстановлены';

  @override
  String get settingsRestartWizard => 'Пройти настройку заново';

  @override
  String get settingsRestartWizardSub =>
      'Настроить заново профиль, день зарплаты и предпочтения';

  @override
  String get settingsSectionDataSync => 'Синхронизация данных';

  @override
  String get settingsSearchHint => 'Поиск в настройках...';

  @override
  String settingsSearchEmpty(String query) {
    return 'По запросу «$query» ничего не найдено';
  }

  @override
  String get settingsProServerRow => 'Аккаунт и личный сервер';

  @override
  String get settingsProServerRowSub =>
      'Подключи свой сервер для синхронизации и резервных копий';

  @override
  String get settingsProServerSubtitle =>
      'Подключи аккаунт к личному серверу, чтобы синхронизировать данные и резервные копии между устройствами.';

  @override
  String get settingsProServerUrlLabel => 'Адрес сервера';

  @override
  String get settingsProServerTokenLabel => 'Аккаунт / Токен';

  @override
  String get settingsProAiRow => 'Чтение чеков';

  @override
  String get settingsProAiRowSub => 'Кто читает твои чеки: телефон или ИИ';

  @override
  String get settingsProAiEyebrow => 'СКАНИРОВАНИЕ ЧЕКОВ С ИИ';

  @override
  String get settingsProAiSheetTitle => 'Чтение чеков';

  @override
  String get settingsProAiSubtitle =>
      'Сфотографируй чек, и приложение само впишет сумму, дату и магазин. Выбери, кто его читает: можно включить несколько вариантов.';

  @override
  String get settingsProUnavailableNotice =>
      'Эта функция PRO пока не работает: она появится в одном из обновлений.';

  @override
  String get aiConfigureAction => 'Настроить';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Настройка $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Изменить $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Как получить ключ API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Ключ API — это личный код: с ним приложение использует Gemini через твой аккаунт. Открой Google AI Studio, войди через Google, нажми «Create API key», скопируй код и вставь его сюда.';

  @override
  String get aiKeyGuideClaude =>
      'Ключ API — это личный код: с ним приложение использует Claude через твой аккаунт. Открой Claude Console, перейди в API Keys, создай ключ и вставь его сюда. Это платно: нужны средства на счёте, и каждый чек чего-то стоит.';

  @override
  String get aiKeyGuideChatGpt =>
      'Ключ API — это личный код: с ним приложение использует ChatGPT через твой аккаунт. Открой OpenAI Platform, перейди в API Keys, создай ключ и вставь его сюда. Это платно: нужны средства на счёте, и каждый чек чего-то стоит. Подписка ChatGPT не включает API.';

  @override
  String get aiGeminiConsentTitle => 'Условия и конфиденциальность';

  @override
  String get aiGeminiConsentDataHeading => 'Данные покидают устройство';

  @override
  String get aiGeminiConsentDataBody =>
      '• Когда ты сканируешь чек, фото уходит с телефона и отправляется напрямую по HTTPS в API Google Gemini с твоим личным ключом API.\n• Приложение не использует промежуточные серверы: извлечённые данные и ключ хранятся только на твоём устройстве.\n• Перед съёмкой закрой лишние личные данные (например, номер карты).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Европейская экономическая зона, Швейцария и Великобритания: по условиям Google отправленные фото и данные не используются для улучшения его продуктов.\n• Другие страны: при бесплатной квоте Google может использовать фото и данные для улучшения своих продуктов и моделей ИИ, и их могут читать люди.\n• Лимиты и возможные расходы зависят от твоего аккаунта Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Принять и продолжить';

  @override
  String get aiRemoveKeyAction => 'Удалить ключ API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Ключ API $provider сохранён';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Ключ API $provider удалён';
  }

  @override
  String get receiptScanButton => 'Сканировать чек';

  @override
  String get receiptScanButtonSub =>
      'Прочитает сумму, дату и магазин с камеры или из галереи';

  @override
  String get receiptScanAnalyzing => 'Анализирую чек...';

  @override
  String get receiptScanAnalyzingSub =>
      'Если выйдешь из приложения, мы пришлём уведомление';

  @override
  String get receiptScanConfirmHint =>
      'Данные с чека прочитаны: проверь поля и нажми «Сохранить».';

  @override
  String get receiptScanMissingAmountHint =>
      'Не удалось точно прочитать сумму: введи её вручную или сделай более чёткое фото.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider отклонил ключ API. Проверь его: Настройки → Дополнительно.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Лимит запросов $provider исчерпан. Попробуй позже.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider не отвечает: проверь соединение и попробуй ещё раз чуть позже.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Не удалось прочитать чек. Попробуй более чёткое фото.';

  @override
  String get receiptScanNotifTitle => 'Чек отсканирован';

  @override
  String get receiptScanNotifReadyFallback =>
      'Открой приложение, чтобы подтвердить';

  @override
  String get receiptScanNotifError =>
      'Не удалось прочитать чек. Открой приложение и попробуй снова.';

  @override
  String get settingsOcrRowTitle => 'OCR на устройстве';

  @override
  String get settingsOcrRowSubAndroid =>
      'Телефон сам читает чек. Это бесплатно, и фото остаётся здесь.';

  @override
  String get settingsOcrRowSubIos =>
      'Телефон сам читает чек. Это бесплатно, и фото остаётся здесь.';

  @override
  String get settingsOcrEnhanceTitle => 'Улучшить читаемость изображения';

  @override
  String get settingsOcrEnhanceSub =>
      'Выравнивает и осветляет фото, чтобы его было легче прочитать';

  @override
  String get settingsReceiptEngineTitle => 'Способ по умолчанию';

  @override
  String get receiptScanButtonSubOcr =>
      'Сделай фото: телефон впишет сумму, дату и магазин';

  @override
  String get receiptScanAnalyzingOcr => 'Читаю чек через OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Читает сам телефон: фото остаётся здесь';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Читаемый текст не найден. Попробуй чёткое фото при хорошем свете.';

  @override
  String get settingsSectionCalendar => 'Календарь';

  @override
  String get settingsCalendarSyncRow => 'Календари устройства';

  @override
  String get settingsCalendarSyncRowSub =>
      'Здесь видны и события из Google, iCloud и Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Скоро';

  @override
  String get settingsCalendarSyncSubtitle =>
      'В приложении видны события, которые уже есть в телефоне. Созданные здесь появятся и в твоём календаре.';

  @override
  String get calendarSyncNativeExplain =>
      'Разрешение нужно дать один раз: заново входить в аккаунты не придётся, и всё работает без интернета.';

  @override
  String get calendarSyncGrantButton => 'Подключить календари';

  @override
  String get calendarSyncConnectedToast => 'Календари устройства подключены';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Синхронизировано событий: $count';
  }

  @override
  String get calendarSyncToggleTitle => 'Синхронизировать календари';

  @override
  String get calendarSyncToggleSub =>
      'Показывает события устройства в Календаре и на Главной';

  @override
  String get calendarSyncVisibleHeading => 'ВИДИМЫЕ КАЛЕНДАРИ';

  @override
  String get calendarSyncRefreshAction => 'Обновить';

  @override
  String get calendarSyncNoCalendarsFound =>
      'На устройстве нет календарей. Сначала добавь аккаунт Google, iCloud или Outlook в настройках системы.';

  @override
  String get calendarSyncDefaultWriteHeading => 'СОХРАНЯТЬ НОВЫЕ СОБЫТИЯ В';

  @override
  String get settingsNotificationsRow => 'Уведомления';

  @override
  String get settingsNotificationsOn => 'Включено';

  @override
  String get settingsNotificationsOff => 'Выключено';

  @override
  String get notificationsEyebrow => 'Уведомления';

  @override
  String get notificationsTitle => 'Следи за своим циклом';

  @override
  String get notificationsSubtitle =>
      'Напоминание в день зарплаты и когда чек готов. И ничего больше.';

  @override
  String get notificationsBenefitPayday =>
      'Напоминание в день зарплаты, когда начинается новый цикл';

  @override
  String get notificationsAllowButton => 'Включить уведомления';

  @override
  String get notificationsDisableButton => 'Выключить уведомления';

  @override
  String get notificationsActiveBadge => 'Уведомления включены';

  @override
  String get notificationsLaterButton => 'Не сейчас';

  @override
  String get notificationsDontAskAgainButton => 'Больше не спрашивать';

  @override
  String get permissionDisableInApp => 'Отключить разрешение';

  @override
  String get permissionOpenSystemSettings => 'Открыть настройки устройства';

  @override
  String get settingsUpdatesSection => 'Обновления';

  @override
  String get settingsUpdatesRow => 'Обновления приложения';

  @override
  String get settingsUpdatesRowSub => 'Проверка новых версий для Android';

  @override
  String get settingsUpdatesChannel => 'Стабильный канал';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Доступна новая версия: v$version (сборка $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Сейчас не удаётся проверить обновления';

  @override
  String get wizardStepPasscodeTitle => 'Защити кодом';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Задай код из 4 или 6 цифр сейчас или пропусти и настрой позже в разделе «Безопасность».';

  @override
  String get wizardStepAiTitle => 'Сканируй чеки';

  @override
  String get wizardStepAiSubtitle =>
      'Сфотографируй чек, и расход заполнится сам.';

  @override
  String get wizardAiSlide1Title => 'Одно фото — и записано';

  @override
  String get wizardAiSlide1Body =>
      'Сфотографируй чек или выбери фото из галереи: сумма, дата, время и магазин заполнятся сами.';

  @override
  String get wizardAiSlide2Title =>
      'Нужно точнее? Используй искусственный интеллект';

  @override
  String get wizardAiSlide2Body =>
      'Сервис вроде Gemini, Claude или ChatGPT может прочитать чек вместо телефона. Нужен ключ API: личный код, который ты создаёшь на их сайте и вставляешь сюда.';

  @override
  String get wizardAiSlide3Title => 'Полный контроль и быстрое подтверждение';

  @override
  String get wizardAiSlide3Body =>
      'Перед сохранением ты всегда проверяешь данные. Сменить или отключить сервис можно в любой момент: Настройки → Дополнительно.';

  @override
  String get wizardReceiptsEyebrow => 'ЧЕКИ';

  @override
  String get wizardOcrSlideTitle => 'Всё на телефоне, без ключей';

  @override
  String get wizardOcrSlideBody =>
      'Телефон распознаёт текст на чеке и находит сумму, дату и магазин. Фото никому не отправляется.';

  @override
  String get ocrIntroTitle => 'Как работает OCR';

  @override
  String get ocrIntroBody =>
      'OCR — это оптическое распознавание символов: телефон превращает текст с фото в слова и числа, понятные приложению.';

  @override
  String get ocrIntroStep1 =>
      'Ты фотографируешь чек или выбираешь фото из галереи.';

  @override
  String get ocrIntroStep2 =>
      'Телефон читает текст, а приложение ищет сумму, дату и магазин.';

  @override
  String get ocrIntroStep3 => 'Ты проверяешь данные и сохраняешь расход.';

  @override
  String get ocrIntroNote =>
      'Это бесплатно, и фото читается на телефоне. На выцветших или мятых чеках возможны ошибки: там ИИ обычно точнее.';

  @override
  String get ocrIntroActivate => 'Включить OCR';

  @override
  String get ocrIntroEnabled => 'OCR включён';

  @override
  String get ocrIntroDeactivate => 'Выключить OCR';

  @override
  String get wizardProvidersActive => 'Включённые способы';

  @override
  String get wizardOcrRowSub => 'Читает сам телефон, бесплатно';

  @override
  String get securityNotifDetailsRow => 'Показывать содержимое уведомлений';

  @override
  String get securityNotifDetailsSub =>
      'Если выключено, сумма и магазин не видны в уведомлениях';

  @override
  String get securitySectionTitle => 'Безопасность';

  @override
  String get securityPasscodeRow => 'Блокировка кодом';

  @override
  String get securityPasscodeActive => 'Код включён';

  @override
  String get securityPasscodeNotSet => 'Код не задан';

  @override
  String get securitySetPasscode => 'Задать код';

  @override
  String get securityChangePasscode => 'Сменить код';

  @override
  String get securityRemovePasscode => 'Удалить код';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Придумай код из $digits цифр';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits цифр';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Введи текущий код';

  @override
  String get securityVerifyToRemoveTitle => 'Введи код, чтобы удалить его';

  @override
  String get securityTimeoutRow => 'Запрашивать код';

  @override
  String get securityTimeoutImmediate => 'Сразу';

  @override
  String get securityTimeout1Min => 'Через 1 минуту';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Через $minutes мин';
  }

  @override
  String get securityConfirmPinTitle => 'Подтверди код';

  @override
  String get securityEnterPinTitle => 'Введи код';

  @override
  String get securityPinWrong => 'Неверный код, попробуй ещё раз';

  @override
  String get securityPinMismatch => 'Коды не совпадают';

  @override
  String get securityPasscodeSavedToast => 'Код сохранён';

  @override
  String get securityPasscodeRemovedToast => 'Код удалён';

  @override
  String get securityBiometricLabel => 'Вход по биометрии';

  @override
  String get securityFingerprintLabel => 'Отпечаток пальца';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Сначала добавь отпечаток или лицо в настройках устройства';

  @override
  String get securityBiometricSub =>
      'Быстрая разблокировка лицом или отпечатком';

  @override
  String get securityBiometricReason =>
      'Подтверди личность, чтобы открыть Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Встряхнуть, чтобы скрыть суммы';

  @override
  String get securityShakeToHideSub =>
      'Кто-то смотрит? Встряхни телефон, и суммы исчезнут. Встряхни ещё раз, чтобы их увидеть.';

  @override
  String get securityHideAmountsRow => 'Скрыть суммы';

  @override
  String get securityHideAmountsSub => 'Вместо цифр видны точки';

  @override
  String get exportRowTitle => 'Экспорт данных';

  @override
  String get exportRowSub => 'Сохрани копию операций, чтобы открыть её в Excel';

  @override
  String get importRowTitle => 'Импорт данных';

  @override
  String get importRowSub =>
      'Перенеси операции из другого приложения, банка или Excel';

  @override
  String get exportSheetTitle => 'Экспорт операций';

  @override
  String get exportFormatLabel => 'Формат файла';

  @override
  String get exportPeriodLabel => 'Период';

  @override
  String get exportRange30 => 'Последние 30 дней';

  @override
  String get exportRange60 => 'Последние 60 дней';

  @override
  String get exportRange365 => 'Последние 365 дней';

  @override
  String get exportRangeAll => 'Всё время';

  @override
  String get exportRangeCustom => 'Свой период';

  @override
  String get exportDateFrom => 'С';

  @override
  String get exportDateTo => 'По';

  @override
  String exportCountPreview(int count) {
    return 'Выбрано операций для экспорта: $count';
  }

  @override
  String get exportActionButton => 'Экспортировать файл';

  @override
  String get exportNoTransactions => 'За выбранный период операций нет.';

  @override
  String exportSuccessMessage(int count) {
    return 'Экспортировано операций: $count';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Импортировано операций: $count';
  }

  @override
  String get avatarPickerTitle => 'Фото профиля';

  @override
  String get avatarChangePhoto => 'Сменить фото профиля';

  @override
  String get avatarChooseGallery => 'Галерея';

  @override
  String get avatarTakePhoto => 'Сделать фото';

  @override
  String get avatarCameraErrorToast =>
      'Не удаётся открыть камеру на этом устройстве';

  @override
  String get debugLogsTitle => 'Системные журналы';

  @override
  String get debugLogsSub => 'Просмотр и экспорт локальных журналов';

  @override
  String get debugLogsExportAction => 'Экспорт';

  @override
  String get debugLogsClearAction => 'Очистить журналы';

  @override
  String get debugLogsExportedToast => 'Файл журнала экспортирован';

  @override
  String get debugLogsClearedToast => 'Журналы очищены';

  @override
  String get debugLogsEmpty => 'Нет записей для выбранного фильтра';

  @override
  String get debugDistributionTitle => 'Канал Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Имитирует отдельный APK или версию из Google Play';

  @override
  String get debugPlayIntro => 'Показать стартовую анимацию';

  @override
  String get debugPlayIntroSub =>
      'Повторяет анимацию первого запуска, не трогая данные';

  @override
  String get debugTestUpdatePrompt => 'Проверить окно обновления';

  @override
  String get debugTestUpdatePromptSub =>
      'Предпросмотр окна для текущей платформы и канала';

  @override
  String get updatePromptTitle => 'Доступно обновление';

  @override
  String get updatePromptIosBody =>
      'Вышла новая версия Diamond-Aevum. Обнови приложение, чтобы получить новые функции и улучшения.';

  @override
  String get updatePromptPlayStoreBody =>
      'Новая версия Diamond-Aevum доступна в Google Play. Обнови приложение в магазине.';

  @override
  String get updatePromptStandaloneBody =>
      'Доступна новая версия. Её можно скачать и установить прямо в приложении.';

  @override
  String get updateStandaloneDownloadAction => 'Скачать и обновить';

  @override
  String get updateInstallNowAction => 'Установить обновление';

  @override
  String get updateStandaloneReadyBody => 'APK скачан: можно устанавливать.';

  @override
  String get updateChangelogTitle => 'Что нового';

  @override
  String get updateDownloadFailed => 'Не удалось скачать. Попробуй позже.';

  @override
  String get updateInstallPermissionToast =>
      'Разреши установку из этого источника и снова нажми «Установить».';

  @override
  String get permissionCameraGrantedToast => 'Доступ к камере включён';

  @override
  String get permissionCameraDeniedToast => 'Доступ к камере запрещён';

  @override
  String get permissionGalleryGrantedToast => 'Доступ к фото включён';

  @override
  String get permissionGalleryDeniedToast => 'Доступ к фото запрещён';

  @override
  String get avatarResetDefault => 'По умолчанию';

  @override
  String get avatarTabMesh => 'Градиенты';

  @override
  String get avatarTabPalettes => 'Цветовые палитры';

  @override
  String get avatarCropSquareTitle => 'Квадратная обрезка 1:1';

  @override
  String get avatarCropSquareHint =>
      'Масштабируй или двигай фото внутри квадрата: в профиле оно будет круглым.';

  @override
  String get settingsThemesLightGroup => 'Светлые темы';

  @override
  String get settingsThemesDarkGroup => 'Тёмные темы';

  @override
  String get settingsThemesShowMore => 'Показать ещё';

  @override
  String get settingsThemesShowLess => 'Показать меньше';

  @override
  String get themeClassicWhite => 'Классическая белая';

  @override
  String get themeClassicDark => 'Классическая тёмная';

  @override
  String get themeLightPorcelain => 'Фарфор';

  @override
  String get themeLightGlacier => 'Ледник';

  @override
  String get themeLightCashmere => 'Кашемир';

  @override
  String get themeLightRoseQuartz => 'Розовый кварц';

  @override
  String get themeLightBotanical => 'Ботаника';

  @override
  String get themeLightBordeaux => 'Слоновая кость и рубин';

  @override
  String get themeLightPeachAqua => 'Персик и шалфей';

  @override
  String get themeLightSkyCream => 'Кремовое небо';

  @override
  String get themeDarkObsidian => 'Янтарный сланец';

  @override
  String get themeDarkNightfall => 'Полночь';

  @override
  String get themeDarkPinewood => 'Сосновый лес';

  @override
  String get themeDarkVelvetPlum => 'Ночной рубин';

  @override
  String get themeDarkTwilight => 'Лаванда';

  @override
  String get themeDarkMochaGold => 'Шампань';

  @override
  String get themeDarkCobalt => 'Кобальт';

  @override
  String get themeDarkEmerald => 'Изумруд';

  @override
  String get settingsUpdatesAutoCheck => 'Автоматическая проверка';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'При запуске приложение скажет, есть ли новая версия';

  @override
  String get settingsUpdatesCheckNow => 'Проверить обновления';

  @override
  String get settingsUpdatesUpToDate => 'У тебя последняя версия Diamond-Aevum';

  @override
  String get catIncSalary => 'Зарплата';

  @override
  String get catIncGifts => 'Подарки';

  @override
  String get catIncOtherIncome => 'Другие доходы';

  @override
  String get catIncLoan => 'Заём';

  @override
  String get catIncParentalLeave => 'Отпуск по уходу за ребёнком';

  @override
  String get catIncInsurance => 'Страховая выплата';

  @override
  String get catIncRefunds => 'Возвраты';

  @override
  String get catIncSales => 'Продажи';

  @override
  String get catIncInvestments => 'Инвестиции';

  @override
  String get catIncBonus => 'Премия';

  @override
  String get catIncRent => 'Доход от аренды';

  @override
  String get catIncOther => 'Другое';

  @override
  String get catExpGroceries => 'Продукты';

  @override
  String get catExpHome => 'Дом';

  @override
  String get catExpLeisure => 'Досуг';

  @override
  String get catExpHealth => 'Здоровье';

  @override
  String get catExpShopping => 'Покупки';

  @override
  String get catExpTransport => 'Транспорт';

  @override
  String get catExpStudy => 'Учёба';

  @override
  String get catExpGifts => 'Подарки';

  @override
  String get catExpBeauty => 'Красота';

  @override
  String get catExpWork => 'Работа';

  @override
  String get catExpOther => 'Другое';

  @override
  String get catExpFuel => 'Топливо';

  @override
  String get settingsSectionPrivacy => 'Конфиденциальность';

  @override
  String get settingsSectionFeedback => 'Отзывы';

  @override
  String get privacyRowTitle => 'Политика конфиденциальности';

  @override
  String get privacyRowSub =>
      'Какие данные использует приложение и куда они идут';

  @override
  String get legalNotesRowTitle => 'Правовая информация';

  @override
  String get legalNotesRowSub =>
      'Деньги, чеки и товарные знаки: что нужно знать';

  @override
  String get legalUpdated => 'Последнее обновление: 1 января 2027 г.';

  @override
  String get legalStorageTitle => 'Твои данные остаются на устройстве';

  @override
  String get legalStorageBody =>
      'Профиль, операции, бюджеты, категории, события и настройки хранятся только на этом устройстве. У разработчика нет серверов, которые их получают, он их не видит и не собирает. Код доступа (в виде хеша) и твои ключи API лежат в защищённом хранилище системы.';

  @override
  String get legalNetworkTitle => 'Когда приложение выходит в интернет';

  @override
  String get legalNetworkBody =>
      '• Обновления: приложение читает файл версии с GitHub и, если ты захочешь, скачивает оттуда обновление. GitHub получает технические данные, например твой IP-адрес.\n• Сканирование через Gemini, Claude или ChatGPT, только если ты его включишь: фото чека отправляется в Google, Anthropic или OpenAI с твоим ключом API.\n• Локальная модель, только если ты её включишь: фото отправляется на указанный тобой адрес.\n• OCR на устройствах Android: фото и текст обрабатываются на телефоне, но компонент Google ML Kit отправляет в Google технические данные об использовании и производительности. На iPhone распознавание выполняет Apple Vision на устройстве.\n• Активные пользователи, только если ты согласишься: раз в день приложение сообщает сайту разработчика, что его открыли, а в первый раз — что это новая установка. Оно не отправляет ни идентификаторов, ни твоих данных: сайт хранит только общее число открытий за каждый день. Как при любом соединении, Cloudflare, где размещён сайт, получает IP-адрес; разработчик его не сохраняет.\n• Отзывы, только когда ты нажимаешь «Отправить»: тот же сайт получает сообщение, email, если ты его укажешь, язык, версию приложения и систему.';

  @override
  String get legalPermissionsTitle => 'Разрешения';

  @override
  String get legalPermissionsBody =>
      'Камера, фото, календарь, уведомления и биометрия необязательны и нужны только для своих функций. Приложение никогда не получает данные отпечатка или лица. Отозвать разрешения можно в любой момент в настройках системы.';

  @override
  String get legalRightsTitle => 'Ты управляешь своими данными';

  @override
  String get legalRightsBody =>
      'Данные можно изменить в приложении, экспортировать операции в CSV или Excel и удалить всё: Настройки → Опасная зона → Удалить все данные. Для данных, которые обрабатывают Google, Anthropic, OpenAI или GitHub, действуют их собственные правила.';

  @override
  String get legalFinanceTitle => 'Не финансовая консультация';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum — инструмент для личных записей. Он не даёт финансовых, налоговых, бухгалтерских или инвестиционных советов, не подключается к банковским счетам и не переводит деньги.';

  @override
  String get legalReceiptsTitle => 'Чеки и автоматическое чтение';

  @override
  String get legalReceiptsBody =>
      'Значения, прочитанные ИИ или OCR, могут быть неверными: всегда проверяй их перед сохранением. Скан не заменяет оригинал: храни его, если он нужен для гарантии, вычетов или налогов.';

  @override
  String get legalTrademarksTitle => 'Товарные знаки';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple и другие названия и логотипы принадлежат их владельцам. Diamond-Aevum — независимый проект, не связанный с ними и не одобренный ими.';

  @override
  String get legalContactTitle => 'Контакты';

  @override
  String get legalContactBody =>
      'С вопросами пиши через «Отправить отзыв»: Настройки → Отзывы. Сообщение придёт разработчику лично. Можно также создать обращение на GitHub, но там оно публично: не указывай личные данные.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Открыть проект на GitHub';

  @override
  String get licensesRowTitle => 'Лицензии открытого ПО';

  @override
  String get licensesRowSub => 'Шрифт Inter, Flutter и библиотеки';

  @override
  String get settingsSectionDanger => 'Опасная зона';

  @override
  String get eraseRowTitle => 'Удалить все данные';

  @override
  String get eraseRowSub => 'Стереть всё и начать заново';

  @override
  String get eraseConfirmTitle => 'Удалить все данные?';

  @override
  String get eraseConfirmBody =>
      'Профиль, операции, бюджеты, категории, события приложения, фото, код, ключи API, настройки и журналы будут удалены с этого устройства.\n\nЭкспортированные файлы и события в календарях телефона останутся. Если нужна копия, сначала экспортируй данные.';

  @override
  String get eraseVerifyTitle => 'Введи код, чтобы удалить данные';

  @override
  String get eraseFinalTitle => 'Это действие необратимо';

  @override
  String get eraseFinalBody =>
      'Восстановить данные будет невозможно. Удалить их навсегда?';

  @override
  String get eraseFinalAction => 'Удалить всё';

  @override
  String get currencyCommonHeading => 'САМЫЕ ЧАСТЫЕ';

  @override
  String get currencyAllHeading => 'ВСЕ ВАЛЮТЫ';

  @override
  String get currencySearchHint => 'Поиск валюты или страны';

  @override
  String get currencySearchEmpty => 'Валюта не найдена.';

  @override
  String get currencyNoConversionNote =>
      'Уже сохранённые суммы не пересчитываются.';

  @override
  String get calendarTypeEvent => 'Событие';

  @override
  String get calendarTypeChecklist => 'Список';

  @override
  String get calendarTypeEventSub =>
      'Сохраняется в календаре телефона, с напоминанием.';

  @override
  String get calendarTypeChecklistSub =>
      'Остаётся только в этом приложении, пункты можно отмечать. Не присылает напоминаний.';

  @override
  String get calendarReminderRow => 'Напоминание';

  @override
  String get calendarReminderNone => 'Нет';

  @override
  String get calendarReminderAtTime => 'В момент события';

  @override
  String calendarReminderMinutesBefore(int count) {
    return 'За $count мин';
  }

  @override
  String get calendarReminderHourBefore => 'За 1 час';

  @override
  String get calendarReminderDayBefore => 'За 1 день';

  @override
  String get calendarReminderDayBeforeAt9 => 'Накануне в 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Сохранено в календаре $name';
  }

  @override
  String get calendarErrorPermission =>
      'Чтобы сохранить событие на телефоне, нужен доступ к календарю. Разреши его или выбери «Список».';

  @override
  String get calendarErrorSave =>
      'Календарь телефона не принял изменение. Попробуй ещё раз или измени событие в приложении календаря.';

  @override
  String get betaDialogTitle => 'Бета-версия';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum ещё в разработке: что-то может меняться или работать не идеально. На всякий случай время от времени экспортируй данные в Настройках.';

  @override
  String get aiKeyCheckingTitle => 'Проверяю ключ…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Отправляю в $provider маленький тестовый запрос.';
  }

  @override
  String get aiKeyWorkingTitle => 'Ключ работает';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider ответил. Теперь можно сканировать чеки.';
  }

  @override
  String get aiKeyQuotaTitle => 'Ключ верный, лимит исчерпан';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company узнаёт ключ, но доступные запросы пока закончились. Ключ сохранён: попробуй позже.';
  }

  @override
  String get aiKeyRejectedTitle => 'Ключ не работает';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company отклонил его, поэтому он не сохранён. Проверь, что ключ скопирован полностью.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Не удалось проверить ключ';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider не ответил. Проверь соединение и попробуй ещё раз.';
  }

  @override
  String get aiKeyFixAction => 'Исправить ключ';

  @override
  String get aiKeyRetryAction => 'Попробовать снова';

  @override
  String get aiKeySaveAnywayAction => 'Сохранить без проверки';

  @override
  String get checklistNewTitle => 'Новый список';

  @override
  String get checklistEditTitle => 'Изменить список';

  @override
  String get checklistTitleHint => 'Напр. покупки, счета к оплате...';

  @override
  String get checklistItemsLabel => 'Пункты';

  @override
  String checklistItemHint(int number) {
    return 'Пункт $number';
  }

  @override
  String get checklistAddItem => 'Добавить пункт';

  @override
  String get paydayReminderRow => 'Напоминание о зарплате';

  @override
  String get paydayReminderRowSub => 'Около 9:00 в день зарплаты';

  @override
  String get paydayReminderTitle => 'Сегодня день зарплаты';

  @override
  String get paydayReminderBody =>
      'Начинается новый период. Когда она придёт, запиши доход.';

  @override
  String get notificationsBenefitReceipt => 'Уведомление, когда чек прочитан';

  @override
  String get paydaySnoozeAction => 'Напомнить вечером';

  @override
  String get paydaySnoozedLabel => 'Напомню сегодня вечером, около 20:00.';

  @override
  String get paydayCardAdd => 'Записать доход';

  @override
  String get paydayEveningTitle => 'Зарплата пришла?';

  @override
  String get paydayEveningBody => 'Если пришла, запиши доход.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Когда ты сканируешь чек, фото уходит с телефона и отправляется напрямую по HTTPS в API Anthropic с твоим личным ключом API.\n• Приложение не использует промежуточные серверы: извлечённые данные и ключ хранятся только на твоём устройстве.\n• Перед съёмкой закрой лишние личные данные (например, номер карты).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Как $company использует фото';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• По коммерческим условиям Anthropic данные, отправленные через API, не используются для обучения моделей без твоего согласия.\n• Обычно Anthropic хранит их 30 дней, а дольше — только в особых случаях, например по закону или при злоупотреблениях.\n• Сервис платный: расходы списываются с твоего аккаунта Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Когда ты сканируешь чек, фото уходит с телефона и отправляется напрямую по HTTPS в API OpenAI с твоим личным ключом API.\n• Приложение не использует промежуточные серверы: извлечённые данные и ключ хранятся только на твоём устройстве.\n• Перед съёмкой закрой лишние личные данные (например, номер карты).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• По коммерческим условиям OpenAI данные, отправленные через API, не используются для обучения моделей без твоего согласия.\n• Обычно OpenAI хранит их 30 дней, а дольше — только в особых случаях, например по закону или при злоупотреблениях.\n• Сервис платный: расходы списываются с твоего аккаунта OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Прочитать условия $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Мне есть 18 лет, я принимаю условия $company и понимаю, что фото чеков отправляются с моего устройства в $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Включить $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Ключ верный, нет средств';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company узнаёт ключ, но на аккаунте нет средств. Ключ сохранён: пополни счёт, чтобы сканировать.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'На аккаунте $company закончились средства. Пополни его или выбери другой способ.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Модель больше не доступна на сервере или не читает изображения. Проверь её: Настройки → Дополнительно.';

  @override
  String get localModelName => 'Локальная модель';

  @override
  String get localModelShort => 'Локально';

  @override
  String get localModelRowSub => 'Для опытных: ИИ на твоём компьютере';

  @override
  String get localModelIntro =>
      'Используй модель, которая работает на твоём компьютере, сервере или телефоне. Фото уходит только на указанный здесь адрес.';

  @override
  String get localModelHelp =>
      'Работает с Ollama, LM Studio, llama.cpp и другими программами, совместимыми с API OpenAI. Модель должна уметь читать изображения. Телефон и компьютер должны быть в одной сети, а программа — принимать подключения из сети (в Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Адрес сервера';

  @override
  String get localModelKeyLabel => 'Ключ API (необязательно)';

  @override
  String get localModelModelLabel => 'Модель';

  @override
  String get localModelModelHint => 'Название модели';

  @override
  String get localModelFindAction => 'Найти модели';

  @override
  String get localModelNoneFound =>
      'Сервер отвечает, но моделей на нём нет. Скачай модель или впиши название.';

  @override
  String get localModelAddressInvalid =>
      'Неверный адрес. Пример: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Вне домашней сети нужен адрес https, иначе фото передавались бы без защиты.';

  @override
  String get localModelCheckingTitle => 'Проверяю модель…';

  @override
  String get localModelCheckingBody =>
      'Первый запуск может занять несколько минут.';

  @override
  String get localModelWorkingTitle => 'Модель работает';

  @override
  String get localModelFailedTitle => 'Модель отвечает неправильно';

  @override
  String get localModelUnreachableTitle => 'Сервер недоступен';

  @override
  String get localModelUnreachableBody =>
      'Проверь, что программа запущена, адрес верный, а телефон в той же сети.';

  @override
  String get localModelKeyRejected => 'Сервер отклонил ключ API.';

  @override
  String get localModelMissing =>
      'Сервер не знает эту модель. Проверь название или адрес.';

  @override
  String get localModelNoVision =>
      'Эта модель не читает изображения. Выбери ту, которая умеет.';

  @override
  String get localModelIncompatible => 'Приложение не понимает ответ сервера.';

  @override
  String get localModelFixAction => 'Изменить данные';

  @override
  String get localModelRemoveAction => 'Удалить модель';

  @override
  String get localModelSavedToast => 'Локальная модель сохранена';

  @override
  String get localModelRemovedToast => 'Локальная модель удалена';

  @override
  String get importTitle => 'Импорт операций';

  @override
  String get importReading => 'Читаю файл…';

  @override
  String get importSaving => 'Сохраняю операции…';

  @override
  String importFoundTitle(int count) {
    return 'Операций для импорта: $count';
  }

  @override
  String get importNothingTitle => 'Ничего нового для импорта';

  @override
  String importPeriod(String start, String end) {
    return 'С $start по $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Доходы ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Расходы ($count)';
  }

  @override
  String get importSkippedTitle => 'Пропущенные строки';

  @override
  String get importSkippedDuplicates => 'Уже есть в приложении';

  @override
  String get importSkippedTransfers => 'Переводы между своими счетами';

  @override
  String get importSkippedUnfinished =>
      'В ожидании, отменённые или отклонённые';

  @override
  String get importSkippedUnreadable => 'Без верной даты или суммы';

  @override
  String get importForeignTitle => 'Включить суммы в других валютах';

  @override
  String importForeignSub(int count, String currencies) {
    return 'Операций в $currencies: $count. Число останется тем же, без пересчёта.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Создать недостающие категории ($count)';
  }

  @override
  String get importMonthFirst => 'Месяц стоит перед днём';

  @override
  String get importMonthFirstSub =>
      'Даты в файле можно прочитать двумя способами: проверь период выше.';

  @override
  String get importColumnsTitle => 'Столбцы файла';

  @override
  String get importColumnsHint =>
      'Если что-то не так, нажми на строку и выбери нужный столбец.';

  @override
  String get importColumnsNeeded =>
      'Не удалось распознать все столбцы. Укажи хотя бы дату и сумму.';

  @override
  String get importColumnNone => 'Нет';

  @override
  String importColumnNumber(int number) {
    return 'Столбец $number';
  }

  @override
  String get importFieldDate => 'Дата';

  @override
  String get importFieldAmount => 'Сумма';

  @override
  String get importFieldIncome => 'Сумма доходов';

  @override
  String get importFieldExpense => 'Сумма расходов';

  @override
  String get importFieldType => 'Доход или расход';

  @override
  String get importFieldCategory => 'Категория';

  @override
  String get importFieldNote => 'Заметка';

  @override
  String get importFieldCurrency => 'Валюта';

  @override
  String get importAction => 'Импортировать';

  @override
  String get importDoneTitle => 'Импорт завершён';

  @override
  String get importErrorTitle => 'Не удаётся прочитать файл';

  @override
  String get importErrorOldExcel =>
      'Это старый файл Excel (.xls) или он защищён паролем. Открой его в Excel, Google Таблицах или LibreOffice, сохрани как .xlsx или CSV и попробуй снова.';

  @override
  String get importErrorEmpty => 'Файл пустой или больше 20 МБ.';

  @override
  String get importErrorUnreadable =>
      'Это не таблица, которую знает приложение. Нужен файл CSV, Excel (.xlsx) или OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Отправить отзыв';

  @override
  String get feedbackRowSub => 'Сообщи о проблеме или предложи функцию';

  @override
  String get languageSearchHint => 'Поиск языка';

  @override
  String get languageSearchEmpty => 'Язык не найден.';

  @override
  String get amountsHiddenToast => 'Данные скрыты';

  @override
  String get amountsShownToast => 'Данные видны';

  @override
  String get helpRowTitle => 'Как работает приложение';

  @override
  String get helpRowSub => 'Главное простыми словами';

  @override
  String get helpCycleTitle => 'От зарплаты до зарплаты';

  @override
  String get helpCycleBody =>
      'Выбери день, когда приходит зарплата. Если это 27-е, то для приложения месяц идёт с 27-го по 26-е. Большая сумма на вкладке «Главная» — это то, что осталось: доходы минус расходы.';

  @override
  String get helpMoneyTitle => 'Доходы и расходы';

  @override
  String get helpMoneyBody =>
      'На вкладке «Финансы» нажми «Добавить» и впиши, сколько потрачено или получено. На вкладке «График» видно, куда уходят деньги, и можно задать лимит для каждой категории.';

  @override
  String get helpReceiptsTitle => 'Чеки';

  @override
  String get helpReceiptsBody =>
      'Сфотографируй чек, и приложение попробует само вписать сумму, дату и магазин. Оно может ошибиться: всегда проверяй перед сохранением.';

  @override
  String get helpCalendarTitle => 'События и списки';

  @override
  String get helpCalendarBody =>
      'На вкладке «Календарь» видно, сколько потрачено за каждый день. Там же можно записывать события и вести списки с отметками.';

  @override
  String get helpDataTitle => 'Где хранятся данные';

  @override
  String get helpDataBody =>
      'Только на этом телефоне, без аккаунта. Если потерять телефон или удалить приложение, данные тоже пропадут: иногда сохраняй копию через «Экспорт данных».';

  @override
  String get usageRowTitle => 'Подсчёт активных пользователей';

  @override
  String get usageRowSub =>
      'Считает, кто пользуется приложением, без имени и сумм';

  @override
  String get usageStepTitle =>
      'Можно посчитать тебя среди тех, кто пользуется приложением?';

  @override
  String get usageStepSubtitle =>
      'Так мы узнаем только, сколько людей пользуется Diamond-Aevum. Больше ничего.';

  @override
  String get usageSentTitle => 'Что отправляется раз в день';

  @override
  String get usageSentBody =>
      'Только то, что приложение открыли, а в первый раз — что это новая установка.';

  @override
  String get usageNotSentTitle => 'Что не отправляется';

  @override
  String get usageNotSentBody =>
      'Имя, email, суммы, операции, события и то, что ты делаешь в приложении.';

  @override
  String get usageChangeNote =>
      'Передумать можно в любой момент: Настройки → Конфиденциальность.';

  @override
  String get usageAccept => 'Да, посчитайте меня';

  @override
  String get usageDecline => 'Нет, спасибо';

  @override
  String get feedbackIntro => 'Сообщение придёт разработчику лично.';

  @override
  String get feedbackMessageLabel => 'Сообщение';

  @override
  String get feedbackMessageHint => 'Что не работает или чего не хватает?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Только если нужен ответ';

  @override
  String feedbackAttached(String details) {
    return 'Вместе с сообщением отправляются язык, версия приложения и система: $details.';
  }

  @override
  String get feedbackSend => 'Отправить';

  @override
  String get feedbackSentTitle => 'Спасибо!';

  @override
  String get feedbackSentBody => 'Сообщение доставлено.';

  @override
  String get feedbackErrorEmail => 'Проверь email: похоже, в нём ошибка.';

  @override
  String get feedbackErrorTooMany =>
      'Слишком много сообщений за короткое время. Попробуй через несколько минут.';

  @override
  String get feedbackErrorFailed =>
      'Не удалось отправить. Текст остался здесь: проверь соединение и попробуй ещё раз.';

  @override
  String get recurringTitle => 'Регулярные платежи';

  @override
  String get recurringIntro =>
      'Аренда, подписки, счета: запиши их один раз, и в нужный день приложение само добавит их в операции. Деньги никуда не переводятся, просто учёт остаётся точным.';

  @override
  String get recurringNoteHint => 'Напр. Аренда';

  @override
  String get recurringEveryLabel => 'Повторяется';

  @override
  String get repeatWeek => 'Каждую неделю';

  @override
  String get repeatMonth => 'Каждый месяц';

  @override
  String get repeatTwoMonths => 'Каждые 2 месяца';

  @override
  String get repeatThreeMonths => 'Каждые 3 месяца';

  @override
  String get repeatYear => 'Каждый год';

  @override
  String get recurringNextLabel => 'В следующий раз';

  @override
  String get recurringDeleteNote => 'Уже добавленные операции останутся.';

  @override
  String recurringUpcoming(String amount) {
    return 'К оплате до зарплаты: $amount';
  }

  @override
  String get widgetDescription => 'Сколько остаётся до следующей зарплаты';

  @override
  String get widgetStale => 'Открой приложение, чтобы обновить';

  @override
  String get securityWidgetRow => 'Показывать суммы в виджете';

  @override
  String get securityWidgetSub =>
      'Если выключено, виджет показывает точки: его видно и без кода';

  @override
  String get helpRecurringTitle => 'Регулярные платежи';

  @override
  String get helpRecurringBody =>
      'В разделе «Финансы» открой регулярные платежи и запиши то, что платишь всегда одинаково, например аренду. В нужный день приложение добавит это само.';

  @override
  String get helpWidgetTitle => 'Виджет';

  @override
  String get helpWidgetBody =>
      'Удерживай палец на главном экране телефона, выбери «Виджеты» и найди Diamond Aevum: видно, сколько остаётся, не открывая приложение.';

  @override
  String widgetPayday(String days) {
    return '$days до зарплаты';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'К оплате $amount';
  }

  @override
  String get emailRowSub => 'Или напиши на почту';

  @override
  String get emailCopiedToast => 'Адрес почты скопирован';
}
