// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Οικονομικά';

  @override
  String get navBudget => 'Γράφημα';

  @override
  String get navHome => 'Αρχική';

  @override
  String get navCalendar => 'Ημερολόγιο';

  @override
  String get navSettings => 'Ρυθμίσεις';

  @override
  String get commonCancel => 'Άκυρο';

  @override
  String get commonSave => 'Αποθήκευση';

  @override
  String get commonAdd => 'Προσθήκη';

  @override
  String get commonEdit => 'Επεξεργασία';

  @override
  String get commonDelete => 'Διαγραφή';

  @override
  String get commonContinue => 'Συνέχεια';

  @override
  String get commonBack => 'Πίσω';

  @override
  String get commonDone => 'Τέλος';

  @override
  String get commonOk => 'ΟΚ';

  @override
  String get commonOptional => 'Προαιρετικό';

  @override
  String get commonIncome => 'Έσοδα';

  @override
  String get commonExpense => 'Έξοδα';

  @override
  String get commonIncomeSingle => 'Έσοδο';

  @override
  String get commonExpenseSingle => 'Έξοδο';

  @override
  String get commonBalance => 'Υπόλοιπο';

  @override
  String get commonCategory => 'Κατηγορία';

  @override
  String get commonCategories => 'Κατηγορίες';

  @override
  String get commonNote => 'Σημείωση';

  @override
  String get commonDate => 'Ημερομηνία';

  @override
  String get commonNoData => 'Δεν υπάρχουν κινήσεις σε αυτόν τον κύκλο';

  @override
  String get wizardWelcomeTitle => 'Καλώς ήρθες';

  @override
  String get wizardWelcomeSubtitle =>
      'Γράψε τι μπαίνει και τι βγαίνει και δες τι σου μένει μέχρι τον επόμενο μισθό.';

  @override
  String get wizardStart => 'Έναρξη ρύθμισης';

  @override
  String get wizardStepIdentityTitle => 'Πώς σε λένε;';

  @override
  String get wizardStepIdentitySubtitle =>
      'Το όνομα και το επώνυμό σου μένουν αποθηκευμένα μόνο στη συσκευή σου.';

  @override
  String get wizardFirstName => 'Όνομα';

  @override
  String get wizardLastName => 'Επώνυμο';

  @override
  String get wizardFirstNameHint => 'π.χ. Άλεξ';

  @override
  String get wizardLastNameHint => 'π.χ. Παππάς';

  @override
  String get wizardStepGenderTitle => 'Πώς προσδιορίζεσαι;';

  @override
  String get wizardStepGenderSubtitle =>
      'Μια μικρή λεπτομέρεια για να προσαρμόσεις το προφίλ σου.';

  @override
  String get wizardStepBirthTitle => 'Πότε έχεις γενέθλια;';

  @override
  String get wizardStepBirthSubtitle =>
      'Η ημερομηνία γέννησης μένει ιδιωτική και αποθηκευμένη μόνο σε αυτή τη συσκευή.';

  @override
  String get wizardStepPaydayTitle => 'Πότε έρχεται ο μισθός;';

  @override
  String get wizardStepPaydaySubtitle =>
      'Η εφαρμογή μετρά από μισθό σε μισθό, όχι από την 1η ως τις 31. Έτσι βλέπεις πόσα μπορείς πραγματικά να ξοδέψεις.';

  @override
  String get wizardStepAppearanceTitle => 'Διάλεξε εμφάνιση';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Άλλαξε ανάμεσα σε φωτεινή, σκούρα ή αυτόματη όποτε θέλεις.';

  @override
  String get wizardGender => 'Φύλο';

  @override
  String get wizardGenderMale => 'Άνδρας';

  @override
  String get wizardGenderFemale => 'Γυναίκα';

  @override
  String get wizardGenderPreferNot => 'Προτιμώ να μην πω';

  @override
  String get wizardBirthDate => 'Ημερομηνία γέννησης';

  @override
  String get wizardBirthDateSelect => 'Επιλογή ημερομηνίας';

  @override
  String get wizardEmail => 'Email';

  @override
  String get wizardEmailHint => 'onoma@paradeigma.gr';

  @override
  String get wizardStepIncomeTitle => 'Έσοδα και μισθός';

  @override
  String get wizardStepIncomeSubtitle =>
      'Διάλεξε την ημέρα που πληρώνεσαι: από εκεί η εφαρμογή αρχίζει να μετρά κάθε μήνα.';

  @override
  String get wizardMainIncomeSource => 'Κύρια πηγή εσόδων';

  @override
  String get wizardEstimatedIncome => 'Εκτιμώμενο μηνιαίο εισόδημα';

  @override
  String wizardPaydayHelper(int day) {
    return 'Ο οικονομικός σου κύκλος ξεκινά στις $day κάθε μήνα.';
  }

  @override
  String get wizardCurrency => 'Νόμισμα';

  @override
  String get wizardStepSpendingTitle => 'Πού ξοδεύεις περισσότερο;';

  @override
  String get wizardStepSpendingSubtitle =>
      'Διάλεξε τις πιο συχνές κατηγορίες εξόδων: μπορείς να τις αλλάξεις όποτε θέλεις.';

  @override
  String get wizardFinish => 'Είσοδος στο Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Μισθός';

  @override
  String get incomeSourceFreelance => 'Ελεύθερο επάγγελμα';

  @override
  String get incomeSourceBusiness => 'Επιχείρηση';

  @override
  String get incomeSourcePension => 'Σύνταξη';

  @override
  String get incomeSourceOther => 'Άλλο';

  @override
  String homeGreeting(String name) {
    return 'Γεια σου, $name';
  }

  @override
  String get homeCycleNet => 'Διαθέσιμα';

  @override
  String get homeVsLastMonth => 'σε σχέση με τον προηγούμενο μήνα';

  @override
  String get homeNextPaydayLabel => 'Επόμενος μισθός';

  @override
  String commonDaysShort(int days) {
    return '$days ημ.';
  }

  @override
  String get homeQuickAddEvent => 'Συμβάν';

  @override
  String get homeTodayAgenda => 'Πρόγραμμα ημέρας';

  @override
  String get homeNoEventsToday => 'Δεν υπάρχουν συμβάντα για σήμερα.';

  @override
  String get homeRecentCategories => 'Τελευταίες κατηγορίες';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κινήσεις',
      one: '1 κίνηση',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Εμφάνιση όλων';

  @override
  String get homeNoMovements =>
      'Πρόσθεσε το πρώτο σου έσοδο ή έξοδο για να ξεκινήσεις.';

  @override
  String get financeTitle => 'Οικονομικά';

  @override
  String get financeViewTitle => 'Προβολή Οικονομικών';

  @override
  String get financeViewColumns => 'Στήλες';

  @override
  String get financeViewColumnsSub => 'Σύγκριση εσόδων και εξόδων';

  @override
  String get financeViewTrend => 'Πορεία';

  @override
  String get financeViewTrendSub => 'Τι σου μένει, μέρα με τη μέρα';

  @override
  String get financeViewDays => 'Ημέρες';

  @override
  String get financeViewDaysSub => 'Ποιες ημέρες ξοδεύεις περισσότερο';

  @override
  String get financeViewCompact => 'Απλή';

  @override
  String get financeViewCompactSub => 'Χωρίς γράφημα, κατευθείαν οι κινήσεις';

  @override
  String get financeTrendLeft => 'Σου μένουν';

  @override
  String get financeTrendToday => 'Σήμερα';

  @override
  String get financeDaysTitle => 'Έξοδα ανά ημέρα';

  @override
  String get financeDaysLess => 'Λιγότερα';

  @override
  String get financeDaysMore => 'Περισσότερα';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες έως τον επόμενο μισθό',
      one: '1 ημέρα έως τον επόμενο μισθό',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Κύκλος μισθού';

  @override
  String get financeChartTitle => 'Έσοδα και έξοδα ανά περίοδο';

  @override
  String get financeTransactionsTitle => 'Κινήσεις του κύκλου';

  @override
  String get financeAddTransaction => 'Νέα κίνηση';

  @override
  String get financeEditTransaction => 'Επεξεργασία κίνησης';

  @override
  String get financeNoteHint => 'π.χ. σούπερ μάρκετ, ενοίκιο, μισθός...';

  @override
  String get financeAllFilter => 'Όλες';

  @override
  String get budgetTitle => 'Γράφημα';

  @override
  String get budgetTabBoth => 'Και τα δύο';

  @override
  String get budgetTabExpenses => 'Έξοδα';

  @override
  String get budgetTabIncome => 'Έσοδα';

  @override
  String get budgetDetailExpenses => 'Ανάλυση εξόδων';

  @override
  String get budgetDetailIncome => 'Ανάλυση εσόδων';

  @override
  String get budgetTotalIncome => 'Σύνολο εσόδων';

  @override
  String get budgetTotalExpenses => 'Σύνολο εξόδων';

  @override
  String get budgetSavingsRate => 'Αποταμίευση';

  @override
  String get budgetManageCategories => 'Διαχείριση κατηγοριών';

  @override
  String get budgetAddCategory => 'Νέα κατηγορία';

  @override
  String get budgetEditCategory => 'Επεξεργασία κατηγορίας';

  @override
  String get budgetCategoryName => 'Όνομα κατηγορίας';

  @override
  String get budgetCategoryColor => 'Χρώμα';

  @override
  String get budgetCategoryIcon => 'Εικονίδιο';

  @override
  String get budgetNoExpensesCycle => 'Δεν υπάρχουν έξοδα σε αυτόν τον κύκλο.';

  @override
  String get budgetNoIncomeCycle => 'Δεν υπάρχουν έσοδα σε αυτόν τον κύκλο.';

  @override
  String get budgetPageTitle => 'Προϋπολογισμός';

  @override
  String get budgetPeriodCycle => 'Κύκλος μισθού';

  @override
  String get budgetPeriodMonth => 'Μήνας';

  @override
  String get budgetOverallTitle => 'Επισκόπηση προϋπολογισμού';

  @override
  String get budgetEmptyHint =>
      'Πάτησε μια κατηγορία παρακάτω για να ορίσεις το όριο εξόδων που θέλεις να τηρήσεις.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Απομένουν $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Υπέρβαση προϋπολογισμού κατά $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Όρια ανά κατηγορία';

  @override
  String get budgetLimitAmountLabel => 'Όριο εξόδων';

  @override
  String get budgetRemoveLimit => 'Κατάργηση ορίου';

  @override
  String get budgetNoLimitSet => 'Χωρίς όριο';

  @override
  String get budgetTapToSetLimit => 'Πάτησε για να ορίσεις προϋπολογισμό';

  @override
  String get calendarTitle => 'Ημερολόγιο';

  @override
  String get calendarViewYear => 'Έτος';

  @override
  String get calendarAddEvent => 'Νέο συμβάν';

  @override
  String get calendarEditEvent => 'Επεξεργασία συμβάντος';

  @override
  String get calendarEventTitle => 'Τίτλος';

  @override
  String get calendarEventTitleHint => 'π.χ. πληρωμή ενοικίου, γυμναστήριο...';

  @override
  String get calendarEventTime => 'Ώρα';

  @override
  String get calendarPaydayMarker => 'Ημέρα μισθού';

  @override
  String get calendarEventsForDay => 'Συμβάντα αυτής της ημέρας';

  @override
  String get calendarMovementsForDay => 'Κινήσεις αυτής της ημέρας';

  @override
  String get calendarNoEventsDay => 'Δεν υπάρχουν συμβάντα αυτή την ημέρα.';

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get settingsSectionProfile => 'Προφίλ';

  @override
  String get settingsSectionFinance => 'Κύκλος και οικονομικά';

  @override
  String get settingsSectionAppearance => 'Εμφάνιση';

  @override
  String get settingsSectionLanguage => 'Γλώσσα';

  @override
  String get settingsSectionPermissions => 'Δικαιώματα';

  @override
  String get settingsSectionAdvanced => 'Για προχωρημένους';

  @override
  String get settingsSectionInfo => 'Πληροφορίες';

  @override
  String get settingsCameraRow => 'Κάμερα';

  @override
  String get settingsGalleryRow => 'Συλλογή';

  @override
  String get settingsAuthorRow => 'Δημιουργός';

  @override
  String get settingsLicenseRow => 'Άδεια χρήσης';

  @override
  String get settingsSectionDebug => 'Εργαλεία δοκιμών (Debug)';

  @override
  String get settingsEditProfile => 'Επεξεργασία προφίλ';

  @override
  String get settingsPaydayRow => 'Ημέρα μισθού';

  @override
  String get financeChooseCategory => 'Διάλεξε κατηγορία';

  @override
  String get financeShowMore => 'Εμφάνιση περισσότερων';

  @override
  String financeSavedInPeriod(String range) {
    return 'Αποθηκεύτηκε στην περίοδο $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Στις $day κάθε μήνα';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Εκτιμώμενο μηνιαίο εισόδημα';

  @override
  String get settingsCurrencyRow => 'Νόμισμα';

  @override
  String get settingsCategoriesRow => 'Διαχείριση κατηγοριών';

  @override
  String get settingsThemeMode => 'Φωτεινότητα';

  @override
  String get settingsThemeAuto => 'Αυτόματη';

  @override
  String get settingsThemeLight => 'Φωτεινή';

  @override
  String get settingsThemeDark => 'Σκούρα';

  @override
  String get settingsLanguageRow => 'Γλώσσα εφαρμογής';

  @override
  String get settingsLanguageSystem => 'Σύστημα';

  @override
  String get settingsDebugEnabledToast => 'Η λειτουργία Debug ενεργοποιήθηκε';

  @override
  String get settingsDebugDisabledToast =>
      'Η λειτουργία Debug απενεργοποιήθηκε';

  @override
  String get settingsDebugSeedData => 'Φόρτωση δοκιμαστικών δεδομένων';

  @override
  String get settingsDebugSeedDataSub =>
      'Προσθέτει παραδείγματα εσόδων, εξόδων και συμβάντων στον τρέχοντα κύκλο';

  @override
  String get settingsDebugSeedDone =>
      'Τα δοκιμαστικά δεδομένα προστέθηκαν στον τρέχοντα κύκλο';

  @override
  String get settingsDebugClearData => 'Εκκαθάριση κινήσεων και ημερολογίου';

  @override
  String get settingsDebugClearDataSub =>
      'Αφαιρεί όλες τις αποθηκευμένες κινήσεις και τα συμβάντα';

  @override
  String get settingsDebugClearDone =>
      'Οι κινήσεις και τα συμβάντα διαγράφηκαν';

  @override
  String get settingsDebugResetCategories => 'Επαναφορά κατηγοριών';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Επαναφέρει τις 12 κατηγορίες εσόδων και τις 12 εξόδων';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Οι προεπιλεγμένες κατηγορίες επανήλθαν';

  @override
  String get settingsRestartWizard => 'Επανάληψη αρχικής ρύθμισης';

  @override
  String get settingsRestartWizardSub =>
      'Ρύθμισε ξανά προφίλ, ημέρα μισθού και προτιμήσεις';

  @override
  String get settingsSectionDataSync => 'Συγχρονισμός δεδομένων';

  @override
  String get settingsSearchHint => 'Αναζήτηση στις ρυθμίσεις...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Δεν βρέθηκε ρύθμιση για «$query»';
  }

  @override
  String get settingsProServerRow => 'Λογαριασμός και προσωπικός διακομιστής';

  @override
  String get settingsProServerRowSub =>
      'Σύνδεσε τον διακομιστή σου για συγχρονισμό και αντίγραφα';

  @override
  String get settingsProServerSubtitle =>
      'Σύνδεσε τον λογαριασμό σου με έναν προσωπικό διακομιστή για να συγχρονίζεις δεδομένα και αντίγραφα ασφαλείας μεταξύ των συσκευών σου.';

  @override
  String get settingsProServerUrlLabel => 'Διεύθυνση διακομιστή';

  @override
  String get settingsProServerTokenLabel => 'Λογαριασμός / Token';

  @override
  String get settingsProAiRow => 'Ανάγνωση αποδείξεων';

  @override
  String get settingsProAiRowSub =>
      'Ποιος διαβάζει τις αποδείξεις: το τηλέφωνο ή μια AI';

  @override
  String get settingsProAiEyebrow => 'ΣΑΡΩΣΗ ΑΠΟΔΕΙΞΕΩΝ ΜΕ ΤΝ';

  @override
  String get settingsProAiSheetTitle => 'Ανάγνωση αποδείξεων';

  @override
  String get settingsProAiSubtitle =>
      'Φωτογραφίζεις την απόδειξη και η εφαρμογή γράφει μόνη της το ποσό, την ημερομηνία και το κατάστημα. Διάλεξε ποιος τη διαβάζει: μπορείς να ενεργοποιήσεις περισσότερους από έναν.';

  @override
  String get settingsProUnavailableNotice =>
      'Αυτή η λειτουργία PRO δεν είναι ακόμη ενεργή: θα έρθει σε επόμενη ενημέρωση.';

  @override
  String get aiConfigureAction => 'Ρύθμιση';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Ρύθμιση $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Επεξεργασία $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Πώς να πάρεις το κλειδί API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Το κλειδί API είναι ένας προσωπικός κωδικός: με αυτόν η εφαρμογή χρησιμοποιεί το Gemini με τον λογαριασμό σου. Άνοιξε το Google AI Studio, συνδέσου με Google, πάτησε «Create API key», αντίγραψε τον κωδικό και επικόλλησέ τον εδώ.';

  @override
  String get aiKeyGuideClaude =>
      'Το κλειδί API είναι ένας προσωπικός κωδικός: με αυτόν η εφαρμογή χρησιμοποιεί το Claude με τον λογαριασμό σου. Άνοιξε το Claude Console, πήγαινε στα API Keys, φτιάξε ένα κλειδί και επικόλλησέ το εδώ. Η υπηρεσία πληρώνεται: χρειάζεσαι υπόλοιπο και κάθε απόδειξη κοστίζει κάτι.';

  @override
  String get aiKeyGuideChatGpt =>
      'Το κλειδί API είναι ένας προσωπικός κωδικός: με αυτόν η εφαρμογή χρησιμοποιεί το ChatGPT με τον λογαριασμό σου. Άνοιξε OpenAI Platform, πήγαινε στα API Keys, φτιάξε ένα κλειδί και επικόλλησέ το εδώ. Η υπηρεσία πληρώνεται: χρειάζεσαι υπόλοιπο και κάθε απόδειξη κοστίζει κάτι. Η συνδρομή στο ChatGPT δεν περιλαμβάνει το API.';

  @override
  String get aiGeminiConsentTitle => 'Όροι και απόρρητο';

  @override
  String get aiGeminiConsentDataHeading =>
      'Τα δεδομένα φεύγουν από τη συσκευή σου';

  @override
  String get aiGeminiConsentDataBody =>
      '• Όταν σαρώνεις μια απόδειξη, η φωτογραφία φεύγει από το τηλέφωνό σου και στέλνεται απευθείας μέσω HTTPS στο API του Google Gemini με το προσωπικό σου κλειδί API.\n• Η εφαρμογή δεν χρησιμοποιεί ενδιάμεσους διακομιστές: τα δεδομένα και το κλειδί σου μένουν αποθηκευμένα μόνο στη συσκευή σου.\n• Πριν τη φωτογραφία, κάλυψε περιττά ευαίσθητα στοιχεία (π.χ. τον αριθμό της κάρτας).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Ευρωπαϊκός Οικονομικός Χώρος, Ελβετία και Ηνωμένο Βασίλειο: σύμφωνα με τους όρους της Google, οι φωτογραφίες και τα δεδομένα που στέλνεις δεν χρησιμοποιούνται για τη βελτίωση των προϊόντων της.\n• Άλλες χώρες: με τη δωρεάν ποσόστωση η Google μπορεί να χρησιμοποιεί φωτογραφίες και δεδομένα για να βελτιώνει τα προϊόντα και τα μοντέλα ΤΝ της, και μπορεί να τα διαβάσουν άνθρωποι.\n• Τα όρια και τυχόν χρεώσεις εξαρτώνται από τον λογαριασμό σου Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Αποδοχή και συνέχεια';

  @override
  String get aiRemoveKeyAction => 'Αφαίρεση κλειδιού API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Το κλειδί API $provider αποθηκεύτηκε';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Το κλειδί API $provider αφαιρέθηκε';
  }

  @override
  String get receiptScanButton => 'Σάρωση απόδειξης';

  @override
  String get receiptScanButtonSub =>
      'Διαβάζει ποσό, ημερομηνία και κατάστημα από κάμερα ή συλλογή';

  @override
  String get receiptScanAnalyzing => 'Ανάλυση απόδειξης...';

  @override
  String get receiptScanAnalyzingSub =>
      'Αν βγεις από την εφαρμογή, θα σου στείλουμε ειδοποίηση';

  @override
  String get receiptScanConfirmHint =>
      'Τα στοιχεία διαβάστηκαν: έλεγξε τα πεδία και πάτησε Αποθήκευση.';

  @override
  String get receiptScanMissingAmountHint =>
      'Το σύνολο δεν διαβάστηκε με βεβαιότητα: γράψε το ποσό ή τράβηξε πιο καθαρή φωτογραφία.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return 'Το κλειδί API απορρίφθηκε ($provider). Έλεγξέ το στις Ρυθμίσεις → Για προχωρημένους.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Συμπληρώθηκε το όριο αιτημάτων ($provider). Δοκίμασε αργότερα.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return 'Καμία απάντηση ($provider): έλεγξε τη σύνδεση και δοκίμασε ξανά σε λίγο.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Η απόδειξη δεν διαβάζεται. Δοκίμασε με πιο καθαρή φωτογραφία.';

  @override
  String get receiptScanNotifTitle => 'Η σάρωση της απόδειξης ολοκληρώθηκε';

  @override
  String get receiptScanNotifReadyFallback =>
      'Άνοιξε την εφαρμογή για επιβεβαίωση';

  @override
  String get receiptScanNotifError =>
      'Η απόδειξη δεν διαβάστηκε. Άνοιξε την εφαρμογή για να δοκιμάσεις ξανά.';

  @override
  String get settingsOcrRowTitle => 'OCR στη συσκευή';

  @override
  String get settingsOcrRowSubAndroid =>
      'Το τηλέφωνο διαβάζει μόνο του την απόδειξη. Είναι δωρεάν και η φωτογραφία μένει εδώ.';

  @override
  String get settingsOcrRowSubIos =>
      'Το τηλέφωνο διαβάζει μόνο του την απόδειξη. Είναι δωρεάν και η φωτογραφία μένει εδώ.';

  @override
  String get settingsOcrEnhanceTitle => 'Βελτίωση αναγνωσιμότητας εικόνας';

  @override
  String get settingsOcrEnhanceSub =>
      'Ισιώνει και φωτίζει τη φωτογραφία για να διαβάζεται καλύτερα';

  @override
  String get settingsReceiptEngineTitle => 'Προεπιλεγμένη επιλογή';

  @override
  String get receiptScanButtonSubOcr =>
      'Βγάλε φωτογραφία: το τηλέφωνο γράφει ποσό, ημερομηνία και κατάστημα';

  @override
  String get receiptScanAnalyzingOcr => 'Ανάγνωση με OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Το κάνει το τηλέφωνο: η φωτογραφία μένει εδώ';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Δεν βρέθηκε ευανάγνωστο κείμενο. Δοκίμασε πιο καθαρή φωτογραφία με καλό φως.';

  @override
  String get settingsSectionCalendar => 'Ημερολόγιο';

  @override
  String get settingsCalendarSyncRow => 'Ημερολόγια συσκευής';

  @override
  String get settingsCalendarSyncRowSub =>
      'Δες εδώ και τα συμβάντα από Google, iCloud και Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Σύντομα';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Δες στην εφαρμογή τα συμβάντα που έχεις ήδη στο τηλέφωνο. Όσα φτιάχνεις εδώ εμφανίζονται και στο ημερολόγιό σου.';

  @override
  String get calendarSyncNativeExplain =>
      'Δίνεις άδεια μόνο μία φορά: δεν χρειάζεται να συνδεθείς ξανά στους λογαριασμούς σου και λειτουργεί και χωρίς Internet.';

  @override
  String get calendarSyncGrantButton => 'Σύνδεση ημερολογίων';

  @override
  String get calendarSyncConnectedToast =>
      'Τα ημερολόγια της συσκευής συνδέθηκαν';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Συγχρονίστηκαν $count συμβάντα από τη συσκευή';
  }

  @override
  String get calendarSyncToggleTitle => 'Συγχρονισμός ημερολογίων';

  @override
  String get calendarSyncToggleSub =>
      'Δείχνει τα συμβάντα της συσκευής στο Ημερολόγιο και στην Αρχική';

  @override
  String get calendarSyncVisibleHeading => 'ΟΡΑΤΑ ΗΜΕΡΟΛΟΓΙΑ';

  @override
  String get calendarSyncRefreshAction => 'Ανανέωση';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Δεν βρέθηκαν ημερολόγια στη συσκευή. Πρόσθεσε πρώτα έναν λογαριασμό Google, iCloud ή Outlook στις ρυθμίσεις συστήματος.';

  @override
  String get calendarSyncDefaultWriteHeading => 'ΑΠΟΘΗΚΕΥΣΗ ΝΕΩΝ ΣΥΜΒΑΝΤΩΝ ΣΕ';

  @override
  String get settingsNotificationsRow => 'Ειδοποιήσεις';

  @override
  String get settingsNotificationsOn => 'Ενεργό';

  @override
  String get settingsNotificationsOff => 'Ανενεργό';

  @override
  String get notificationsEyebrow => 'Ειδοποιήσεις';

  @override
  String get notificationsTitle => 'Παρακολούθησε τον κύκλο σου';

  @override
  String get notificationsSubtitle =>
      'Μια ειδοποίηση την ημέρα του μισθού και όταν μια απόδειξη είναι έτοιμη. Τίποτε άλλο.';

  @override
  String get notificationsBenefitPayday =>
      'Ειδοποίηση την ημέρα του μισθού, όταν ξεκινά νέος κύκλος';

  @override
  String get notificationsAllowButton => 'Ενεργοποίηση ειδοποιήσεων';

  @override
  String get notificationsDisableButton => 'Απενεργοποίηση ειδοποιήσεων';

  @override
  String get notificationsActiveBadge => 'Οι ειδοποιήσεις είναι ενεργές';

  @override
  String get notificationsLaterButton => 'Όχι τώρα';

  @override
  String get notificationsDontAskAgainButton => 'Να μην ερωτηθώ ξανά';

  @override
  String get permissionDisableInApp => 'Απενεργοποίηση δικαιώματος';

  @override
  String get permissionOpenSystemSettings => 'Άνοιγμα ρυθμίσεων συσκευής';

  @override
  String get settingsUpdatesSection => 'Ενημερώσεις';

  @override
  String get settingsUpdatesRow => 'Ενημερώσεις εφαρμογής';

  @override
  String get settingsUpdatesRowSub => 'Έλεγχος για νέες εκδόσεις στο Android';

  @override
  String get settingsUpdatesChannel => 'Σταθερό κανάλι';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Νέα έκδοση διαθέσιμη: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Δεν είναι δυνατός ο έλεγχος ενημερώσεων τώρα';

  @override
  String get wizardStepPasscodeTitle => 'Προστασία με κωδικό';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Όρισε τώρα έναν κωδικό 4 ή 6 ψηφίων ή προσπέρασέ το και ρύθμισέ τον αργότερα στην Ασφάλεια.';

  @override
  String get wizardStepAiTitle => 'Σάρωσε τις αποδείξεις σου';

  @override
  String get wizardStepAiSubtitle =>
      'Φωτογράφισε την απόδειξη και το έξοδο συμπληρώνεται μόνο του.';

  @override
  String get wizardAiSlide1Title => 'Μια φωτογραφία και τέλος';

  @override
  String get wizardAiSlide1Body =>
      'Φωτογράφισε μια απόδειξη ή διάλεξε μία από τη συλλογή: σύνολο, ημερομηνία, ώρα και κατάστημα συμπληρώνονται μόνα τους.';

  @override
  String get wizardAiSlide2Title =>
      'Θέλεις μεγαλύτερη ακρίβεια; Χρησιμοποίησε τεχνητή νοημοσύνη';

  @override
  String get wizardAiSlide2Body =>
      'Μια υπηρεσία όπως το Gemini, το Claude ή το ChatGPT μπορεί να διαβάσει την απόδειξη αντί για το τηλέφωνο. Χρειάζεσαι ένα κλειδί API: έναν προσωπικό κωδικό που φτιάχνεις στον ιστότοπό τους και επικολλάς εδώ.';

  @override
  String get wizardAiSlide3Title => 'Πλήρης έλεγχος και γρήγορη επιβεβαίωση';

  @override
  String get wizardAiSlide3Body =>
      'Ελέγχεις πάντα τα στοιχεία πριν από την αποθήκευση. Μπορείς να αλλάξεις ή να κλείσεις την υπηρεσία όποτε θέλεις: Ρυθμίσεις → Για προχωρημένους.';

  @override
  String get wizardReceiptsEyebrow => 'ΑΠΟΔΕΙΞΕΙΣ';

  @override
  String get wizardOcrSlideTitle => 'Όλα στο τηλέφωνο, χωρίς κλειδιά';

  @override
  String get wizardOcrSlideBody =>
      'Το τηλέφωνο αναγνωρίζει το τυπωμένο κείμενο της απόδειξης και βρίσκει σύνολο, ημερομηνία και κατάστημα. Η φωτογραφία δεν στέλνεται σε κανέναν.';

  @override
  String get ocrIntroTitle => 'Πώς λειτουργεί το OCR';

  @override
  String get ocrIntroBody =>
      'OCR σημαίνει οπτική αναγνώριση χαρακτήρων: το τηλέφωνο μετατρέπει το κείμενο μιας φωτογραφίας σε λέξεις και αριθμούς που μπορεί να χρησιμοποιήσει η εφαρμογή.';

  @override
  String get ocrIntroStep1 =>
      'Φωτογραφίζεις την απόδειξη ή διαλέγεις μία από τη συλλογή.';

  @override
  String get ocrIntroStep2 =>
      'Το τηλέφωνο διαβάζει το κείμενο και η εφαρμογή ψάχνει σύνολο, ημερομηνία και κατάστημα.';

  @override
  String get ocrIntroStep3 => 'Ελέγχεις τα στοιχεία και αποθηκεύεις το έξοδο.';

  @override
  String get ocrIntroNote =>
      'Είναι δωρεάν και η φωτογραφία διαβάζεται στο τηλέφωνο. Με ξεθωριασμένες ή τσαλακωμένες αποδείξεις μπορεί να κάνει λάθος: τότε η ΤΝ είναι συνήθως πιο ακριβής.';

  @override
  String get ocrIntroActivate => 'Ενεργοποίηση OCR';

  @override
  String get ocrIntroEnabled => 'Το OCR είναι ενεργό';

  @override
  String get ocrIntroDeactivate => 'Απενεργοποίηση OCR';

  @override
  String get wizardProvidersActive => 'Ενεργές επιλογές';

  @override
  String get wizardOcrRowSub => 'Το κάνει το τηλέφωνο, δωρεάν';

  @override
  String get securityNotifDetailsRow => 'Εμφάνιση περιεχομένου ειδοποιήσεων';

  @override
  String get securityNotifDetailsSub =>
      'Όταν είναι ανενεργό, το ποσό και το κατάστημα δεν φαίνονται στις ειδοποιήσεις';

  @override
  String get securitySectionTitle => 'Ασφάλεια';

  @override
  String get securityPasscodeRow => 'Κλείδωμα με κωδικό';

  @override
  String get securityPasscodeActive => 'Ο κωδικός είναι ενεργός';

  @override
  String get securityPasscodeNotSet => 'Δεν έχει οριστεί κωδικός';

  @override
  String get securitySetPasscode => 'Ορισμός κωδικού';

  @override
  String get securityChangePasscode => 'Αλλαγή κωδικού';

  @override
  String get securityRemovePasscode => 'Κατάργηση κωδικού';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Δημιούργησε κωδικό $digits ψηφίων';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits ψηφία';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Γράψε τον τρέχοντα κωδικό';

  @override
  String get securityVerifyToRemoveTitle =>
      'Γράψε τον κωδικό για να τον καταργήσεις';

  @override
  String get securityTimeoutRow => 'Απαίτηση κωδικού';

  @override
  String get securityTimeoutImmediate => 'Αμέσως';

  @override
  String get securityTimeout1Min => 'Μετά από 1 λεπτό';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Μετά από $minutes λεπτά';
  }

  @override
  String get securityConfirmPinTitle => 'Επιβεβαίωσε τον κωδικό';

  @override
  String get securityEnterPinTitle => 'Γράψε τον κωδικό';

  @override
  String get securityPinWrong => 'Λάθος κωδικός, δοκίμασε ξανά';

  @override
  String get securityPinMismatch => 'Οι κωδικοί δεν ταιριάζουν';

  @override
  String get securityPasscodeSavedToast => 'Ο κωδικός αποθηκεύτηκε';

  @override
  String get securityPasscodeRemovedToast => 'Ο κωδικός καταργήθηκε';

  @override
  String get securityBiometricLabel => 'Βιομετρικό ξεκλείδωμα';

  @override
  String get securityFingerprintLabel => 'Δακτυλικό αποτύπωμα';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Πρόσθεσε πρώτα αποτύπωμα ή πρόσωπο στις ρυθμίσεις της συσκευής';

  @override
  String get securityBiometricSub =>
      'Ξεκλείδωσε γρήγορα την εφαρμογή με το πρόσωπο ή το αποτύπωμά σου';

  @override
  String get securityBiometricReason =>
      'Επιβεβαίωσε την ταυτότητά σου για να ξεκλειδώσεις το Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Κούνημα για απόκρυψη ποσών';

  @override
  String get securityShakeToHideSub =>
      'Κοιτάζει κάποιος; Κούνησε το τηλέφωνο και τα ποσά εξαφανίζονται. Κούνησέ το ξανά για να τα δεις.';

  @override
  String get securityHideAmountsRow => 'Απόκρυψη ποσών';

  @override
  String get securityHideAmountsSub => 'Αντί για αριθμούς βλέπεις τελείες';

  @override
  String get exportRowTitle => 'Εξαγωγή δεδομένων';

  @override
  String get exportRowSub =>
      'Αποθήκευσε ένα αντίγραφο των κινήσεων, για άνοιγμα με Excel';

  @override
  String get importRowTitle => 'Εισαγωγή δεδομένων';

  @override
  String get importRowSub =>
      'Φέρε κινήσεις από άλλη εφαρμογή, την τράπεζα ή το Excel';

  @override
  String get exportSheetTitle => 'Εξαγωγή κινήσεων';

  @override
  String get exportFormatLabel => 'Μορφή αρχείου';

  @override
  String get exportPeriodLabel => 'Περίοδος';

  @override
  String get exportRange30 => 'Τελευταίες 30 ημέρες';

  @override
  String get exportRange60 => 'Τελευταίες 60 ημέρες';

  @override
  String get exportRange365 => 'Τελευταίες 365 ημέρες';

  @override
  String get exportRangeAll => 'Όλα';

  @override
  String get exportRangeCustom => 'Προσαρμοσμένη';

  @override
  String get exportDateFrom => 'Από';

  @override
  String get exportDateTo => 'Έως';

  @override
  String exportCountPreview(int count) {
    return '$count κινήσεις επιλεγμένες για εξαγωγή';
  }

  @override
  String get exportActionButton => 'Εξαγωγή αρχείου';

  @override
  String get exportNoTransactions =>
      'Δεν υπάρχουν κινήσεις στην επιλεγμένη περίοδο.';

  @override
  String exportSuccessMessage(int count) {
    return 'Εξήχθησαν $count κινήσεις';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Εισήχθησαν $count κινήσεις';
  }

  @override
  String get avatarPickerTitle => 'Φωτογραφία προφίλ';

  @override
  String get avatarChangePhoto => 'Αλλαγή φωτογραφίας προφίλ';

  @override
  String get avatarChooseGallery => 'Συλλογή';

  @override
  String get avatarTakePhoto => 'Λήψη φωτογραφίας';

  @override
  String get avatarCameraErrorToast =>
      'Η κάμερα δεν ανοίγει σε αυτή τη συσκευή';

  @override
  String get debugLogsTitle => 'Αρχεία καταγραφής';

  @override
  String get debugLogsSub => 'Προβολή και εξαγωγή τοπικών καταγραφών';

  @override
  String get debugLogsExportAction => 'Εξαγωγή';

  @override
  String get debugLogsClearAction => 'Εκκαθάριση καταγραφών';

  @override
  String get debugLogsExportedToast => 'Το αρχείο καταγραφής εξήχθη';

  @override
  String get debugLogsClearedToast => 'Οι καταγραφές διαγράφηκαν';

  @override
  String get debugLogsEmpty => 'Δεν υπάρχουν καταγραφές για το φίλτρο';

  @override
  String get debugDistributionTitle => 'Κανάλι Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Προσομοιώνει το αυτόνομο APK ή την έκδοση του Google Play';

  @override
  String get debugPlayIntro => 'Αναπαραγωγή αρχικής κίνησης';

  @override
  String get debugPlayIntroSub =>
      'Επαναλαμβάνει την κίνηση της πρώτης εκκίνησης χωρίς να αγγίζει τα δεδομένα σου';

  @override
  String get debugTestUpdatePrompt => 'Δοκιμή ειδοποίησης ενημέρωσης';

  @override
  String get debugTestUpdatePromptSub =>
      'Προεπισκόπηση για την ενεργή πλατφόρμα και το κανάλι';

  @override
  String get updatePromptTitle => 'Διαθέσιμη ενημέρωση';

  @override
  String get updatePromptIosBody =>
      'Υπάρχει νέα έκδοση του Diamond-Aevum. Ενημέρωσε την εφαρμογή για τις νεότερες λειτουργίες και βελτιώσεις.';

  @override
  String get updatePromptPlayStoreBody =>
      'Υπάρχει νέα έκδοση του Diamond-Aevum στο Google Play. Ενημέρωσε την εφαρμογή από το κατάστημα.';

  @override
  String get updatePromptStandaloneBody =>
      'Υπάρχει νέα έκδοση. Μπορείς να την κατεβάσεις και να την εγκαταστήσεις μέσα από την εφαρμογή.';

  @override
  String get updateStandaloneDownloadAction => 'Λήψη και ενημέρωση';

  @override
  String get updateInstallNowAction => 'Εγκατάσταση ενημέρωσης';

  @override
  String get updateStandaloneReadyBody =>
      'Το APK κατέβηκε: έτοιμο για εγκατάσταση.';

  @override
  String get updateChangelogTitle => 'Τι νέο υπάρχει';

  @override
  String get updateDownloadFailed => 'Η λήψη απέτυχε. Δοκίμασε αργότερα.';

  @override
  String get updateInstallPermissionToast =>
      'Επίτρεψε εγκαταστάσεις από αυτή την πηγή και πάτησε ξανά Εγκατάσταση.';

  @override
  String get permissionCameraGrantedToast =>
      'Η πρόσβαση στην κάμερα ενεργοποιήθηκε';

  @override
  String get permissionCameraDeniedToast =>
      'Δεν επιτρέπεται η πρόσβαση στην κάμερα';

  @override
  String get permissionGalleryGrantedToast =>
      'Η πρόσβαση στις φωτογραφίες ενεργοποιήθηκε';

  @override
  String get permissionGalleryDeniedToast =>
      'Δεν επιτρέπεται η πρόσβαση στις φωτογραφίες';

  @override
  String get avatarResetDefault => 'Προεπιλογή';

  @override
  String get avatarTabMesh => 'Διαβαθμίσεις';

  @override
  String get avatarTabPalettes => 'Παλέτες χρωμάτων';

  @override
  String get avatarCropSquareTitle => 'Τετράγωνη περικοπή 1:1';

  @override
  String get avatarCropSquareHint =>
      'Μεγέθυνε ή σύρε μέσα στο τετράγωνο: στο προφίλ θα φαίνεται στρογγυλή.';

  @override
  String get settingsThemesLightGroup => 'Φωτεινά θέματα';

  @override
  String get settingsThemesDarkGroup => 'Σκούρα θέματα';

  @override
  String get settingsThemesShowMore => 'Εμφάνιση περισσότερων';

  @override
  String get settingsThemesShowLess => 'Εμφάνιση λιγότερων';

  @override
  String get themeClassicWhite => 'Κλασικό λευκό';

  @override
  String get themeClassicDark => 'Κλασικό σκούρο';

  @override
  String get themeLightPorcelain => 'Πορσελάνη';

  @override
  String get themeLightGlacier => 'Παγετώνας';

  @override
  String get themeLightCashmere => 'Κασμίρι';

  @override
  String get themeLightRoseQuartz => 'Ροζ χαλαζίας';

  @override
  String get themeLightBotanical => 'Βοτανικό';

  @override
  String get themeLightBordeaux => 'Ιβουάρ ρουμπίνι';

  @override
  String get themeLightPeachAqua => 'Ροδάκινο και φασκόμηλο';

  @override
  String get themeLightSkyCream => 'Κρεμ ουρανός';

  @override
  String get themeDarkObsidian => 'Κεχριμπαρένιος σχιστόλιθος';

  @override
  String get themeDarkNightfall => 'Μεσάνυχτα';

  @override
  String get themeDarkPinewood => 'Πευκοδάσος';

  @override
  String get themeDarkVelvetPlum => 'Νυχτερινό ρουμπίνι';

  @override
  String get themeDarkTwilight => 'Λεβάντα';

  @override
  String get themeDarkMochaGold => 'Σαμπάνια';

  @override
  String get themeDarkCobalt => 'Κοβάλτιο';

  @override
  String get themeDarkEmerald => 'Σμαράγδι';

  @override
  String get settingsUpdatesAutoCheck => 'Αυτόματος έλεγχος';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Όταν ανοίγεις την εφαρμογή, σου λέει αν υπάρχει νέα έκδοση';

  @override
  String get settingsUpdatesCheckNow => 'Έλεγχος για ενημερώσεις';

  @override
  String get settingsUpdatesUpToDate => 'Το Diamond-Aevum είναι ενημερωμένο';

  @override
  String get catIncSalary => 'Μισθός';

  @override
  String get catIncGifts => 'Δώρα';

  @override
  String get catIncOtherIncome => 'Άλλα έσοδα';

  @override
  String get catIncLoan => 'Δάνειο';

  @override
  String get catIncParentalLeave => 'Γονική άδεια';

  @override
  String get catIncInsurance => 'Αποζημίωση ασφάλισης';

  @override
  String get catIncRefunds => 'Επιστροφές χρημάτων';

  @override
  String get catIncSales => 'Πωλήσεις';

  @override
  String get catIncInvestments => 'Επενδύσεις';

  @override
  String get catIncBonus => 'Μπόνους';

  @override
  String get catIncRent => 'Έσοδα από ενοίκια';

  @override
  String get catIncOther => 'Άλλα';

  @override
  String get catExpGroceries => 'Σούπερ μάρκετ';

  @override
  String get catExpHome => 'Σπίτι';

  @override
  String get catExpLeisure => 'Ψυχαγωγία';

  @override
  String get catExpHealth => 'Υγεία';

  @override
  String get catExpShopping => 'Αγορές';

  @override
  String get catExpTransport => 'Μεταφορές';

  @override
  String get catExpStudy => 'Σπουδές';

  @override
  String get catExpGifts => 'Δώρα';

  @override
  String get catExpBeauty => 'Ομορφιά';

  @override
  String get catExpWork => 'Εργασία';

  @override
  String get catExpOther => 'Άλλα';

  @override
  String get catExpFuel => 'Καύσιμα';

  @override
  String get settingsSectionPrivacy => 'Απόρρητο';

  @override
  String get settingsSectionFeedback => 'Σχόλια';

  @override
  String get privacyRowTitle => 'Πολιτική απορρήτου';

  @override
  String get privacyRowSub =>
      'Ποια δεδομένα χρησιμοποιεί η εφαρμογή και πού πηγαίνουν';

  @override
  String get legalNotesRowTitle => 'Νομικές πληροφορίες';

  @override
  String get legalNotesRowSub => 'Χρήματα, αποδείξεις και σήματα: τι να ξέρεις';

  @override
  String get legalUpdated => 'Τελευταία ενημέρωση: 1 Ιανουαρίου 2027';

  @override
  String get legalStorageTitle => 'Τα δεδομένα σου μένουν στη συσκευή';

  @override
  String get legalStorageBody =>
      'Το προφίλ, οι κινήσεις, οι προϋπολογισμοί, οι κατηγορίες, τα συμβάντα και οι προτιμήσεις αποθηκεύονται μόνο σε αυτή τη συσκευή. Ο δημιουργός δεν έχει διακομιστές που τα λαμβάνουν, δεν μπορεί να τα δει και δεν τα συλλέγει. Ο κωδικός σου (ως hash) και τα κλειδιά API φυλάσσονται στον ασφαλή χώρο του συστήματος.';

  @override
  String get legalNetworkTitle => 'Πότε η εφαρμογή συνδέεται στο διαδίκτυο';

  @override
  String get legalNetworkBody =>
      '• Ενημερώσεις: η εφαρμογή διαβάζει ένα αρχείο έκδοσης από το GitHub και, αν το θέλεις, κατεβάζει από εκεί την ενημέρωση. Το GitHub λαμβάνει τεχνικά δεδομένα, όπως τη διεύθυνση IP σου.\n• Σάρωση με Gemini, Claude ή ChatGPT, μόνο αν την ενεργοποιήσεις: η φωτογραφία της απόδειξης στέλνεται στην Google, στην Anthropic ή στην OpenAI με το κλειδί API σου.\n• Τοπικό μοντέλο, μόνο αν το ενεργοποιήσεις: η φωτογραφία στέλνεται στη διεύθυνση που έχεις γράψει.\n• OCR σε συσκευές Android: η φωτογραφία και το κείμενο επεξεργάζονται στο τηλέφωνο, αλλά το στοιχείο ML Kit της Google της στέλνει τεχνικά δεδομένα χρήσης και απόδοσης. Στο iPhone η αναγνώριση γίνεται με το Apple Vision στη συσκευή.\n• Ενεργοί χρήστες, μόνο αν συμφωνήσεις: μία φορά την ημέρα η εφαρμογή ενημερώνει τον ιστότοπο του δημιουργού ότι άνοιξε και, την πρώτη φορά, ότι είναι νέα εγκατάσταση. Δεν στέλνει αναγνωριστικά ούτε δικό σου περιεχόμενο: ο ιστότοπος αποθηκεύει μόνο τον συνολικό αριθμό ανοιγμάτων κάθε ημέρας. Όπως σε κάθε σύνδεση, η Cloudflare, που φιλοξενεί τον ιστότοπο, λαμβάνει τη διεύθυνση IP· ο δημιουργός δεν την αποθηκεύει.\n• Σχόλια, μόνο όταν πατάς Αποστολή: ο ίδιος ιστότοπος λαμβάνει το μήνυμα, το email αν το γράψεις, τη γλώσσα, την έκδοση της εφαρμογής και το σύστημα.';

  @override
  String get legalPermissionsTitle => 'Δικαιώματα';

  @override
  String get legalPermissionsBody =>
      'Η κάμερα, οι φωτογραφίες, το ημερολόγιο, οι ειδοποιήσεις και τα βιομετρικά είναι προαιρετικά και χρησιμοποιούνται μόνο για τις αντίστοιχες λειτουργίες. Η εφαρμογή δεν λαμβάνει ποτέ δεδομένα του αποτυπώματος ή του προσώπου σου. Μπορείς να ανακαλέσεις τα δικαιώματα όποτε θέλεις από τις ρυθμίσεις συστήματος.';

  @override
  String get legalRightsTitle => 'Εσύ ελέγχεις τα δεδομένα σου';

  @override
  String get legalRightsBody =>
      'Μπορείς να αλλάξεις τα δεδομένα σου στην εφαρμογή, να εξαγάγεις τις κινήσεις σε CSV ή Excel και να διαγράψεις τα πάντα από Ρυθμίσεις → Ζώνη κινδύνου → Διαγραφή όλων των δεδομένων. Για τα δεδομένα που επεξεργάζονται η Google, η Anthropic, η OpenAI ή το GitHub ισχύουν οι δικές τους πολιτικές.';

  @override
  String get legalFinanceTitle => 'Όχι οικονομικές συμβουλές';

  @override
  String get legalFinanceBody =>
      'Το Diamond-Aevum είναι ένα εργαλείο προσωπικής καταγραφής. Δεν παρέχει οικονομικές, φορολογικές, λογιστικές ή επενδυτικές συμβουλές, δεν συνδέεται με τραπεζικούς λογαριασμούς και δεν μεταφέρει χρήματα.';

  @override
  String get legalReceiptsTitle => 'Αποδείξεις και αυτόματη ανάγνωση';

  @override
  String get legalReceiptsBody =>
      'Οι τιμές που διαβάζει η ΤΝ ή το OCR μπορεί να είναι λάθος: έλεγχέ τες πάντα πριν την αποθήκευση. Η σάρωση δεν αντικαθιστά το πρωτότυπο: κράτησέ το όταν το χρειάζεσαι για εγγύηση, εκπτώσεις ή φορολογικές υποχρεώσεις.';

  @override
  String get legalTrademarksTitle => 'Εμπορικά σήματα';

  @override
  String get legalTrademarksBody =>
      'Τα Google, Gemini, Claude, ChatGPT, Apple και τα άλλα ονόματα και λογότυπα ανήκουν στους κατόχους τους. Το Diamond-Aevum είναι ανεξάρτητο έργο, χωρίς σύνδεση ή έγκριση από αυτούς.';

  @override
  String get legalContactTitle => 'Επικοινωνία';

  @override
  String get legalContactBody =>
      'Για ερωτήσεις, χρησιμοποίησε την «Αποστολή σχολίων»: Ρυθμίσεις → Σχόλια. Το μήνυμα φτάνει ιδιωτικά στον δημιουργό. Μπορείς επίσης να ανοίξεις ένα θέμα στο GitHub, αλλά εκεί είναι δημόσιο: μη γράφεις προσωπικά δεδομένα.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Άνοιγμα του έργου στο GitHub';

  @override
  String get licensesRowTitle => 'Άδειες ανοιχτού κώδικα';

  @override
  String get licensesRowSub => 'Γραμματοσειρά Inter, Flutter και βιβλιοθήκες';

  @override
  String get settingsSectionDanger => 'Ζώνη κινδύνου';

  @override
  String get eraseRowTitle => 'Διαγραφή όλων των δεδομένων';

  @override
  String get eraseRowSub => 'Διάγραψε τα πάντα και ξεκίνα από την αρχή';

  @override
  String get eraseConfirmTitle => 'Διαγραφή όλων των δεδομένων;';

  @override
  String get eraseConfirmBody =>
      'Προφίλ, κινήσεις, προϋπολογισμοί, κατηγορίες, συμβάντα εφαρμογής, φωτογραφία, κωδικός, κλειδιά API, προτιμήσεις και καταγραφές θα διαγραφούν από αυτή τη συσκευή.\n\nΤα αρχεία που έχεις εξαγάγει και τα συμβάντα στα ημερολόγια του τηλεφώνου θα μείνουν. Αν θέλεις αντίγραφο, κάνε πρώτα εξαγωγή.';

  @override
  String get eraseVerifyTitle =>
      'Γράψε τον κωδικό για να διαγράψεις τα δεδομένα';

  @override
  String get eraseFinalTitle => 'Αυτό δεν αναιρείται';

  @override
  String get eraseFinalBody =>
      'Τα δεδομένα δεν θα μπορούν να ανακτηθούν. Θέλεις να τα διαγράψεις οριστικά;';

  @override
  String get eraseFinalAction => 'Διαγραφή όλων';

  @override
  String get currencyCommonHeading => 'ΤΑ ΠΙΟ ΣΥΝΗΘΙΣΜΕΝΑ';

  @override
  String get currencyAllHeading => 'ΟΛΑ ΤΑ ΝΟΜΙΣΜΑΤΑ';

  @override
  String get currencySearchHint => 'Αναζήτηση νομίσματος ή χώρας';

  @override
  String get currencySearchEmpty => 'Δεν βρέθηκε νόμισμα.';

  @override
  String get currencyNoConversionNote =>
      'Τα ποσά που έχουν ήδη αποθηκευτεί δεν μετατρέπονται.';

  @override
  String get calendarTypeEvent => 'Συμβάν';

  @override
  String get calendarTypeChecklist => 'Λίστα';

  @override
  String get calendarTypeEventSub =>
      'Αποθηκεύεται στο ημερολόγιο του τηλεφώνου, με ειδοποίηση.';

  @override
  String get calendarTypeChecklistSub =>
      'Μένει μόνο σε αυτή την εφαρμογή και μπορείς να τσεκάρεις τα στοιχεία. Δεν στέλνει ειδοποιήσεις.';

  @override
  String get calendarReminderRow => 'Ειδοποίηση';

  @override
  String get calendarReminderNone => 'Καμία';

  @override
  String get calendarReminderAtTime => 'Την ώρα του συμβάντος';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count λεπτά πριν';
  }

  @override
  String get calendarReminderHourBefore => '1 ώρα πριν';

  @override
  String get calendarReminderDayBefore => '1 ημέρα πριν';

  @override
  String get calendarReminderDayBeforeAt9 => 'Την προηγούμενη, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Αποθηκεύτηκε στο ημερολόγιο $name';
  }

  @override
  String get calendarErrorPermission =>
      'Για να αποθηκευτεί το συμβάν στο τηλέφωνο χρειάζεται πρόσβαση στο ημερολόγιο. Επίτρεψέ την ή διάλεξε Λίστα.';

  @override
  String get calendarErrorSave =>
      'Το ημερολόγιο του τηλεφώνου δεν δέχτηκε την αλλαγή. Δοκίμασε ξανά ή κάν\' την στην εφαρμογή ημερολογίου.';

  @override
  String get betaDialogTitle => 'Έκδοση beta';

  @override
  String get betaDialogBody =>
      'Το Diamond-Aevum είναι ακόμη υπό ανάπτυξη: κάποια πράγματα μπορεί να αλλάξουν ή να μη λειτουργούν τέλεια. Για ασφάλεια, κάνε πού και πού εξαγωγή των δεδομένων σου από τις Ρυθμίσεις.';

  @override
  String get aiKeyCheckingTitle => 'Δοκιμή κλειδιού…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Στέλνεται ένα μικρό δοκιμαστικό αίτημα ($provider).';
  }

  @override
  String get aiKeyWorkingTitle => 'Το κλειδί λειτουργεί';

  @override
  String aiKeyWorkingBody(String provider) {
    return 'Λήφθηκε απάντηση ($provider). Μπορείς πλέον να σαρώνεις αποδείξεις.';
  }

  @override
  String get aiKeyQuotaTitle => 'Έγκυρο κλειδί, συμπληρώθηκε το όριο';

  @override
  String aiKeyQuotaBody(String company) {
    return 'Η $company αναγνωρίζει το κλειδί, αλλά τα διαθέσιμα αιτήματα τελείωσαν προς το παρόν. Αποθηκεύτηκε: δοκίμασε αργότερα.';
  }

  @override
  String get aiKeyRejectedTitle => 'Το κλειδί δεν λειτουργεί';

  @override
  String aiKeyRejectedBody(String company) {
    return 'Η $company το απέρριψε, οπότε δεν αποθηκεύτηκε. Έλεγξε ότι το αντέγραψες ολόκληρο.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Δεν μπορώ να το ελέγξω';

  @override
  String aiKeyUnreachableBody(String provider) {
    return 'Καμία απάντηση ($provider). Έλεγξε τη σύνδεση και δοκίμασε ξανά.';
  }

  @override
  String get aiKeyFixAction => 'Διόρθωση κλειδιού';

  @override
  String get aiKeyRetryAction => 'Δοκίμασε ξανά';

  @override
  String get aiKeySaveAnywayAction => 'Αποθήκευση χωρίς έλεγχο';

  @override
  String get checklistNewTitle => 'Νέα λίστα';

  @override
  String get checklistEditTitle => 'Επεξεργασία λίστας';

  @override
  String get checklistTitleHint => 'Π.χ. ψώνια, λογαριασμοί για πληρωμή...';

  @override
  String get checklistItemsLabel => 'Στοιχεία';

  @override
  String checklistItemHint(int number) {
    return 'Στοιχείο $number';
  }

  @override
  String get checklistAddItem => 'Προσθήκη στοιχείου';

  @override
  String get paydayReminderRow => 'Ειδοποίηση μισθού';

  @override
  String get paydayReminderRowSub => 'Γύρω στις 9:00 την ημέρα του μισθού';

  @override
  String get paydayReminderTitle => 'Σήμερα είναι η ημέρα του μισθού';

  @override
  String get paydayReminderBody =>
      'Ξεκινά νέα περίοδος. Όταν έρθει, κατέγραψε το έσοδο.';

  @override
  String get notificationsBenefitReceipt =>
      'Ειδοποίηση όταν διαβαστεί μια απόδειξη';

  @override
  String get paydaySnoozeAction => 'Υπενθύμιση το βράδυ';

  @override
  String get paydaySnoozedLabel => 'Θα σου το θυμίσω απόψε γύρω στις 20:00.';

  @override
  String get paydayCardAdd => 'Καταγραφή εσόδου';

  @override
  String get paydayEveningTitle => 'Ήρθε ο μισθός;';

  @override
  String get paydayEveningBody => 'Αν ήρθε, κατέγραψε το έσοδο.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Όταν σαρώνεις μια απόδειξη, η φωτογραφία φεύγει από το τηλέφωνό σου και στέλνεται απευθείας μέσω HTTPS στο API της Anthropic με το προσωπικό σου κλειδί API.\n• Η εφαρμογή δεν χρησιμοποιεί ενδιάμεσους διακομιστές: τα δεδομένα και το κλειδί σου μένουν αποθηκευμένα μόνο στη συσκευή σου.\n• Πριν τη φωτογραφία, κάλυψε περιττά ευαίσθητα στοιχεία (π.χ. τον αριθμό της κάρτας).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Πώς χρησιμοποιεί η $company τις φωτογραφίες';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Σύμφωνα με τους εμπορικούς όρους της Anthropic, τα δεδομένα που στέλνονται μέσω API δεν χρησιμοποιούνται για εκπαίδευση των μοντέλων, εκτός αν συμφωνήσεις.\n• Η Anthropic τα κρατά συνήθως 30 ημέρες, και περισσότερο μόνο σε ειδικές περιπτώσεις, όπως νομικές υποχρεώσεις ή κατάχρηση.\n• Η υπηρεσία είναι επί πληρωμή: το κόστος χρεώνεται στον λογαριασμό σου Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Όταν σαρώνεις μια απόδειξη, η φωτογραφία φεύγει από το τηλέφωνό σου και στέλνεται απευθείας μέσω HTTPS στο API της OpenAI με το προσωπικό σου κλειδί API.\n• Η εφαρμογή δεν χρησιμοποιεί ενδιάμεσους διακομιστές: τα δεδομένα και το κλειδί σου μένουν αποθηκευμένα μόνο στη συσκευή σου.\n• Πριν τη φωτογραφία, κάλυψε περιττά ευαίσθητα στοιχεία (π.χ. τον αριθμό της κάρτας).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Σύμφωνα με τους εμπορικούς όρους της OpenAI, τα δεδομένα που στέλνονται μέσω API δεν χρησιμοποιούνται για εκπαίδευση των μοντέλων, εκτός αν συμφωνήσεις.\n• Η OpenAI τα κρατά συνήθως 30 ημέρες, και περισσότερο μόνο σε ειδικές περιπτώσεις, όπως νομικές υποχρεώσεις ή κατάχρηση.\n• Η υπηρεσία είναι επί πληρωμή: το κόστος χρεώνεται στον λογαριασμό σου OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Διάβασε τους όρους ($company)';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Είμαι τουλάχιστον 18 ετών, αποδέχομαι τους όρους της $company και κατανοώ ότι οι φωτογραφίες των αποδείξεων στέλνονται από τη συσκευή μου στην $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Ενεργοποίηση $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Έγκυρο κλειδί, χωρίς πίστωση';

  @override
  String aiKeyNoCreditBody(String company) {
    return 'Η $company αναγνωρίζει το κλειδί, αλλά ο λογαριασμός σου δεν έχει πίστωση. Αποθηκεύτηκε: πρόσθεσε πίστωση για να σαρώσεις.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Η πίστωση του λογαριασμού σου $company τελείωσε. Πρόσθεσε κι άλλη ή διάλεξε άλλη επιλογή.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Το μοντέλο δεν υπάρχει πια στον διακομιστή ή δεν διαβάζει εικόνες. Έλεγξέ το στις Ρυθμίσεις → Για προχωρημένους.';

  @override
  String get localModelName => 'Τοπικό μοντέλο';

  @override
  String get localModelShort => 'Τοπικό';

  @override
  String get localModelRowSub => 'Για ειδικούς: μια AI στον υπολογιστή σου';

  @override
  String get localModelIntro =>
      'Χρησιμοποίησε ένα μοντέλο που τρέχει στον υπολογιστή, τον διακομιστή ή το τηλέφωνό σου. Η φωτογραφία πηγαίνει μόνο στη διεύθυνση που γράφεις εδώ.';

  @override
  String get localModelHelp =>
      'Λειτουργεί με Ollama, LM Studio, llama.cpp και άλλα προγράμματα συμβατά με το API της OpenAI. Το μοντέλο πρέπει να διαβάζει εικόνες. Το τηλέφωνο και ο υπολογιστής πρέπει να είναι στο ίδιο δίκτυο, και το πρόγραμμα να δέχεται συνδέσεις από το δίκτυο (στο Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Διεύθυνση διακομιστή';

  @override
  String get localModelKeyLabel => 'Κλειδί API (προαιρετικό)';

  @override
  String get localModelModelLabel => 'Μοντέλο';

  @override
  String get localModelModelHint => 'Όνομα μοντέλου';

  @override
  String get localModelFindAction => 'Εύρεση μοντέλων';

  @override
  String get localModelNoneFound =>
      'Ο διακομιστής απαντά, αλλά δεν έχει μοντέλα. Κατέβασε ένα ή γράψε το όνομα.';

  @override
  String get localModelAddressInvalid =>
      'Μη έγκυρη διεύθυνση. Παράδειγμα: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Εκτός του οικιακού δικτύου χρειάζεται διεύθυνση https, αλλιώς οι φωτογραφίες θα ταξίδευαν απροστάτευτες.';

  @override
  String get localModelCheckingTitle => 'Δοκιμή μοντέλου…';

  @override
  String get localModelCheckingBody =>
      'Η πρώτη εκκίνηση μπορεί να πάρει λίγα λεπτά.';

  @override
  String get localModelWorkingTitle => 'Το μοντέλο λειτουργεί';

  @override
  String get localModelFailedTitle => 'Το μοντέλο δεν απαντά σωστά';

  @override
  String get localModelUnreachableTitle =>
      'Ο διακομιστής δεν είναι προσβάσιμος';

  @override
  String get localModelUnreachableBody =>
      'Έλεγξε ότι το πρόγραμμα είναι ανοιχτό, η διεύθυνση σωστή και το τηλέφωνο στο ίδιο δίκτυο.';

  @override
  String get localModelKeyRejected => 'Ο διακομιστής απέρριψε το κλειδί API.';

  @override
  String get localModelMissing =>
      'Ο διακομιστής δεν γνωρίζει αυτό το μοντέλο. Έλεγξε το όνομα ή τη διεύθυνση.';

  @override
  String get localModelNoVision =>
      'Αυτό το μοντέλο δεν διαβάζει εικόνες. Διάλεξε ένα που μπορεί.';

  @override
  String get localModelIncompatible =>
      'Η εφαρμογή δεν κατάλαβε την απάντηση του διακομιστή.';

  @override
  String get localModelFixAction => 'Επεξεργασία στοιχείων';

  @override
  String get localModelRemoveAction => 'Αφαίρεση μοντέλου';

  @override
  String get localModelSavedToast => 'Το τοπικό μοντέλο αποθηκεύτηκε';

  @override
  String get localModelRemovedToast => 'Το τοπικό μοντέλο αφαιρέθηκε';

  @override
  String get importTitle => 'Εισαγωγή κινήσεων';

  @override
  String get importReading => 'Ανάγνωση αρχείου…';

  @override
  String get importSaving => 'Αποθήκευση κινήσεων…';

  @override
  String importFoundTitle(int count) {
    return '$count κινήσεις για εισαγωγή';
  }

  @override
  String get importNothingTitle => 'Τίποτα νέο για εισαγωγή';

  @override
  String importPeriod(String start, String end) {
    return 'Από $start έως $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Έσοδα ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Έξοδα ($count)';
  }

  @override
  String get importSkippedTitle => 'Γραμμές που παραλείφθηκαν';

  @override
  String get importSkippedDuplicates => 'Υπάρχουν ήδη στην εφαρμογή';

  @override
  String get importSkippedTransfers => 'Μεταφορές μεταξύ των λογαριασμών σου';

  @override
  String get importSkippedUnfinished =>
      'Σε εκκρεμότητα, ακυρωμένες ή απορριφθείσες';

  @override
  String get importSkippedUnreadable => 'Χωρίς έγκυρη ημερομηνία ή ποσό';

  @override
  String get importForeignTitle => 'Συμπερίληψη ποσών σε άλλα νομίσματα';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count κινήσεις σε $currencies. Ο αριθμός μένει ίδιος, χωρίς μετατροπή.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Δημιουργία κατηγοριών που λείπουν ($count)';
  }

  @override
  String get importMonthFirst => 'Ο μήνας είναι πριν από την ημέρα';

  @override
  String get importMonthFirstSub =>
      'Οι ημερομηνίες του αρχείου διαβάζονται με δύο τρόπους: έλεγξε την παραπάνω περίοδο.';

  @override
  String get importColumnsTitle => 'Στήλες αρχείου';

  @override
  String get importColumnsHint =>
      'Αν κάτι δεν ταιριάζει, πάτησε μια γραμμή και διάλεξε τη σωστή στήλη.';

  @override
  String get importColumnsNeeded =>
      'Δεν αναγνωρίστηκαν όλες οι στήλες. Διάλεξε τουλάχιστον ημερομηνία και ποσό.';

  @override
  String get importColumnNone => 'Καμία';

  @override
  String importColumnNumber(int number) {
    return 'Στήλη $number';
  }

  @override
  String get importFieldDate => 'Ημερομηνία';

  @override
  String get importFieldAmount => 'Ποσό';

  @override
  String get importFieldIncome => 'Ποσό εσόδων';

  @override
  String get importFieldExpense => 'Ποσό εξόδων';

  @override
  String get importFieldType => 'Έσοδο ή έξοδο';

  @override
  String get importFieldCategory => 'Κατηγορία';

  @override
  String get importFieldNote => 'Σημείωση';

  @override
  String get importFieldCurrency => 'Νόμισμα';

  @override
  String get importAction => 'Εισαγωγή';

  @override
  String get importDoneTitle => 'Η εισαγωγή ολοκληρώθηκε';

  @override
  String get importErrorTitle => 'Το αρχείο δεν διαβάζεται';

  @override
  String get importErrorOldExcel =>
      'Είναι παλιό αρχείο Excel (.xls) ή προστατεύεται με κωδικό. Άνοιξέ το με Excel, Google Sheets ή LibreOffice, αποθήκευσέ το ως .xlsx ή CSV και δοκίμασε ξανά.';

  @override
  String get importErrorEmpty => 'Το αρχείο είναι κενό ή μεγαλύτερο από 20 MB.';

  @override
  String get importErrorUnreadable =>
      'Το περιεχόμενο δεν είναι πίνακας που γνωρίζει η εφαρμογή. Χρειάζεται αρχείο CSV, Excel (.xlsx) ή OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Αποστολή σχολίων';

  @override
  String get feedbackRowSub => 'Ανάφερε ένα πρόβλημα ή πρότεινε μια λειτουργία';

  @override
  String get languageSearchHint => 'Αναζήτηση γλώσσας';

  @override
  String get languageSearchEmpty => 'Δεν βρέθηκε γλώσσα.';

  @override
  String get amountsHiddenToast => 'Τα δεδομένα κρύφτηκαν';

  @override
  String get amountsShownToast => 'Τα δεδομένα φαίνονται';

  @override
  String get helpRowTitle => 'Πώς λειτουργεί η εφαρμογή';

  @override
  String get helpRowSub => 'Τα βασικά, με απλά λόγια';

  @override
  String get helpCycleTitle => 'Από μισθό σε μισθό';

  @override
  String get helpCycleBody =>
      'Διάλεξε την ημέρα που πληρώνεσαι. Αν είναι 27, για την εφαρμογή ο μήνας πάει από τις 27 ως τις 26. Το μεγάλο ποσό στην καρτέλα «Αρχική» είναι αυτό που σου μένει: έσοδα μείον έξοδα.';

  @override
  String get helpMoneyTitle => 'Έσοδα και έξοδα';

  @override
  String get helpMoneyBody =>
      'Στην καρτέλα «Οικονομικά» πάτησε «Προσθήκη» και γράψε πόσα ξόδεψες ή πήρες. Στην καρτέλα «Γράφημα» βλέπεις πού πάνε τα χρήματα και μπορείς να βάλεις όριο σε κάθε κατηγορία.';

  @override
  String get helpReceiptsTitle => 'Αποδείξεις';

  @override
  String get helpReceiptsBody =>
      'Φωτογράφισε μια απόδειξη και η εφαρμογή προσπαθεί να γράψει μόνη της ποσό, ημερομηνία και κατάστημα. Μπορεί να κάνει λάθος: έλεγχε πάντα πριν από την αποθήκευση.';

  @override
  String get helpCalendarTitle => 'Συμβάντα και λίστες';

  @override
  String get helpCalendarBody =>
      'Στην καρτέλα «Ημερολόγιο» βλέπεις πόσα ξόδεψες κάθε μέρα, σημειώνεις συμβάντα και φτιάχνεις λίστες για τσεκάρισμα.';

  @override
  String get helpDataTitle => 'Πού είναι τα δεδομένα σου';

  @override
  String get helpDataBody =>
      'Μόνο σε αυτό το τηλέφωνο, χωρίς λογαριασμό. Αν χάσεις το τηλέφωνο ή διαγράψεις την εφαρμογή, χάνεις και τα δεδομένα: κράτα πού και πού ένα αντίγραφο με «Εξαγωγή δεδομένων».';

  @override
  String get usageRowTitle => 'Μέτρηση ενεργών χρηστών';

  @override
  String get usageRowSub =>
      'Μετρά ποιοι χρησιμοποιούν την εφαρμογή, χωρίς όνομα ή ποσά';

  @override
  String get usageStepTitle =>
      'Να σε μετρήσουμε σε όσους χρησιμοποιούν την εφαρμογή;';

  @override
  String get usageStepSubtitle =>
      'Έτσι ξέρουμε μόνο πόσοι χρησιμοποιούν το Diamond-Aevum. Τίποτα άλλο.';

  @override
  String get usageSentTitle => 'Τι στέλνεται, μία φορά την ημέρα';

  @override
  String get usageSentBody =>
      'Μόνο ότι η εφαρμογή άνοιξε και, την πρώτη φορά, ότι είναι νέα εγκατάσταση.';

  @override
  String get usageNotSentTitle => 'Τι δεν στέλνεται';

  @override
  String get usageNotSentBody =>
      'Όνομα, email, ποσά, κινήσεις, συμβάντα και ό,τι κάνεις στην εφαρμογή.';

  @override
  String get usageChangeNote =>
      'Μπορείς να αλλάξεις γνώμη όποτε θέλεις: Ρυθμίσεις → Απόρρητο.';

  @override
  String get usageAccept => 'Ναι, μετρήστε με';

  @override
  String get usageDecline => 'Όχι, ευχαριστώ';

  @override
  String get feedbackIntro => 'Το μήνυμα φτάνει ιδιωτικά στον δημιουργό.';

  @override
  String get feedbackMessageLabel => 'Μήνυμα';

  @override
  String get feedbackMessageHint => 'Τι δεν λειτουργεί ή τι θα ήθελες;';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Μόνο αν θέλεις απάντηση';

  @override
  String feedbackAttached(String details) {
    return 'Μαζί με το μήνυμα στέλνονται η γλώσσα, η έκδοση της εφαρμογής και το σύστημα: $details.';
  }

  @override
  String get feedbackSend => 'Αποστολή';

  @override
  String get feedbackSentTitle => 'Ευχαριστούμε!';

  @override
  String get feedbackSentBody => 'Το μήνυμα έφτασε.';

  @override
  String get feedbackErrorEmail => 'Έλεγξε το email: φαίνεται λάθος.';

  @override
  String get feedbackErrorTooMany =>
      'Πάρα πολλά μηνύματα σε λίγη ώρα. Δοκίμασε ξανά σε λίγα λεπτά.';

  @override
  String get feedbackErrorFailed =>
      'Δεν στάλθηκε. Το κείμενο είναι ακόμα εδώ: έλεγξε τη σύνδεση και δοκίμασε ξανά.';

  @override
  String get recurringTitle => 'Επαναλαμβανόμενες πληρωμές';

  @override
  String get recurringIntro =>
      'Ενοίκιο, συνδρομές, λογαριασμοί: γράψε τα μία φορά και τη σωστή μέρα η εφαρμογή τα προσθέτει μόνη της στις κινήσεις. Δεν μετακινούνται χρήματα, απλώς οι λογαριασμοί σου μένουν ενημερωμένοι.';

  @override
  String get recurringNoteHint => 'Π.χ. Ενοίκιο';

  @override
  String get recurringEveryLabel => 'Επαναλαμβάνεται';

  @override
  String get repeatWeek => 'Κάθε εβδομάδα';

  @override
  String get repeatMonth => 'Κάθε μήνα';

  @override
  String get repeatTwoMonths => 'Κάθε 2 μήνες';

  @override
  String get repeatThreeMonths => 'Κάθε 3 μήνες';

  @override
  String get repeatYear => 'Κάθε χρόνο';

  @override
  String get recurringNextLabel => 'Επόμενη φορά';

  @override
  String get recurringDeleteNote =>
      'Οι κινήσεις που έχουν ήδη προστεθεί μένουν.';

  @override
  String recurringUpcoming(String amount) {
    return 'Εκκρεμούν πριν από τον μισθό: $amount';
  }

  @override
  String get widgetDescription => 'Πόσα σου μένουν ως τον επόμενο μισθό';

  @override
  String get widgetStale => 'Άνοιξε την εφαρμογή για ενημέρωση';

  @override
  String get securityWidgetRow => 'Εμφάνιση ποσών στο widget';

  @override
  String get securityWidgetSub =>
      'Αν είναι ανενεργό, το widget δείχνει τελείες: διαβάζεται και χωρίς κωδικό';

  @override
  String get helpRecurringTitle => 'Επαναλαμβανόμενες πληρωμές';

  @override
  String get helpRecurringBody =>
      'Στα Οικονομικά άνοιξε τις επαναλαμβανόμενες πληρωμές και γράψε ό,τι πληρώνεις πάντα ίδιο, όπως το ενοίκιο. Τη σωστή μέρα η εφαρμογή το προσθέτει μόνη της.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Κράτα πατημένη την αρχική οθόνη του τηλεφώνου, διάλεξε Widget και ψάξε το Diamond Aevum: βλέπεις πόσα σου μένουν χωρίς να ανοίξεις την εφαρμογή.';

  @override
  String widgetPayday(String days) {
    return '$days ως τον μισθό';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Εκκρεμούν $amount';
  }

  @override
  String get emailRowSub => 'Ή γράψε ένα email';

  @override
  String get emailCopiedToast => 'Η διεύθυνση email αντιγράφηκε';
}
