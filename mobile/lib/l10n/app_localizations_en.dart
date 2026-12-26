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
  String get appVersionTag => 'v0.0.2';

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
  String get commonSkip => 'Skip';

  @override
  String get commonDone => 'Done';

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
  String get commonAmount => 'Amount';

  @override
  String get commonNote => 'Note';

  @override
  String get commonDate => 'Date';

  @override
  String get commonToday => 'Today';

  @override
  String get commonNoData => 'No transactions in this cycle';

  @override
  String get wizardWelcomeTitle => 'Welcome';

  @override
  String get wizardWelcomeSubtitle =>
      'Personal finance, real payday cycles, and calendar in one refined space.';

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
  String get wizardStepPersonalTitle => 'Personal details';

  @override
  String get wizardStepPersonalSubtitle =>
      'Used to personalize your profile and upcoming insights.';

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
  String get wizardStepEmailTitle => 'What\'s your email?';

  @override
  String get wizardStepEmailSubtitle =>
      'Enter a valid email address to complete your profile.';

  @override
  String get wizardStepPaydayTitle => 'When does payday arrive?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Each financial cycle starts on this day so your balance always reflects reality.';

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
  String get wizardGenderOther => 'Other';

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
      'Set the day your salary arrives so monthly cycles match your real cash flow.';

  @override
  String get wizardMainIncomeSource => 'Primary income source';

  @override
  String get wizardEstimatedIncome => 'Estimated monthly income';

  @override
  String get wizardPaydayLabel => 'Payday';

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
  String get wizardTopSpendingLabel => 'What do you spend the most on?';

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
  String get homeCycleNet => 'Cycle balance';

  @override
  String homeDaysToPayday(int days) {
    return '$days days until next payday';
  }

  @override
  String get homeDailyAllowance => 'Daily allowance';

  @override
  String get homeCycleMovements => 'Cycle activity';

  @override
  String get homeNextPaydayLabel => 'Next payday';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddExpense => 'Expense';

  @override
  String get homeQuickAddIncome => 'Income';

  @override
  String get homeQuickAddEvent => 'Event';

  @override
  String get homeTodayAgenda => 'Today\'s schedule';

  @override
  String get homeNoEventsToday => 'No events scheduled for today.';

  @override
  String get homeRecentMovements => 'Recent activity';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNoMovements =>
      'Manually add your first income or expense to get started.';

  @override
  String get financeTitle => 'Finance';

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
  String get financeDeleteConfirm => 'Delete this transaction?';

  @override
  String get financeNoteHint => 'e.g. Groceries, rent, salary...';

  @override
  String get financeAllFilter => 'All';

  @override
  String get budgetTitle => 'Chart';

  @override
  String get budgetSubtitle =>
      'Income & expense breakdown for the active cycle';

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
  String get budgetDeleteCategoryConfirm => 'Delete this category?';

  @override
  String get budgetNoExpensesCycle => 'No expenses recorded in this cycle.';

  @override
  String get budgetNoIncomeCycle => 'No income recorded in this cycle.';

  @override
  String get calendarTitle => 'Calendar';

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
  String get settingsSectionApp => 'Application';

  @override
  String get settingsSectionDebug => 'Test tools (Debug)';

  @override
  String get settingsEditProfile => 'Edit profile';

  @override
  String get settingsPaydayRow => 'Payday';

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
  String get settingsAccentPalette => 'Accent color';

  @override
  String get settingsAccentDynamic => 'Dynamic';

  @override
  String get settingsLanguageRow => 'App language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsDebugMode => 'Debug Mode';

  @override
  String get settingsDebugModeSub =>
      'Enable test tools and sample data actions';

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
      'Restore the 7 default income and 10 expense categories';

  @override
  String get settingsDebugResetCategoriesDone => 'Default categories restored';

  @override
  String get settingsRestartWizard => 'Replay initial wizard';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigure profile, payday and preferences';

  @override
  String get settingsVersionInfo =>
      'Mobile v0.0.2 (build 4) · Self-Management & Finance';

  @override
  String get presetDiamond => 'Sapphire';

  @override
  String get presetIndigo => 'Indigo';

  @override
  String get presetAmethyst => 'Amethyst';

  @override
  String get presetEmerald => 'Emerald';

  @override
  String get presetAmber => 'Amber';

  @override
  String get presetCoral => 'Coral';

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
  String get catIncOther => 'Other';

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
}
