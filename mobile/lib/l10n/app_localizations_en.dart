// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finance';

  @override
  String get navBudget => 'Chart';

  @override
  String get navHome => 'Home';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navSettings => 'Settings';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonBack => 'Back';

  @override
  String get commonDone => 'Done';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonIncome => 'Income';

  @override
  String get commonExpense => 'Expenses';

  @override
  String get commonIncomeSingle => 'Income';

  @override
  String get commonExpenseSingle => 'Expense';

  @override
  String get commonBalance => 'Balance';

  @override
  String get commonCategory => 'Category';

  @override
  String get commonCategories => 'Categories';

  @override
  String get commonNote => 'Note';

  @override
  String get commonDate => 'Date';

  @override
  String get commonNoData => 'No transactions in this cycle';

  @override
  String get wizardWelcomeTitle => 'Welcome';

  @override
  String get wizardWelcomeSubtitle =>
      'Write down what comes in and what goes out, and see what you have left until the next payday.';

  @override
  String get wizardStart => 'Start setup';

  @override
  String get wizardStepIdentityTitle => 'What\'s your name?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Your first and last name stay stored locally on your device.';

  @override
  String get wizardFirstName => 'First name';

  @override
  String get wizardLastName => 'Last name';

  @override
  String get wizardFirstNameHint => 'e.g. Alex';

  @override
  String get wizardLastNameHint => 'e.g. Rivera';

  @override
  String get wizardStepGenderTitle => 'How do you identify?';

  @override
  String get wizardStepGenderSubtitle =>
      'A quick, optional detail to personalize your profile.';

  @override
  String get wizardStepBirthTitle => 'When is your birthday?';

  @override
  String get wizardStepBirthSubtitle =>
      'Your date of birth stays private and stored locally on this device.';

  @override
  String get wizardStepPaydayTitle => 'When does payday arrive?';

  @override
  String get wizardStepPaydaySubtitle =>
      'The app counts from one payday to the next, not from the 1st to the 31st. So you see what you can really spend.';

  @override
  String get wizardStepAppearanceTitle => 'Choose appearance';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Switch between light, dark, or automatic at any time.';

  @override
  String get wizardGender => 'Gender';

  @override
  String get wizardGenderMale => 'Male';

  @override
  String get wizardGenderFemale => 'Female';

  @override
  String get wizardGenderPreferNot => 'Prefer not to say';

  @override
  String get wizardBirthDate => 'Date of birth';

  @override
  String get wizardBirthDateSelect => 'Select date';

  @override
  String get wizardEmail => 'Email';

  @override
  String get wizardEmailHint => 'name@example.com';

  @override
  String get wizardStepIncomeTitle => 'Income & payday';

  @override
  String get wizardStepIncomeSubtitle =>
      'Choose the day you get paid: the app starts counting each month from there.';

  @override
  String get wizardMainIncomeSource => 'Primary income source';

  @override
  String get wizardEstimatedIncome => 'Estimated monthly income';

  @override
  String wizardPaydayHelper(int day) {
    return 'Your financial cycle starts on day $day of each month.';
  }

  @override
  String get wizardCurrency => 'Currency';

  @override
  String get wizardStepSpendingTitle => 'What do you spend the most on?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Pick your most frequent spending categories — you can edit them anytime.';

  @override
  String get wizardFinish => 'Enter Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Salary';

  @override
  String get incomeSourceFreelance => 'Freelance';

  @override
  String get incomeSourceBusiness => 'Business';

  @override
  String get incomeSourcePension => 'Pension';

  @override
  String get incomeSourceOther => 'Other';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get homeCycleNet => 'Available';

  @override
  String get homeVsLastMonth => 'vs. last month';

  @override
  String get homeNextPaydayLabel => 'Next payday';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddEvent => 'Event';

  @override
  String get homeTodayAgenda => 'Today\'s schedule';

  @override
  String get homeNoEventsToday => 'No events scheduled for today.';

  @override
  String get homeRecentCategories => 'Last categories used';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNoMovements =>
      'Manually add your first income or expense to get started.';

  @override
  String get financeTitle => 'Finance';

  @override
  String get financeViewTitle => 'Finance view';

  @override
  String get financeViewColumns => 'Columns';

  @override
  String get financeViewColumnsSub => 'Income and expenses compared';

  @override
  String get financeViewTrend => 'Trend';

  @override
  String get financeViewTrendSub => 'What you have left, day by day';

  @override
  String get financeViewDays => 'Days';

  @override
  String get financeViewDaysSub => 'The days when you spend the most';

  @override
  String get financeViewCompact => 'Compact';

  @override
  String get financeViewCompactSub => 'No chart, straight to the transactions';

  @override
  String get financeTrendLeft => 'You have left';

  @override
  String get financeTrendToday => 'Today';

  @override
  String get financeDaysTitle => 'Expenses day by day';

  @override
  String get financeDaysLess => 'Less';

  @override
  String get financeDaysMore => 'More spent';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days to the next payday',
      one: '1 day to the next payday',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Payday cycle';

  @override
  String get financeChartTitle => 'Income & expenses by period';

  @override
  String get financeTransactionsTitle => 'Cycle transactions';

  @override
  String get financeAddTransaction => 'New transaction';

  @override
  String get financeEditTransaction => 'Edit transaction';

  @override
  String get financeNoteHint => 'e.g. Groceries, rent, salary...';

  @override
  String get financeAllFilter => 'All';

  @override
  String get budgetTitle => 'Chart';

  @override
  String get budgetTabBoth => 'Both';

  @override
  String get budgetTabExpenses => 'Expenses';

  @override
  String get budgetTabIncome => 'Income';

  @override
  String get budgetDetailExpenses => 'Expense breakdown';

  @override
  String get budgetDetailIncome => 'Income breakdown';

  @override
  String get budgetTotalIncome => 'Total income';

  @override
  String get budgetTotalExpenses => 'Total expenses';

  @override
  String get budgetSavingsRate => 'Savings';

  @override
  String get budgetManageCategories => 'Manage categories';

  @override
  String get budgetAddCategory => 'New category';

  @override
  String get budgetEditCategory => 'Edit category';

  @override
  String get budgetCategoryName => 'Category name';

  @override
  String get budgetCategoryColor => 'Color';

  @override
  String get budgetCategoryIcon => 'Icon';

  @override
  String get budgetNoExpensesCycle => 'No expenses recorded in this cycle.';

  @override
  String get budgetNoIncomeCycle => 'No income recorded in this cycle.';

  @override
  String get budgetPageTitle => 'Budget';

  @override
  String get budgetPeriodCycle => 'Payday cycle';

  @override
  String get budgetPeriodMonth => 'Month';

  @override
  String get budgetOverallTitle => 'Budget overview';

  @override
  String get budgetEmptyHint =>
      'Tap any category below to set the spending limit you want to stay within.';

  @override
  String budgetRemainingLabel(String amount) {
    return '$amount remaining';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Over budget by $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Category limits';

  @override
  String get budgetLimitAmountLabel => 'Spending limit';

  @override
  String get budgetRemoveLimit => 'Remove limit';

  @override
  String get budgetNoLimitSet => 'No limit';

  @override
  String get budgetTapToSetLimit => 'Tap to set a budget';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarViewYear => 'Year';

  @override
  String get calendarAddEvent => 'New event';

  @override
  String get calendarEditEvent => 'Edit event';

  @override
  String get calendarEventTitle => 'Title';

  @override
  String get calendarEventTitleHint => 'e.g. Rent payment, gym...';

  @override
  String get calendarEventTime => 'Time';

  @override
  String get calendarPaydayMarker => 'Payday';

  @override
  String get calendarEventsForDay => 'Events on this day';

  @override
  String get calendarMovementsForDay => 'Transactions on this day';

  @override
  String get calendarNoEventsDay => 'No events on this date.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionProfile => 'Profile';

  @override
  String get settingsSectionFinance => 'Cycle & Finance';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionLanguage => 'Language';

  @override
  String get settingsSectionPermissions => 'Permissions';

  @override
  String get settingsSectionAdvanced => 'Advanced';

  @override
  String get settingsSectionInfo => 'Info';

  @override
  String get settingsCameraRow => 'Camera';

  @override
  String get settingsGalleryRow => 'Gallery';

  @override
  String get settingsAuthorRow => 'Author';

  @override
  String get settingsLicenseRow => 'License';

  @override
  String get settingsSectionDebug => 'Test tools (Debug)';

  @override
  String get settingsEditProfile => 'Edit profile';

  @override
  String get settingsPaydayRow => 'Payday';

  @override
  String get financeChooseCategory => 'Choose a category';

  @override
  String get financeShowMore => 'Show more';

  @override
  String financeSavedInPeriod(String range) {
    return 'Saved in the period $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Day $day of each month';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Estimated monthly income';

  @override
  String get settingsCurrencyRow => 'Currency';

  @override
  String get settingsCategoriesRow => 'Manage categories';

  @override
  String get settingsThemeMode => 'Brightness';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageRow => 'App language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsDebugEnabledToast => 'Debug Mode enabled';

  @override
  String get settingsDebugDisabledToast => 'Debug Mode disabled';

  @override
  String get settingsDebugSeedData => 'Load test data';

  @override
  String get settingsDebugSeedDataSub =>
      'Insert sample income, expenses and events in the active cycle';

  @override
  String get settingsDebugSeedDone =>
      'Sample test data added to the active cycle';

  @override
  String get settingsDebugClearData => 'Clear transactions & calendar';

  @override
  String get settingsDebugClearDataSub =>
      'Remove all stored transactions and events';

  @override
  String get settingsDebugClearDone => 'Transactions and events cleared';

  @override
  String get settingsDebugResetCategories => 'Reset default categories';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Restore the 12 default income and 12 expense categories';

  @override
  String get settingsDebugResetCategoriesDone => 'Default categories restored';

  @override
  String get settingsRestartWizard => 'Replay initial wizard';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigure profile, payday and preferences';

  @override
  String get settingsSectionDataSync => 'Data sync';

  @override
  String get settingsSearchHint => 'Search settings...';

  @override
  String settingsSearchEmpty(String query) {
    return 'No settings found for \"$query\"';
  }

  @override
  String get settingsProServerRow => 'Personal Server & Account';

  @override
  String get settingsProServerRowSub =>
      'Connect your own server for sync and backups';

  @override
  String get settingsProServerSubtitle =>
      'Connect your app account to a personal self-hosted server to sync data and backups across your devices.';

  @override
  String get settingsProServerUrlLabel => 'Server URL';

  @override
  String get settingsProServerTokenLabel => 'Account / Token';

  @override
  String get settingsProAiRow => 'Receipt providers';

  @override
  String get settingsProAiRowSub =>
      'Who reads your receipts: your phone or an AI';

  @override
  String get settingsProAiEyebrow => 'AI RECEIPT SCANNING';

  @override
  String get settingsProAiSheetTitle => 'Receipt providers';

  @override
  String get settingsProAiSubtitle =>
      'Take a photo of the receipt and the app fills in the amount, date and shop. Choose who reads it: you can turn on more than one.';

  @override
  String get settingsProUnavailableNotice =>
      'This PRO feature is not yet active and will arrive in an upcoming update.';

  @override
  String get aiConfigureAction => 'Set up';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Configure $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Edit $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'How to get your $provider API Key';
  }

  @override
  String get aiKeyGuideGemini =>
      'The API key is a personal code: it lets the app use Gemini with your account. Open Google AI Studio, sign in with Google, press \"Create API key\", copy the code and paste it here.';

  @override
  String get aiKeyGuideClaude =>
      'The API key is a personal code: it lets the app use Claude with your account. Open the Claude Console, go to API Keys, create a key and paste it here. It is a paid service: you need credit and each receipt costs something.';

  @override
  String get aiKeyGuideChatGpt =>
      'The API key is a personal code: it lets the app use ChatGPT with your account. Open OpenAI Platform, go to API Keys, create a key and paste it here. It is a paid service: you need credit and each receipt costs something. A ChatGPT subscription does not include the API.';

  @override
  String get aiGeminiConsentTitle => 'Terms & Privacy';

  @override
  String get aiGeminiConsentDataHeading => 'Data leaves your device';

  @override
  String get aiGeminiConsentDataBody =>
      '• When you scan a receipt, the photo leaves your phone and is sent directly over HTTPS to Google Gemini APIs using your personal API key.\n• This app uses no intermediary servers: extracted data and your key remain stored only on your device.\n• Cover any unnecessary sensitive details (such as card numbers) before taking a photo.';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• European Economic Area, Switzerland and United Kingdom: under Google\'s terms, submitted photos and data are not used to improve its products.\n• Other countries: with the free quota, Google may use photos and data to improve its products and AI models, and human reviewers may read them.\n• Limits and any costs depend on your Google account.';

  @override
  String get aiGeminiConsentAcceptButton => 'Accept & continue';

  @override
  String get aiRemoveKeyAction => 'Remove API Key';

  @override
  String aiKeySavedToast(String provider) {
    return '$provider API key saved';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return '$provider API key removed';
  }

  @override
  String get receiptScanButton => 'Scan receipt';

  @override
  String get receiptScanButtonSub =>
      'Extract amount, date & merchant from camera or gallery';

  @override
  String get receiptScanAnalyzing => 'Analyzing receipt...';

  @override
  String get receiptScanAnalyzingSub =>
      'If you leave the app, we\'ll send you a notification';

  @override
  String get receiptScanConfirmHint =>
      'Receipt data extracted: review the fields and tap Save.';

  @override
  String get receiptScanMissingAmountHint =>
      'Total could not be read reliably: enter the amount manually or retake a sharper photo.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider refused the API key. Check it in Settings → Advanced.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return '$provider\'s request limit has been reached. Try again later.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider is not responding: check your connection and try again shortly.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Unable to read the receipt. Try again with a clearer photo.';

  @override
  String get receiptScanNotifTitle => 'Receipt scan completed';

  @override
  String get receiptScanNotifReadyFallback => 'Open the app to confirm';

  @override
  String get receiptScanNotifError =>
      'Could not read receipt. Open the app to retry.';

  @override
  String get settingsOcrRowTitle => 'On-device OCR';

  @override
  String get settingsOcrRowSubAndroid =>
      'Your phone reads the receipt by itself. It is free and the photo stays here.';

  @override
  String get settingsOcrRowSubIos =>
      'Your phone reads the receipt by itself. It is free and the photo stays here.';

  @override
  String get settingsOcrEnhanceTitle => 'Enhance image readability';

  @override
  String get settingsOcrEnhanceSub =>
      'Straightens and brightens the photo, so it is easier to read';

  @override
  String get settingsReceiptEngineTitle => 'Default engine';

  @override
  String get receiptScanButtonSubOcr =>
      'Take a photo: your phone fills in the amount, date and shop';

  @override
  String get receiptScanAnalyzingOcr => 'Reading receipt with OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Your phone does it: the photo stays here';

  @override
  String get receiptScanErrorOcrEmpty =>
      'No readable text found. Try a sharper, well-lit photo.';

  @override
  String get settingsSectionCalendar => 'Calendar';

  @override
  String get settingsCalendarSyncRow => 'Device calendars';

  @override
  String get settingsCalendarSyncRowSub =>
      'See your Google, iCloud and Outlook events here too';

  @override
  String get settingsCalendarSyncBadge => 'Soon';

  @override
  String get settingsCalendarSyncSubtitle =>
      'See in the app the events you already have on your phone. The ones you create here also appear in your calendar.';

  @override
  String get calendarSyncNativeExplain =>
      'Give permission just once: no need to sign in to your accounts again, and it works without Internet too.';

  @override
  String get calendarSyncGrantButton => 'Connect device calendars';

  @override
  String get calendarSyncConnectedToast => 'Device calendars connected';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Synced $count events from device';
  }

  @override
  String get calendarSyncToggleTitle => 'Sync device calendars';

  @override
  String get calendarSyncToggleSub =>
      'Display device events in Calendar and Home';

  @override
  String get calendarSyncVisibleHeading => 'VISIBLE CALENDARS';

  @override
  String get calendarSyncRefreshAction => 'Refresh';

  @override
  String get calendarSyncNoCalendarsFound =>
      'No calendars found on this device. Add a Google, iCloud, or Outlook account in system settings first.';

  @override
  String get calendarSyncDefaultWriteHeading => 'SAVE NEW EVENTS TO';

  @override
  String get settingsNotificationsRow => 'Notifications';

  @override
  String get settingsNotificationsOn => 'Enabled';

  @override
  String get settingsNotificationsOff => 'Off';

  @override
  String get notificationsEyebrow => 'Notifications';

  @override
  String get notificationsTitle => 'Stay on top of your cycle';

  @override
  String get notificationsSubtitle =>
      'An alert on payday and when a receipt is ready. Nothing else.';

  @override
  String get notificationsBenefitPayday =>
      'Alert on payday, when a new cycle begins';

  @override
  String get notificationsAllowButton => 'Enable notifications';

  @override
  String get notificationsDisableButton => 'Disable notifications';

  @override
  String get notificationsActiveBadge => 'Notifications enabled';

  @override
  String get notificationsLaterButton => 'Not now';

  @override
  String get notificationsDontAskAgainButton => 'Don\'t ask again';

  @override
  String get permissionDisableInApp => 'Disable permission';

  @override
  String get permissionOpenSystemSettings => 'Open device settings';

  @override
  String get settingsUpdatesSection => 'Updates';

  @override
  String get settingsUpdatesRow => 'App updates';

  @override
  String get settingsUpdatesRowSub => 'Check for new releases on Android';

  @override
  String get settingsUpdatesChannel => 'Stable channel';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'New version available: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Unable to check for updates right now';

  @override
  String get wizardStepPasscodeTitle => 'Protect with a passcode';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Set a 4 or 6-digit passcode now or skip and configure it later under Security.';

  @override
  String get wizardStepAiTitle => 'Scan your receipts';

  @override
  String get wizardStepAiSubtitle =>
      'Take a photo of the receipt and the expense fills itself in.';

  @override
  String get wizardAiSlide1Title => 'Snap and log in seconds';

  @override
  String get wizardAiSlide1Body =>
      'Take a photo of a receipt or pick one from the gallery: total, date, time and shop fill themselves in.';

  @override
  String get wizardAiSlide2Title =>
      'Want more accuracy? Use artificial intelligence';

  @override
  String get wizardAiSlide2Body =>
      'A service like Gemini, Claude or ChatGPT can read the receipt instead of your phone. You need an API key: a personal code that you create on their website and paste here.';

  @override
  String get wizardAiSlide3Title => 'Full control & quick confirmation';

  @override
  String get wizardAiSlide3Body =>
      'You always check the details before saving. You can change service or turn it off at any time in Settings → Advanced.';

  @override
  String get wizardReceiptsEyebrow => 'RECEIPTS';

  @override
  String get wizardOcrSlideTitle => 'All on your phone, no keys';

  @override
  String get wizardOcrSlideBody =>
      'Your phone recognizes the text printed on the receipt and finds the total, date and shop. The photo isn\'t sent to anyone.';

  @override
  String get ocrIntroTitle => 'How OCR works';

  @override
  String get ocrIntroBody =>
      'OCR stands for optical character recognition: your phone turns the text in a photo into words and numbers the app can use.';

  @override
  String get ocrIntroStep1 =>
      'You take a photo of the receipt or pick one from the gallery.';

  @override
  String get ocrIntroStep2 =>
      'Your phone reads the text and the app looks for the total, date and shop.';

  @override
  String get ocrIntroStep3 => 'You check the details and save the expense.';

  @override
  String get ocrIntroNote =>
      'It\'s free and the photo is read on your phone. It can make mistakes with faded or creased receipts: AI is usually more accurate with those.';

  @override
  String get ocrIntroActivate => 'Turn on OCR';

  @override
  String get ocrIntroEnabled => 'OCR is on';

  @override
  String get ocrIntroDeactivate => 'Turn off OCR';

  @override
  String get wizardProvidersActive => 'Active providers';

  @override
  String get wizardOcrRowSub => 'Your phone does it, for free';

  @override
  String get securityNotifDetailsRow => 'Show notification content';

  @override
  String get securityNotifDetailsSub =>
      'When off, amount and shop are left out of notifications';

  @override
  String get securitySectionTitle => 'Security';

  @override
  String get securityPasscodeRow => 'Passcode lock';

  @override
  String get securityPasscodeActive => 'Passcode enabled';

  @override
  String get securityPasscodeNotSet => 'No passcode set';

  @override
  String get securitySetPasscode => 'Set passcode';

  @override
  String get securityChangePasscode => 'Change passcode';

  @override
  String get securityRemovePasscode => 'Remove passcode';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Create a $digits-digit passcode';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits digits';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Enter current passcode';

  @override
  String get securityVerifyToRemoveTitle => 'Enter passcode to remove it';

  @override
  String get securityTimeoutRow => 'Require passcode';

  @override
  String get securityTimeoutImmediate => 'Immediately';

  @override
  String get securityTimeout1Min => 'After 1 minute';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'After $minutes minutes';
  }

  @override
  String get securityConfirmPinTitle => 'Confirm passcode';

  @override
  String get securityEnterPinTitle => 'Enter passcode';

  @override
  String get securityPinWrong => 'Incorrect passcode, try again';

  @override
  String get securityPinMismatch => 'Passcodes do not match';

  @override
  String get securityPasscodeSavedToast => 'Passcode saved';

  @override
  String get securityPasscodeRemovedToast => 'Passcode removed';

  @override
  String get securityBiometricLabel => 'Biometric unlock';

  @override
  String get securityFingerprintLabel => 'Fingerprint';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Enroll a fingerprint or face in device settings first';

  @override
  String get securityBiometricSub =>
      'Quickly unlock the app using your face or fingerprint';

  @override
  String get securityBiometricReason => 'Authenticate to unlock Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Shake to hide amounts';

  @override
  String get securityShakeToHideSub =>
      'Someone looking? Shake your phone and the amounts disappear. Shake again to see them.';

  @override
  String get securityHideAmountsRow => 'Hide amounts';

  @override
  String get securityHideAmountsSub => 'You see dots instead of the numbers';

  @override
  String get exportRowTitle => 'Export data';

  @override
  String get exportRowSub =>
      'Save a copy of your transactions, to open with Excel';

  @override
  String get importRowTitle => 'Import data';

  @override
  String get importRowSub =>
      'Bring in transactions from another app, your bank or Excel';

  @override
  String get exportSheetTitle => 'Export transactions';

  @override
  String get exportFormatLabel => 'File format';

  @override
  String get exportPeriodLabel => 'Date range';

  @override
  String get exportRange30 => 'Last 30 days';

  @override
  String get exportRange60 => 'Last 60 days';

  @override
  String get exportRange365 => 'Last 365 days';

  @override
  String get exportRangeAll => 'All time';

  @override
  String get exportRangeCustom => 'Custom';

  @override
  String get exportDateFrom => 'From';

  @override
  String get exportDateTo => 'To';

  @override
  String exportCountPreview(int count) {
    return '$count transactions selected for export';
  }

  @override
  String get exportActionButton => 'Export file';

  @override
  String get exportNoTransactions => 'No transactions in the selected period.';

  @override
  String exportSuccessMessage(int count) {
    return 'Exported $count transactions';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Imported $count transactions';
  }

  @override
  String get avatarPickerTitle => 'Profile photo';

  @override
  String get avatarChangePhoto => 'Change profile photo';

  @override
  String get avatarChooseGallery => 'Gallery';

  @override
  String get avatarTakePhoto => 'Take photo';

  @override
  String get avatarCameraErrorToast =>
      'Unable to open the camera on this device';

  @override
  String get debugLogsTitle => 'System logs';

  @override
  String get debugLogsSub => 'View and export locally saved logs';

  @override
  String get debugLogsExportAction => 'Export';

  @override
  String get debugLogsClearAction => 'Clear logs';

  @override
  String get debugLogsExportedToast => 'Log file exported';

  @override
  String get debugLogsClearedToast => 'Logs cleared';

  @override
  String get debugLogsEmpty => 'No logs for the selected filter';

  @override
  String get debugDistributionTitle => 'Android channel (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simulate online standalone APK or Google Play Store build';

  @override
  String get debugPlayIntro => 'Play opening animation';

  @override
  String get debugPlayIntroSub =>
      'Replays the first-launch animation without touching your data';

  @override
  String get debugTestUpdatePrompt => 'Test update prompt';

  @override
  String get debugTestUpdatePromptSub =>
      'Preview the update prompt for the active platform/channel';

  @override
  String get updatePromptTitle => 'Update available';

  @override
  String get updatePromptIosBody =>
      'A new version of Diamond-Aevum is available. Update the app to get the latest features and improvements.';

  @override
  String get updatePromptPlayStoreBody =>
      'A new version of Diamond-Aevum is available on Google Play. Please update the app from the store.';

  @override
  String get updatePromptStandaloneBody =>
      'A new standalone build is available. You can download and update directly inside the app.';

  @override
  String get updateStandaloneDownloadAction => 'Download & update';

  @override
  String get updateInstallNowAction => 'Install update';

  @override
  String get updateStandaloneReadyBody => 'APK downloaded: ready to install.';

  @override
  String get updateChangelogTitle => 'What\'s new';

  @override
  String get updateDownloadFailed => 'Download failed. Please try again later.';

  @override
  String get updateInstallPermissionToast =>
      'Allow installs from this source, then tap Install again.';

  @override
  String get permissionCameraGrantedToast => 'Camera access enabled';

  @override
  String get permissionCameraDeniedToast => 'Camera access denied';

  @override
  String get permissionGalleryGrantedToast => 'Photo library access enabled';

  @override
  String get permissionGalleryDeniedToast => 'Photo library access denied';

  @override
  String get avatarResetDefault => 'Default';

  @override
  String get avatarTabMesh => 'Mesh Styles';

  @override
  String get avatarTabPalettes => 'Color Palettes';

  @override
  String get avatarCropSquareTitle => 'Square crop 1:1';

  @override
  String get avatarCropSquareHint =>
      'Pinch or drag inside the square: it will appear circular on your profile.';

  @override
  String get settingsThemesLightGroup => 'Light themes';

  @override
  String get settingsThemesDarkGroup => 'Dark themes';

  @override
  String get settingsThemesShowMore => 'Show more';

  @override
  String get settingsThemesShowLess => 'Show less';

  @override
  String get themeClassicWhite => 'Classic White';

  @override
  String get themeClassicDark => 'Classic Dark';

  @override
  String get themeLightPorcelain => 'Porcelain';

  @override
  String get themeLightGlacier => 'Glacier';

  @override
  String get themeLightCashmere => 'Cashmere';

  @override
  String get themeLightRoseQuartz => 'Rose Quartz';

  @override
  String get themeLightBotanical => 'Botanical';

  @override
  String get themeLightBordeaux => 'Ivory Ruby';

  @override
  String get themeLightPeachAqua => 'Peach Sage';

  @override
  String get themeLightSkyCream => 'Sky Cream';

  @override
  String get themeDarkObsidian => 'Amber Slate';

  @override
  String get themeDarkNightfall => 'Midnight';

  @override
  String get themeDarkPinewood => 'Pinewood';

  @override
  String get themeDarkVelvetPlum => 'Night Ruby';

  @override
  String get themeDarkTwilight => 'Lavender';

  @override
  String get themeDarkMochaGold => 'Champagne';

  @override
  String get themeDarkCobalt => 'Cobalt';

  @override
  String get themeDarkEmerald => 'Emerald';

  @override
  String get settingsUpdatesAutoCheck => 'Automatic check';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'When you open the app, it tells you if there is a new version';

  @override
  String get settingsUpdatesCheckNow => 'Check for updates';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum is up to date';

  @override
  String get catIncSalary => 'Salary';

  @override
  String get catIncGifts => 'Gifts';

  @override
  String get catIncOtherIncome => 'Other income';

  @override
  String get catIncLoan => 'Loan';

  @override
  String get catIncParentalLeave => 'Parental Leave';

  @override
  String get catIncInsurance => 'Insurance Bonus';

  @override
  String get catIncRefunds => 'Refunds';

  @override
  String get catIncSales => 'Sales';

  @override
  String get catIncInvestments => 'Investments';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Rent';

  @override
  String get catIncOther => 'Other';

  @override
  String get catExpGroceries => 'Groceries';

  @override
  String get catExpHome => 'Home';

  @override
  String get catExpLeisure => 'Leisure';

  @override
  String get catExpHealth => 'Health';

  @override
  String get catExpShopping => 'Shopping';

  @override
  String get catExpTransport => 'Transport';

  @override
  String get catExpStudy => 'Study';

  @override
  String get catExpGifts => 'Gifts';

  @override
  String get catExpBeauty => 'Beauty';

  @override
  String get catExpWork => 'Work';

  @override
  String get catExpOther => 'Other';

  @override
  String get catExpFuel => 'Fuel';

  @override
  String get settingsSectionPrivacy => 'Privacy';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Privacy policy';

  @override
  String get privacyRowSub => 'What data the app uses and where it goes';

  @override
  String get legalNotesRowTitle => 'Legal notes';

  @override
  String get legalNotesRowSub => 'Money, receipts and trademarks: what to know';

  @override
  String get legalUpdated => 'Last updated: January 1, 2027';

  @override
  String get legalStorageTitle => 'Your data stays on your device';

  @override
  String get legalStorageBody =>
      'Your profile, transactions, budgets, categories, events and preferences are stored only on this device. The developer has no servers that receive them, cannot see them and does not collect them. Your passcode (as a hash) and your API keys are kept in the system\'s secure storage.';

  @override
  String get legalNetworkTitle => 'When the app connects to the Internet';

  @override
  String get legalNetworkBody =>
      '• Updates: the app reads a version file from GitHub and, if you choose to, downloads the update from there. GitHub receives technical data such as your IP address.\n• Gemini, Claude or ChatGPT scanning, only if you turn it on: the receipt photo is sent to Google, Anthropic or OpenAI with your API key.\n• Local model, only if you turn it on: the photo is sent to the address you entered.\n• On-device OCR on Android: photo and text are processed on the phone, but Google\'s ML Kit component sends Google technical usage and performance data. On iPhone, recognition uses Apple Vision on the device.\n• Active users, only if you agree: once a day the app tells the developer\'s website that it was opened and, the first time, that it is a new installation. It sends no identifiers and none of your content: the website stores only the total number of openings of each day. As with any connection, Cloudflare, which hosts the website, receives your IP address; the developer does not store it.\n• Feedback, only when you press Send: the same website receives your message, your email if you write it, the language, the app version and the system.';

  @override
  String get legalPermissionsTitle => 'Permissions';

  @override
  String get legalPermissionsBody =>
      'Camera, photos, calendar, notifications and biometrics are optional and used only for the related features. The app never receives your fingerprint or face data. You can revoke permissions at any time in the system settings.';

  @override
  String get legalRightsTitle => 'Your control over data';

  @override
  String get legalRightsBody =>
      'You can edit your data in the app, export your transactions as CSV or Excel, and delete everything from Settings → Danger zone → Delete all data. Data handled by Google, Anthropic, OpenAI or GitHub is covered by their own policies.';

  @override
  String get legalFinanceTitle => 'Not financial advice';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum is a personal record-keeping tool. It does not provide financial, tax, accounting or investment advice, does not connect to bank accounts and does not move money.';

  @override
  String get legalReceiptsTitle => 'Receipts and automatic reading';

  @override
  String get legalReceiptsBody =>
      'Values read by AI or OCR may be wrong: always check them before saving. A scan does not replace the original document: keep it when you need it for warranties, deductions or tax obligations.';

  @override
  String get legalTrademarksTitle => 'Trademarks';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple and the other names and logos belong to their respective owners. Diamond-Aevum is an independent project, not affiliated with or endorsed by them.';

  @override
  String get legalContactTitle => 'Contact';

  @override
  String get legalContactBody =>
      'For questions, use Send feedback in Settings → Feedback: your message goes privately to the developer. You can also open an issue on GitHub, but issues are public: do not include personal data.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Open the project on GitHub';

  @override
  String get licensesRowTitle => 'Open-source licenses';

  @override
  String get licensesRowSub => 'Inter font, Flutter and libraries';

  @override
  String get settingsSectionDanger => 'Danger zone';

  @override
  String get eraseRowTitle => 'Delete all data';

  @override
  String get eraseRowSub => 'Erase everything and start over';

  @override
  String get eraseConfirmTitle => 'Delete all data?';

  @override
  String get eraseConfirmBody =>
      'Profile, transactions, budgets, categories, app events, photo, passcode, API key, preferences and logs will be deleted from this device.\n\nExported files and events in your phone\'s calendars will remain. If you want a copy, export your data first.';

  @override
  String get eraseVerifyTitle => 'Enter passcode to delete data';

  @override
  String get eraseFinalTitle => 'This cannot be undone';

  @override
  String get eraseFinalBody =>
      'Your data cannot be recovered. Do you want to delete it permanently?';

  @override
  String get eraseFinalAction => 'Delete everything';

  @override
  String get currencyCommonHeading => 'MOST COMMON';

  @override
  String get currencyAllHeading => 'ALL CURRENCIES';

  @override
  String get currencySearchHint => 'Search currency or country';

  @override
  String get currencySearchEmpty => 'No currency found.';

  @override
  String get currencyNoConversionNote =>
      'Amounts already saved are not converted.';

  @override
  String get calendarTypeEvent => 'Event';

  @override
  String get calendarTypeChecklist => 'Checklist';

  @override
  String get calendarTypeEventSub =>
      'Saved in your phone\'s calendar, with an alert.';

  @override
  String get calendarTypeChecklistSub =>
      'Stays in this app only and can be ticked off. It sends no alerts.';

  @override
  String get calendarReminderRow => 'Alert';

  @override
  String get calendarReminderNone => 'None';

  @override
  String get calendarReminderAtTime => 'At time of event';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min before';
  }

  @override
  String get calendarReminderHourBefore => '1 hour before';

  @override
  String get calendarReminderDayBefore => '1 day before';

  @override
  String get calendarReminderDayBeforeAt9 => 'Day before, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Saved to the $name calendar';
  }

  @override
  String get calendarErrorPermission =>
      'Saving the event on your phone needs calendar access. Allow it, or choose Checklist.';

  @override
  String get calendarErrorSave =>
      'Your phone\'s calendar did not accept the change. Try again, or make it in the calendar app.';

  @override
  String get betaDialogTitle => 'Beta version';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum is still in development: some things may change or not work perfectly. To be safe, export your data from Settings now and then.';

  @override
  String get aiKeyCheckingTitle => 'Testing your key…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Sending $provider a tiny test request.';
  }

  @override
  String get aiKeyWorkingTitle => 'Your key works';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider replied. You can now scan receipts.';
  }

  @override
  String get aiKeyQuotaTitle => 'Valid key, limit reached';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company recognises the key, but its available requests have run out for now. It has been saved: try again later.';
  }

  @override
  String get aiKeyRejectedTitle => 'This key doesn\'t work';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company refused it, so it was not saved. Check that you copied all of it.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Couldn\'t check the key';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider did not reply. Check your connection and try again.';
  }

  @override
  String get aiKeyFixAction => 'Fix the key';

  @override
  String get aiKeyRetryAction => 'Try again';

  @override
  String get aiKeySaveAnywayAction => 'Save without checking';

  @override
  String get checklistNewTitle => 'New checklist';

  @override
  String get checklistEditTitle => 'Edit checklist';

  @override
  String get checklistTitleHint => 'E.g. Groceries, bills to pay...';

  @override
  String get checklistItemsLabel => 'Items';

  @override
  String checklistItemHint(int number) {
    return 'Item $number';
  }

  @override
  String get checklistAddItem => 'Add item';

  @override
  String get paydayReminderRow => 'Payday alert';

  @override
  String get paydayReminderRowSub => 'Around 9:00 on your payday';

  @override
  String get paydayReminderTitle => 'It\'s payday';

  @override
  String get paydayReminderBody =>
      'A new period begins. When it arrives, add your income.';

  @override
  String get notificationsBenefitReceipt =>
      'Alert when a receipt has been read';

  @override
  String get paydaySnoozeAction => 'Remind me tonight';

  @override
  String get paydaySnoozedLabel => 'I\'ll remind you tonight around 8 PM.';

  @override
  String get paydayCardAdd => 'Record income';

  @override
  String get paydayEveningTitle => 'Has your pay arrived?';

  @override
  String get paydayEveningBody => 'If it has, record the income.';

  @override
  String get aiClaudeConsentDataBody =>
      '• When you scan a receipt, the photo leaves your phone and is sent directly over HTTPS to Anthropic\'s API using your personal API key.\n• This app uses no intermediary servers: extracted data and your key remain stored only on your device.\n• Cover any unnecessary sensitive details (such as card numbers) before taking a photo.';

  @override
  String aiConsentUsageHeading(String company) {
    return 'How $company uses your photos';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Under Anthropic\'s commercial terms, data sent through the API is not used to train its models unless you agree.\n• Anthropic normally keeps it for 30 days, and longer only in special cases such as legal obligations or abuse.\n• The service is paid: costs are charged to your Anthropic account.';

  @override
  String get aiChatGptConsentDataBody =>
      '• When you scan a receipt, the photo leaves your phone and is sent directly over HTTPS to OpenAI\'s API using your personal API key.\n• This app uses no intermediary servers: extracted data and your key remain stored only on your device.\n• Cover any unnecessary sensitive details (such as card numbers) before taking a photo.';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Under OpenAI\'s commercial terms, data sent through the API is not used to train its models unless you agree.\n• OpenAI normally keeps it for 30 days, and longer only in special cases such as legal obligations or abuse.\n• The service is paid: costs are charged to your OpenAI account.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Read $company\'s terms';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'I am at least 18 years old, I accept $company\'s terms and I understand that receipt photos are sent from my device to $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Enable $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Valid key, no credit';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company recognises the key, but your account has no credit. It has been saved: add credit to start scanning.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Your $company account has run out of credit. Add some or choose another provider.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'The model is no longer available on the server or can\'t read images. Check it in Settings → Advanced.';

  @override
  String get localModelName => 'Local model';

  @override
  String get localModelShort => 'Local';

  @override
  String get localModelRowSub =>
      'For experts: an AI installed on your computer';

  @override
  String get localModelIntro =>
      'Use a model running on your own computer, server or phone. The photo goes only to the address you enter here.';

  @override
  String get localModelHelp =>
      'Works with Ollama, LM Studio, llama.cpp and other programs compatible with the OpenAI API. The model must be able to read images. Phone and computer must be on the same network, and the program must accept network connections (in Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Server address';

  @override
  String get localModelKeyLabel => 'API key (optional)';

  @override
  String get localModelModelLabel => 'Model';

  @override
  String get localModelModelHint => 'Model name';

  @override
  String get localModelFindAction => 'Find models';

  @override
  String get localModelNoneFound =>
      'The server replies but has no models. Download one or type the name.';

  @override
  String get localModelAddressInvalid =>
      'Invalid address. Example: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Outside your home network an https address is needed, or photos would travel unprotected.';

  @override
  String get localModelCheckingTitle => 'Testing the model…';

  @override
  String get localModelCheckingBody =>
      'The first start can take a few minutes.';

  @override
  String get localModelWorkingTitle => 'The model works';

  @override
  String get localModelFailedTitle => 'The model isn\'t answering properly';

  @override
  String get localModelUnreachableTitle => 'Can\'t reach the server';

  @override
  String get localModelUnreachableBody =>
      'Check that the program is running, the address is right and the phone is on the same network.';

  @override
  String get localModelKeyRejected => 'The server refused the API key.';

  @override
  String get localModelMissing =>
      'The server doesn\'t know this model. Check the name or the address.';

  @override
  String get localModelNoVision =>
      'This model can\'t read images. Choose one that can.';

  @override
  String get localModelIncompatible =>
      'The server replied in a way the app doesn\'t understand.';

  @override
  String get localModelFixAction => 'Edit details';

  @override
  String get localModelRemoveAction => 'Remove model';

  @override
  String get localModelSavedToast => 'Local model saved';

  @override
  String get localModelRemovedToast => 'Local model removed';

  @override
  String get importTitle => 'Import transactions';

  @override
  String get importReading => 'Reading the file…';

  @override
  String get importSaving => 'Saving the transactions…';

  @override
  String importFoundTitle(int count) {
    return '$count transactions to import';
  }

  @override
  String get importNothingTitle => 'Nothing new to import';

  @override
  String importPeriod(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Income ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Expenses ($count)';
  }

  @override
  String get importSkippedTitle => 'Rows left out';

  @override
  String get importSkippedDuplicates => 'Already in the app';

  @override
  String get importSkippedTransfers => 'Transfers between your accounts';

  @override
  String get importSkippedUnfinished => 'Pending, cancelled or refused';

  @override
  String get importSkippedUnreadable => 'Without a valid date or amount';

  @override
  String get importForeignTitle => 'Include amounts in other currencies';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count transactions in $currencies. The number stays the same, with no conversion.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Create missing categories ($count)';
  }

  @override
  String get importMonthFirst => 'The month comes before the day';

  @override
  String get importMonthFirstSub =>
      'The dates in this file can be read in two ways: check the period above.';

  @override
  String get importColumnsTitle => 'File columns';

  @override
  String get importColumnsHint =>
      'If something looks wrong, tap an entry and choose the right column.';

  @override
  String get importColumnsNeeded =>
      'I can\'t recognise all the columns. Choose at least the date and the amount.';

  @override
  String get importColumnNone => 'None';

  @override
  String importColumnNumber(int number) {
    return 'Column $number';
  }

  @override
  String get importFieldDate => 'Date';

  @override
  String get importFieldAmount => 'Amount';

  @override
  String get importFieldIncome => 'Income amount';

  @override
  String get importFieldExpense => 'Expense amount';

  @override
  String get importFieldType => 'Income or expense';

  @override
  String get importFieldCategory => 'Category';

  @override
  String get importFieldNote => 'Note';

  @override
  String get importFieldCurrency => 'Currency';

  @override
  String get importAction => 'Import';

  @override
  String get importDoneTitle => 'Import complete';

  @override
  String get importErrorTitle => 'Can\'t read this file';

  @override
  String get importErrorOldExcel =>
      'This is an old .xls Excel file, or it is password protected. Open it with Excel, Google Sheets or LibreOffice, save it as .xlsx or CSV and try again.';

  @override
  String get importErrorEmpty => 'The file is empty or larger than 20 MB.';

  @override
  String get importErrorUnreadable =>
      'The content isn\'t a table this app knows. It needs a CSV, Excel (.xlsx) or OpenDocument (.ods) file.';

  @override
  String get feedbackRowTitle => 'Send feedback';

  @override
  String get feedbackRowSub => 'Report a problem or suggest a feature';

  @override
  String get languageSearchHint => 'Search for a language';

  @override
  String get languageSearchEmpty => 'No language found.';

  @override
  String get amountsHiddenToast => 'Amounts hidden';

  @override
  String get amountsShownToast => 'Amounts visible';

  @override
  String get helpRowTitle => 'How the app works';

  @override
  String get helpRowSub => 'The main things, in simple words';

  @override
  String get helpCycleTitle => 'From one payday to the next';

  @override
  String get helpCycleBody =>
      'Choose the day you get paid. If it is the 27th, for the app the month runs from the 27th to the 26th. The big amount in Home is what you have left: income minus expenses.';

  @override
  String get helpMoneyTitle => 'Income and expenses';

  @override
  String get helpMoneyBody =>
      'In Finance press Add and write what you spent or received. In Chart you see where the money goes and can set a spending limit for each category.';

  @override
  String get helpReceiptsTitle => 'Receipts';

  @override
  String get helpReceiptsBody =>
      'Take a photo of a receipt and the app tries to fill in the amount, date and shop. It can make mistakes: always check before saving.';

  @override
  String get helpCalendarTitle => 'Events and lists';

  @override
  String get helpCalendarBody =>
      'In Calendar you see what you spent each day, note your events and make lists to tick off.';

  @override
  String get helpDataTitle => 'Where your data is';

  @override
  String get helpDataBody =>
      'Only on this phone, with no account. If you lose the phone or delete the app, you lose the data too: save a copy now and then with Export data.';

  @override
  String get usageRowTitle => 'Active user count';

  @override
  String get usageRowSub => 'Counts who uses the app, without names or amounts';

  @override
  String get usageStepTitle =>
      'Can we count you among the people using the app?';

  @override
  String get usageStepSubtitle =>
      'It only tells us how many people use Diamond-Aevum. Nothing else.';

  @override
  String get usageSentTitle => 'What is sent, once a day';

  @override
  String get usageSentBody =>
      'Only that the app was opened and, the first time, that it is a new installation.';

  @override
  String get usageNotSentTitle => 'What is not sent';

  @override
  String get usageNotSentBody =>
      'Name, email, amounts, transactions, events and what you do in the app.';

  @override
  String get usageChangeNote =>
      'You can change your mind at any time in Settings → Privacy.';

  @override
  String get usageAccept => 'Yes, count me';

  @override
  String get usageDecline => 'No, thanks';

  @override
  String get feedbackIntro => 'Your message goes privately to the developer.';

  @override
  String get feedbackMessageLabel => 'Message';

  @override
  String get feedbackMessageHint =>
      'What isn\'t working, or what would you like?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Only if you want a reply';

  @override
  String feedbackAttached(String details) {
    return 'The language, app version and system are sent with the message: $details.';
  }

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSentTitle => 'Thank you!';

  @override
  String get feedbackSentBody => 'Your message has arrived.';

  @override
  String get feedbackErrorEmail => 'Check the email: it doesn\'t look right.';

  @override
  String get feedbackErrorTooMany =>
      'Too many messages in a short time. Try again in a few minutes.';

  @override
  String get feedbackErrorFailed =>
      'Not sent. Your text is still here: check the connection and try again.';

  @override
  String get recurringTitle => 'Recurring payments';

  @override
  String get recurringIntro =>
      'Rent, subscriptions, bills: write them once and, on the right day, the app adds them to your transactions by itself. No money is moved, it only keeps your accounts up to date.';

  @override
  String get recurringNoteHint => 'E.g. Rent';

  @override
  String get recurringEveryLabel => 'Repeats';

  @override
  String get repeatWeek => 'Every week';

  @override
  String get repeatMonth => 'Every month';

  @override
  String get repeatTwoMonths => 'Every 2 months';

  @override
  String get repeatThreeMonths => 'Every 3 months';

  @override
  String get repeatYear => 'Every year';

  @override
  String get recurringNextLabel => 'Next time';

  @override
  String get recurringDeleteNote => 'Transactions already added stay.';

  @override
  String recurringUpcoming(String amount) {
    return 'Due before payday: $amount';
  }

  @override
  String get widgetDescription => 'What you have left until the next payday';

  @override
  String get widgetStale => 'Open the app to update';

  @override
  String get securityWidgetRow => 'Show amounts in the widget';

  @override
  String get securityWidgetSub =>
      'When off, the widget shows dots: it can be read without the passcode';

  @override
  String get helpRecurringTitle => 'Recurring payments';

  @override
  String get helpRecurringBody =>
      'In Finance open Recurring payments and write what you always pay the same, such as the rent. On the right day the app adds it by itself.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Press and hold on your phone\'s home screen, choose Widgets and look for Diamond Aevum: you see what you have left without opening the app.';

  @override
  String widgetPayday(String days) {
    return '$days to payday';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Due $amount';
  }

  @override
  String get emailRowSub => 'Or write an email';

  @override
  String get emailCopiedToast => 'Email address copied';
}
