import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('el'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
  ];

  /// No description provided for @appName.
  ///
  /// In it, this message translates to:
  /// **'Diamond-Aevum'**
  String get appName;

  /// No description provided for @navFinance.
  ///
  /// In it, this message translates to:
  /// **'Finanza'**
  String get navFinance;

  /// No description provided for @navBudget.
  ///
  /// In it, this message translates to:
  /// **'Grafico'**
  String get navBudget;

  /// No description provided for @navHome.
  ///
  /// In it, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCalendar.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get navCalendar;

  /// No description provided for @navSettings.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get navSettings;

  /// No description provided for @commonCancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get commonSave;

  /// No description provided for @commonAdd.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi'**
  String get commonAdd;

  /// No description provided for @commonEdit.
  ///
  /// In it, this message translates to:
  /// **'Modifica'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get commonDelete;

  /// No description provided for @commonContinue.
  ///
  /// In it, this message translates to:
  /// **'Continua'**
  String get commonContinue;

  /// No description provided for @commonBack.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get commonBack;

  /// No description provided for @commonDone.
  ///
  /// In it, this message translates to:
  /// **'Fatto'**
  String get commonDone;

  /// No description provided for @commonOk.
  ///
  /// In it, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonOptional.
  ///
  /// In it, this message translates to:
  /// **'Opzionale'**
  String get commonOptional;

  /// No description provided for @commonIncome.
  ///
  /// In it, this message translates to:
  /// **'Entrate'**
  String get commonIncome;

  /// No description provided for @commonExpense.
  ///
  /// In it, this message translates to:
  /// **'Uscite'**
  String get commonExpense;

  /// No description provided for @commonIncomeSingle.
  ///
  /// In it, this message translates to:
  /// **'Entrata'**
  String get commonIncomeSingle;

  /// No description provided for @commonExpenseSingle.
  ///
  /// In it, this message translates to:
  /// **'Uscita'**
  String get commonExpenseSingle;

  /// No description provided for @commonBalance.
  ///
  /// In it, this message translates to:
  /// **'Saldo'**
  String get commonBalance;

  /// No description provided for @commonCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria'**
  String get commonCategory;

  /// No description provided for @commonCategories.
  ///
  /// In it, this message translates to:
  /// **'Categorie'**
  String get commonCategories;

  /// No description provided for @commonNote.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get commonNote;

  /// No description provided for @commonDate.
  ///
  /// In it, this message translates to:
  /// **'Data'**
  String get commonDate;

  /// No description provided for @commonNoData.
  ///
  /// In it, this message translates to:
  /// **'Nessun movimento in questo ciclo'**
  String get commonNoData;

  /// No description provided for @wizardWelcomeTitle.
  ///
  /// In it, this message translates to:
  /// **'Benvenuto'**
  String get wizardWelcomeTitle;

  /// No description provided for @wizardWelcomeSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Segna quanto entra e quanto esce, e vedi quanto ti resta fino al prossimo stipendio.'**
  String get wizardWelcomeSubtitle;

  /// No description provided for @wizardStart.
  ///
  /// In it, this message translates to:
  /// **'Inizia configurazione'**
  String get wizardStart;

  /// No description provided for @wizardStepIdentityTitle.
  ///
  /// In it, this message translates to:
  /// **'Come ti chiami?'**
  String get wizardStepIdentityTitle;

  /// No description provided for @wizardStepIdentitySubtitle.
  ///
  /// In it, this message translates to:
  /// **'Il tuo nome e cognome restano salvati solo sul tuo dispositivo.'**
  String get wizardStepIdentitySubtitle;

  /// No description provided for @wizardFirstName.
  ///
  /// In it, this message translates to:
  /// **'Nome'**
  String get wizardFirstName;

  /// No description provided for @wizardLastName.
  ///
  /// In it, this message translates to:
  /// **'Cognome'**
  String get wizardLastName;

  /// No description provided for @wizardFirstNameHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Stefano'**
  String get wizardFirstNameHint;

  /// No description provided for @wizardLastNameHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Rossi'**
  String get wizardLastNameHint;

  /// No description provided for @wizardStepGenderTitle.
  ///
  /// In it, this message translates to:
  /// **'Come ti identifichi?'**
  String get wizardStepGenderTitle;

  /// No description provided for @wizardStepGenderSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Un passaggio rapido e facoltativo per personalizzare il tuo profilo.'**
  String get wizardStepGenderSubtitle;

  /// No description provided for @wizardStepBirthTitle.
  ///
  /// In it, this message translates to:
  /// **'Quando sei nato?'**
  String get wizardStepBirthTitle;

  /// No description provided for @wizardStepBirthSubtitle.
  ///
  /// In it, this message translates to:
  /// **'La tua data di nascita resta privata e salvata solo sul dispositivo.'**
  String get wizardStepBirthSubtitle;

  /// No description provided for @wizardStepPaydayTitle.
  ///
  /// In it, this message translates to:
  /// **'Quando arriva lo stipendio?'**
  String get wizardStepPaydayTitle;

  /// No description provided for @wizardStepPaydaySubtitle.
  ///
  /// In it, this message translates to:
  /// **'L\'app conta da uno stipendio all\'altro, non dal 1° al 31. Così vedi quanto puoi spendere davvero.'**
  String get wizardStepPaydaySubtitle;

  /// No description provided for @wizardStepAppearanceTitle.
  ///
  /// In it, this message translates to:
  /// **'Scegli la luminosità'**
  String get wizardStepAppearanceTitle;

  /// No description provided for @wizardStepAppearanceSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Puoi cambiare tra chiaro, scuro o automatico in qualsiasi momento.'**
  String get wizardStepAppearanceSubtitle;

  /// No description provided for @wizardGender.
  ///
  /// In it, this message translates to:
  /// **'Sesso'**
  String get wizardGender;

  /// No description provided for @wizardGenderMale.
  ///
  /// In it, this message translates to:
  /// **'Maschio'**
  String get wizardGenderMale;

  /// No description provided for @wizardGenderFemale.
  ///
  /// In it, this message translates to:
  /// **'Femmina'**
  String get wizardGenderFemale;

  /// No description provided for @wizardGenderPreferNot.
  ///
  /// In it, this message translates to:
  /// **'Preferisco non dirlo'**
  String get wizardGenderPreferNot;

  /// No description provided for @wizardBirthDate.
  ///
  /// In it, this message translates to:
  /// **'Data di nascita'**
  String get wizardBirthDate;

  /// No description provided for @wizardBirthDateSelect.
  ///
  /// In it, this message translates to:
  /// **'Seleziona data'**
  String get wizardBirthDateSelect;

  /// No description provided for @wizardEmail.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get wizardEmail;

  /// No description provided for @wizardEmailHint.
  ///
  /// In it, this message translates to:
  /// **'nome@esempio.it'**
  String get wizardEmailHint;

  /// No description provided for @wizardStepIncomeTitle.
  ///
  /// In it, this message translates to:
  /// **'Entrate e stipendio'**
  String get wizardStepIncomeTitle;

  /// No description provided for @wizardStepIncomeSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scegli il giorno in cui vieni pagato: da lì l\'app comincia a contare ogni mese.'**
  String get wizardStepIncomeSubtitle;

  /// No description provided for @wizardMainIncomeSource.
  ///
  /// In it, this message translates to:
  /// **'Entrata principale'**
  String get wizardMainIncomeSource;

  /// No description provided for @wizardEstimatedIncome.
  ///
  /// In it, this message translates to:
  /// **'Stipendio mensile stimato'**
  String get wizardEstimatedIncome;

  /// No description provided for @wizardPaydayHelper.
  ///
  /// In it, this message translates to:
  /// **'Il tuo ciclo mensile partirà ogni mese dal giorno {day}.'**
  String wizardPaydayHelper(int day);

  /// No description provided for @wizardCurrency.
  ///
  /// In it, this message translates to:
  /// **'Valuta'**
  String get wizardCurrency;

  /// No description provided for @wizardStepSpendingTitle.
  ///
  /// In it, this message translates to:
  /// **'In cosa spendi di più?'**
  String get wizardStepSpendingTitle;

  /// No description provided for @wizardStepSpendingSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Seleziona le tue categorie di spesa più frequenti: potrai sempre modificarle.'**
  String get wizardStepSpendingSubtitle;

  /// No description provided for @wizardFinish.
  ///
  /// In it, this message translates to:
  /// **'Entra in Diamond-Aevum'**
  String get wizardFinish;

  /// No description provided for @incomeSourceSalary.
  ///
  /// In it, this message translates to:
  /// **'Stipendio'**
  String get incomeSourceSalary;

  /// No description provided for @incomeSourceFreelance.
  ///
  /// In it, this message translates to:
  /// **'Libera professione'**
  String get incomeSourceFreelance;

  /// No description provided for @incomeSourceBusiness.
  ///
  /// In it, this message translates to:
  /// **'Attività propria'**
  String get incomeSourceBusiness;

  /// No description provided for @incomeSourcePension.
  ///
  /// In it, this message translates to:
  /// **'Pensione'**
  String get incomeSourcePension;

  /// No description provided for @incomeSourceOther.
  ///
  /// In it, this message translates to:
  /// **'Altro'**
  String get incomeSourceOther;

  /// No description provided for @homeGreeting.
  ///
  /// In it, this message translates to:
  /// **'Ciao, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeCycleNet.
  ///
  /// In it, this message translates to:
  /// **'Disponibilità'**
  String get homeCycleNet;

  /// No description provided for @homeVsLastMonth.
  ///
  /// In it, this message translates to:
  /// **'Rispetto al mese scorso'**
  String get homeVsLastMonth;

  /// No description provided for @homeNextPaydayLabel.
  ///
  /// In it, this message translates to:
  /// **'Prossimo stipendio'**
  String get homeNextPaydayLabel;

  /// No description provided for @commonDaysShort.
  ///
  /// In it, this message translates to:
  /// **'{days} gg'**
  String commonDaysShort(int days);

  /// No description provided for @homeQuickAddEvent.
  ///
  /// In it, this message translates to:
  /// **'Evento'**
  String get homeQuickAddEvent;

  /// No description provided for @homeTodayAgenda.
  ///
  /// In it, this message translates to:
  /// **'Oggi in calendario'**
  String get homeTodayAgenda;

  /// No description provided for @homeNoEventsToday.
  ///
  /// In it, this message translates to:
  /// **'Nessun impegno programmato oggi.'**
  String get homeNoEventsToday;

  /// No description provided for @homeRecentCategories.
  ///
  /// In it, this message translates to:
  /// **'Ultime categorie usate'**
  String get homeRecentCategories;

  /// No description provided for @homeCategoryUsage.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, one{1 movimento} other{{count} movimenti}} · {date}'**
  String homeCategoryUsage(int count, String date);

  /// No description provided for @homeSeeAll.
  ///
  /// In it, this message translates to:
  /// **'Vedi tutto'**
  String get homeSeeAll;

  /// No description provided for @homeNoMovements.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi manualmente la tua prima entrata o spesa per iniziare.'**
  String get homeNoMovements;

  /// No description provided for @financeTitle.
  ///
  /// In it, this message translates to:
  /// **'Finanza'**
  String get financeTitle;

  /// No description provided for @financeViewTitle.
  ///
  /// In it, this message translates to:
  /// **'Vista di Finanza'**
  String get financeViewTitle;

  /// No description provided for @financeViewColumns.
  ///
  /// In it, this message translates to:
  /// **'Colonne'**
  String get financeViewColumns;

  /// No description provided for @financeViewColumnsSub.
  ///
  /// In it, this message translates to:
  /// **'Entrate e uscite a confronto'**
  String get financeViewColumnsSub;

  /// No description provided for @financeViewTrend.
  ///
  /// In it, this message translates to:
  /// **'Andamento'**
  String get financeViewTrend;

  /// No description provided for @financeViewTrendSub.
  ///
  /// In it, this message translates to:
  /// **'Quanto ti resta, giorno per giorno'**
  String get financeViewTrendSub;

  /// No description provided for @financeViewDays.
  ///
  /// In it, this message translates to:
  /// **'Giorni'**
  String get financeViewDays;

  /// No description provided for @financeViewDaysSub.
  ///
  /// In it, this message translates to:
  /// **'In quali giorni spendi di più'**
  String get financeViewDaysSub;

  /// No description provided for @financeViewCompact.
  ///
  /// In it, this message translates to:
  /// **'Essenziale'**
  String get financeViewCompact;

  /// No description provided for @financeViewCompactSub.
  ///
  /// In it, this message translates to:
  /// **'Senza grafico, subito i movimenti'**
  String get financeViewCompactSub;

  /// No description provided for @financeTrendLeft.
  ///
  /// In it, this message translates to:
  /// **'Ti restano'**
  String get financeTrendLeft;

  /// No description provided for @financeTrendToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get financeTrendToday;

  /// No description provided for @financeDaysTitle.
  ///
  /// In it, this message translates to:
  /// **'Uscite giorno per giorno'**
  String get financeDaysTitle;

  /// No description provided for @financeDaysLess.
  ///
  /// In it, this message translates to:
  /// **'Meno'**
  String get financeDaysLess;

  /// No description provided for @financeDaysMore.
  ///
  /// In it, this message translates to:
  /// **'Più spese'**
  String get financeDaysMore;

  /// No description provided for @financeTrendPayday.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, one{1 giorno al prossimo stipendio} other{{count} giorni al prossimo stipendio}}'**
  String financeTrendPayday(int count);

  /// No description provided for @financeCycleLabel.
  ///
  /// In it, this message translates to:
  /// **'Ciclo stipendio'**
  String get financeCycleLabel;

  /// No description provided for @financeChartTitle.
  ///
  /// In it, this message translates to:
  /// **'Entrate e uscite a colonne'**
  String get financeChartTitle;

  /// No description provided for @financeTransactionsTitle.
  ///
  /// In it, this message translates to:
  /// **'Movimenti del ciclo'**
  String get financeTransactionsTitle;

  /// No description provided for @financeAddTransaction.
  ///
  /// In it, this message translates to:
  /// **'Nuovo movimento'**
  String get financeAddTransaction;

  /// No description provided for @financeEditTransaction.
  ///
  /// In it, this message translates to:
  /// **'Modifica movimento'**
  String get financeEditTransaction;

  /// No description provided for @financeNoteHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Supermercato, bolletta, stipendio...'**
  String get financeNoteHint;

  /// No description provided for @financeAllFilter.
  ///
  /// In it, this message translates to:
  /// **'Tutti'**
  String get financeAllFilter;

  /// No description provided for @budgetTitle.
  ///
  /// In it, this message translates to:
  /// **'Grafico'**
  String get budgetTitle;

  /// No description provided for @budgetTabBoth.
  ///
  /// In it, this message translates to:
  /// **'Entrambi'**
  String get budgetTabBoth;

  /// No description provided for @budgetTabExpenses.
  ///
  /// In it, this message translates to:
  /// **'Uscite'**
  String get budgetTabExpenses;

  /// No description provided for @budgetTabIncome.
  ///
  /// In it, this message translates to:
  /// **'Entrate'**
  String get budgetTabIncome;

  /// No description provided for @budgetDetailExpenses.
  ///
  /// In it, this message translates to:
  /// **'Dettaglio uscite'**
  String get budgetDetailExpenses;

  /// No description provided for @budgetDetailIncome.
  ///
  /// In it, this message translates to:
  /// **'Dettaglio entrate'**
  String get budgetDetailIncome;

  /// No description provided for @budgetTotalIncome.
  ///
  /// In it, this message translates to:
  /// **'Totale entrate'**
  String get budgetTotalIncome;

  /// No description provided for @budgetTotalExpenses.
  ///
  /// In it, this message translates to:
  /// **'Totale uscite'**
  String get budgetTotalExpenses;

  /// No description provided for @budgetSavingsRate.
  ///
  /// In it, this message translates to:
  /// **'Risparmio'**
  String get budgetSavingsRate;

  /// No description provided for @budgetManageCategories.
  ///
  /// In it, this message translates to:
  /// **'Gestisci categorie'**
  String get budgetManageCategories;

  /// No description provided for @budgetAddCategory.
  ///
  /// In it, this message translates to:
  /// **'Nuova categoria'**
  String get budgetAddCategory;

  /// No description provided for @budgetEditCategory.
  ///
  /// In it, this message translates to:
  /// **'Modifica categoria'**
  String get budgetEditCategory;

  /// No description provided for @budgetCategoryName.
  ///
  /// In it, this message translates to:
  /// **'Nome categoria'**
  String get budgetCategoryName;

  /// No description provided for @budgetCategoryColor.
  ///
  /// In it, this message translates to:
  /// **'Colore'**
  String get budgetCategoryColor;

  /// No description provided for @budgetCategoryIcon.
  ///
  /// In it, this message translates to:
  /// **'Icona'**
  String get budgetCategoryIcon;

  /// No description provided for @budgetNoExpensesCycle.
  ///
  /// In it, this message translates to:
  /// **'Nessuna uscita registrata in questo ciclo.'**
  String get budgetNoExpensesCycle;

  /// No description provided for @budgetNoIncomeCycle.
  ///
  /// In it, this message translates to:
  /// **'Nessuna entrata registrata in questo ciclo.'**
  String get budgetNoIncomeCycle;

  /// No description provided for @budgetPageTitle.
  ///
  /// In it, this message translates to:
  /// **'Budget'**
  String get budgetPageTitle;

  /// No description provided for @budgetPeriodCycle.
  ///
  /// In it, this message translates to:
  /// **'Ciclo di pagamento'**
  String get budgetPeriodCycle;

  /// No description provided for @budgetPeriodMonth.
  ///
  /// In it, this message translates to:
  /// **'Mese'**
  String get budgetPeriodMonth;

  /// No description provided for @budgetOverallTitle.
  ///
  /// In it, this message translates to:
  /// **'Riepilogo budget'**
  String get budgetOverallTitle;

  /// No description provided for @budgetEmptyHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca una categoria qui sotto per impostare il limite di spesa che vuoi rispettare.'**
  String get budgetEmptyHint;

  /// No description provided for @budgetRemainingLabel.
  ///
  /// In it, this message translates to:
  /// **'Rimanenti {amount}'**
  String budgetRemainingLabel(String amount);

  /// No description provided for @budgetExceededLabel.
  ///
  /// In it, this message translates to:
  /// **'Budget superato di {amount}'**
  String budgetExceededLabel(String amount);

  /// No description provided for @budgetCategoriesHeader.
  ///
  /// In it, this message translates to:
  /// **'Limiti per categoria'**
  String get budgetCategoriesHeader;

  /// No description provided for @budgetLimitAmountLabel.
  ///
  /// In it, this message translates to:
  /// **'Limite di spesa'**
  String get budgetLimitAmountLabel;

  /// No description provided for @budgetRemoveLimit.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi limite'**
  String get budgetRemoveLimit;

  /// No description provided for @budgetNoLimitSet.
  ///
  /// In it, this message translates to:
  /// **'Nessun limite'**
  String get budgetNoLimitSet;

  /// No description provided for @budgetTapToSetLimit.
  ///
  /// In it, this message translates to:
  /// **'Tocca per impostare un budget'**
  String get budgetTapToSetLimit;

  /// No description provided for @calendarTitle.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get calendarTitle;

  /// No description provided for @calendarViewYear.
  ///
  /// In it, this message translates to:
  /// **'Anno'**
  String get calendarViewYear;

  /// No description provided for @calendarAddEvent.
  ///
  /// In it, this message translates to:
  /// **'Nuovo evento'**
  String get calendarAddEvent;

  /// No description provided for @calendarEditEvent.
  ///
  /// In it, this message translates to:
  /// **'Modifica evento'**
  String get calendarEditEvent;

  /// No description provided for @calendarEventTitle.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get calendarEventTitle;

  /// No description provided for @calendarEventTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Pagamento affitto, palestra...'**
  String get calendarEventTitleHint;

  /// No description provided for @calendarEventTime.
  ///
  /// In it, this message translates to:
  /// **'Orario'**
  String get calendarEventTime;

  /// No description provided for @calendarPaydayMarker.
  ///
  /// In it, this message translates to:
  /// **'Giorno stipendio'**
  String get calendarPaydayMarker;

  /// No description provided for @calendarEventsForDay.
  ///
  /// In it, this message translates to:
  /// **'Impegni del giorno'**
  String get calendarEventsForDay;

  /// No description provided for @calendarMovementsForDay.
  ///
  /// In it, this message translates to:
  /// **'Movimenti del giorno'**
  String get calendarMovementsForDay;

  /// No description provided for @calendarNoEventsDay.
  ///
  /// In it, this message translates to:
  /// **'Nessun impegno in questa data.'**
  String get calendarNoEventsDay;

  /// No description provided for @settingsTitle.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get settingsTitle;

  /// No description provided for @settingsSectionProfile.
  ///
  /// In it, this message translates to:
  /// **'Profilo'**
  String get settingsSectionProfile;

  /// No description provided for @settingsSectionFinance.
  ///
  /// In it, this message translates to:
  /// **'Finanze'**
  String get settingsSectionFinance;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In it, this message translates to:
  /// **'Aspetto'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get settingsSectionLanguage;

  /// No description provided for @settingsSectionPermissions.
  ///
  /// In it, this message translates to:
  /// **'Autorizzazioni'**
  String get settingsSectionPermissions;

  /// No description provided for @settingsSectionAdvanced.
  ///
  /// In it, this message translates to:
  /// **'Avanzate'**
  String get settingsSectionAdvanced;

  /// No description provided for @settingsSectionInfo.
  ///
  /// In it, this message translates to:
  /// **'Info'**
  String get settingsSectionInfo;

  /// No description provided for @settingsCameraRow.
  ///
  /// In it, this message translates to:
  /// **'Fotocamera'**
  String get settingsCameraRow;

  /// No description provided for @settingsGalleryRow.
  ///
  /// In it, this message translates to:
  /// **'Galleria'**
  String get settingsGalleryRow;

  /// No description provided for @settingsAuthorRow.
  ///
  /// In it, this message translates to:
  /// **'Autore'**
  String get settingsAuthorRow;

  /// No description provided for @settingsLicenseRow.
  ///
  /// In it, this message translates to:
  /// **'Licenza'**
  String get settingsLicenseRow;

  /// No description provided for @settingsSectionDebug.
  ///
  /// In it, this message translates to:
  /// **'Strumenti di test (Debug)'**
  String get settingsSectionDebug;

  /// No description provided for @settingsEditProfile.
  ///
  /// In it, this message translates to:
  /// **'Modifica profilo'**
  String get settingsEditProfile;

  /// No description provided for @settingsPaydayRow.
  ///
  /// In it, this message translates to:
  /// **'Giorno dello stipendio'**
  String get settingsPaydayRow;

  /// No description provided for @financeChooseCategory.
  ///
  /// In it, this message translates to:
  /// **'Scegli una categoria'**
  String get financeChooseCategory;

  /// No description provided for @financeShowMore.
  ///
  /// In it, this message translates to:
  /// **'Mostra altro'**
  String get financeShowMore;

  /// No description provided for @financeSavedInPeriod.
  ///
  /// In it, this message translates to:
  /// **'Salvato nel periodo {range}'**
  String financeSavedInPeriod(String range);

  /// No description provided for @settingsPaydayValue.
  ///
  /// In it, this message translates to:
  /// **'Ogni mese il {day}'**
  String settingsPaydayValue(int day);

  /// No description provided for @settingsEstimatedIncomeRow.
  ///
  /// In it, this message translates to:
  /// **'Entrata mensile stimata'**
  String get settingsEstimatedIncomeRow;

  /// No description provided for @settingsCurrencyRow.
  ///
  /// In it, this message translates to:
  /// **'Valuta'**
  String get settingsCurrencyRow;

  /// No description provided for @settingsCategoriesRow.
  ///
  /// In it, this message translates to:
  /// **'Gestisci categorie'**
  String get settingsCategoriesRow;

  /// No description provided for @settingsThemeMode.
  ///
  /// In it, this message translates to:
  /// **'Luminosità'**
  String get settingsThemeMode;

  /// No description provided for @settingsThemeAuto.
  ///
  /// In it, this message translates to:
  /// **'Auto'**
  String get settingsThemeAuto;

  /// No description provided for @settingsThemeLight.
  ///
  /// In it, this message translates to:
  /// **'Chiaro'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In it, this message translates to:
  /// **'Scuro'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageRow.
  ///
  /// In it, this message translates to:
  /// **'Lingua dell\'app'**
  String get settingsLanguageRow;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In it, this message translates to:
  /// **'Sistema'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsDebugEnabledToast.
  ///
  /// In it, this message translates to:
  /// **'Modalità Debug attivata'**
  String get settingsDebugEnabledToast;

  /// No description provided for @settingsDebugDisabledToast.
  ///
  /// In it, this message translates to:
  /// **'Modalità Debug disattivata'**
  String get settingsDebugDisabledToast;

  /// No description provided for @settingsDebugSeedData.
  ///
  /// In it, this message translates to:
  /// **'Carica dati di test'**
  String get settingsDebugSeedData;

  /// No description provided for @settingsDebugSeedDataSub.
  ///
  /// In it, this message translates to:
  /// **'Inserisce entrate, spese ed eventi di prova nel ciclo attivo'**
  String get settingsDebugSeedDataSub;

  /// No description provided for @settingsDebugSeedDone.
  ///
  /// In it, this message translates to:
  /// **'Dati di test aggiunti al ciclo attivo'**
  String get settingsDebugSeedDone;

  /// No description provided for @settingsDebugClearData.
  ///
  /// In it, this message translates to:
  /// **'Svuota movimenti e calendario'**
  String get settingsDebugClearData;

  /// No description provided for @settingsDebugClearDataSub.
  ///
  /// In it, this message translates to:
  /// **'Rimuove tutti i movimenti e gli eventi salvati'**
  String get settingsDebugClearDataSub;

  /// No description provided for @settingsDebugClearDone.
  ///
  /// In it, this message translates to:
  /// **'Movimenti ed eventi rimossi'**
  String get settingsDebugClearDone;

  /// No description provided for @settingsDebugResetCategories.
  ///
  /// In it, this message translates to:
  /// **'Ripristina categorie predefinite'**
  String get settingsDebugResetCategories;

  /// No description provided for @settingsDebugResetCategoriesSub.
  ///
  /// In it, this message translates to:
  /// **'Ripristina le 12 categorie di entrata e le 12 di uscita'**
  String get settingsDebugResetCategoriesSub;

  /// No description provided for @settingsDebugResetCategoriesDone.
  ///
  /// In it, this message translates to:
  /// **'Categorie predefinite ripristinate'**
  String get settingsDebugResetCategoriesDone;

  /// No description provided for @settingsRestartWizard.
  ///
  /// In it, this message translates to:
  /// **'Riapri wizard iniziale'**
  String get settingsRestartWizard;

  /// No description provided for @settingsRestartWizardSub.
  ///
  /// In it, this message translates to:
  /// **'Riconfigura profilo, stipendio e preferenze'**
  String get settingsRestartWizardSub;

  /// No description provided for @settingsSectionDataSync.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione dati'**
  String get settingsSectionDataSync;

  /// No description provided for @settingsSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca nelle impostazioni...'**
  String get settingsSearchHint;

  /// No description provided for @settingsSearchEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna impostazione trovata per \"{query}\"'**
  String settingsSearchEmpty(String query);

  /// No description provided for @settingsProServerRow.
  ///
  /// In it, this message translates to:
  /// **'Account & Server personale'**
  String get settingsProServerRow;

  /// No description provided for @settingsProServerRowSub.
  ///
  /// In it, this message translates to:
  /// **'Collega un server personale per sincronizzazione e backup'**
  String get settingsProServerRowSub;

  /// No description provided for @settingsProServerSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Collega il tuo account a un server self-hosted personale per sincronizzare dati e backup tra i tuoi dispositivi.'**
  String get settingsProServerSubtitle;

  /// No description provided for @settingsProServerUrlLabel.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo server'**
  String get settingsProServerUrlLabel;

  /// No description provided for @settingsProServerTokenLabel.
  ///
  /// In it, this message translates to:
  /// **'Account / Token'**
  String get settingsProServerTokenLabel;

  /// No description provided for @settingsProAiRow.
  ///
  /// In it, this message translates to:
  /// **'Provider per scontrini'**
  String get settingsProAiRow;

  /// No description provided for @settingsProAiRowSub.
  ///
  /// In it, this message translates to:
  /// **'Chi legge i tuoi scontrini: il telefono o un\'AI'**
  String get settingsProAiRowSub;

  /// No description provided for @settingsProAiEyebrow.
  ///
  /// In it, this message translates to:
  /// **'SCANSIONE SCONTRINI AI'**
  String get settingsProAiEyebrow;

  /// No description provided for @settingsProAiSheetTitle.
  ///
  /// In it, this message translates to:
  /// **'Provider per scontrini'**
  String get settingsProAiSheetTitle;

  /// No description provided for @settingsProAiSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Fotografi lo scontrino e l\'app scrive da sola importo, data e negozio. Scegli chi lo legge: puoi attivarne più di uno.'**
  String get settingsProAiSubtitle;

  /// No description provided for @settingsProUnavailableNotice.
  ///
  /// In it, this message translates to:
  /// **'Funzionalità PRO non ancora attiva: sarà disponibile in un prossimo aggiornamento.'**
  String get settingsProUnavailableNotice;

  /// No description provided for @aiConfigureAction.
  ///
  /// In it, this message translates to:
  /// **'Configura'**
  String get aiConfigureAction;

  /// No description provided for @aiConfigureProviderTitle.
  ///
  /// In it, this message translates to:
  /// **'Configura {provider}'**
  String aiConfigureProviderTitle(String provider);

  /// No description provided for @aiEditProviderTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifica {provider}'**
  String aiEditProviderTitle(String provider);

  /// No description provided for @aiKeyGuideTitle.
  ///
  /// In it, this message translates to:
  /// **'Come creare la tua API Key {provider}'**
  String aiKeyGuideTitle(String provider);

  /// No description provided for @aiKeyGuideGemini.
  ///
  /// In it, this message translates to:
  /// **'La chiave API è un codice personale: permette all\'app di usare Gemini con il tuo account. Apri Google AI Studio, accedi con Google, premi \"Create API key\", copia il codice e incollalo qui.'**
  String get aiKeyGuideGemini;

  /// No description provided for @aiKeyGuideClaude.
  ///
  /// In it, this message translates to:
  /// **'La chiave API è un codice personale: permette all\'app di usare Claude con il tuo account. Apri la Console di Claude, vai su API Keys, crea una chiave e incollala qui. È a pagamento: serve del credito e ogni scontrino costa qualcosa.'**
  String get aiKeyGuideClaude;

  /// No description provided for @aiKeyGuideChatGpt.
  ///
  /// In it, this message translates to:
  /// **'La chiave API è un codice personale: permette all\'app di usare ChatGPT con il tuo account. Apri OpenAI Platform, vai su API Keys, crea una chiave e incollala qui. È a pagamento: serve del credito e ogni scontrino costa qualcosa. L\'abbonamento a ChatGPT non comprende le API.'**
  String get aiKeyGuideChatGpt;

  /// No description provided for @aiGeminiConsentTitle.
  ///
  /// In it, this message translates to:
  /// **'Termini e Privacy'**
  String get aiGeminiConsentTitle;

  /// No description provided for @aiGeminiConsentDataHeading.
  ///
  /// In it, this message translates to:
  /// **'I dati escono dal dispositivo'**
  String get aiGeminiConsentDataHeading;

  /// No description provided for @aiGeminiConsentDataBody.
  ///
  /// In it, this message translates to:
  /// **'• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di Google Gemini usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).'**
  String get aiGeminiConsentDataBody;

  /// No description provided for @aiGeminiConsentTrainingBody.
  ///
  /// In it, this message translates to:
  /// **'• Spazio Economico Europeo, Svizzera e Regno Unito: secondo i termini di Google, le foto e i dati inviati non vengono usati per migliorare i suoi prodotti.\n• Altri Paesi: con la quota gratuita Google può usare foto e dati per migliorare i propri prodotti e modelli AI, e dei revisori umani possono leggerli.\n• Limiti ed eventuali costi dipendono dal tuo account Google.'**
  String get aiGeminiConsentTrainingBody;

  /// No description provided for @aiGeminiConsentAcceptButton.
  ///
  /// In it, this message translates to:
  /// **'Accetta e continua'**
  String get aiGeminiConsentAcceptButton;

  /// No description provided for @aiRemoveKeyAction.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi API Key'**
  String get aiRemoveKeyAction;

  /// No description provided for @aiKeySavedToast.
  ///
  /// In it, this message translates to:
  /// **'API Key {provider} salvata'**
  String aiKeySavedToast(String provider);

  /// No description provided for @aiKeyRemovedToast.
  ///
  /// In it, this message translates to:
  /// **'API Key {provider} rimossa'**
  String aiKeyRemovedToast(String provider);

  /// No description provided for @receiptScanButton.
  ///
  /// In it, this message translates to:
  /// **'Scansiona scontrino'**
  String get receiptScanButton;

  /// No description provided for @receiptScanButtonSub.
  ///
  /// In it, this message translates to:
  /// **'Leggi importo, data e negozio da foto o galleria'**
  String get receiptScanButtonSub;

  /// No description provided for @receiptScanAnalyzing.
  ///
  /// In it, this message translates to:
  /// **'Analisi scontrino in corso...'**
  String get receiptScanAnalyzing;

  /// No description provided for @receiptScanAnalyzingSub.
  ///
  /// In it, this message translates to:
  /// **'Se esci dall\'app ti avviseremo con una notifica'**
  String get receiptScanAnalyzingSub;

  /// No description provided for @receiptScanConfirmHint.
  ///
  /// In it, this message translates to:
  /// **'Dati estratti dallo scontrino: verifica i campi e premi Salva.'**
  String get receiptScanConfirmHint;

  /// No description provided for @receiptScanMissingAmountHint.
  ///
  /// In it, this message translates to:
  /// **'Totale non leggibile con certezza: inserisci l\'importo manualmente o riprova con una foto più nitida.'**
  String get receiptScanMissingAmountHint;

  /// No description provided for @receiptScanErrorInvalidKey.
  ///
  /// In it, this message translates to:
  /// **'{provider} ha rifiutato la chiave API. Controllala in Impostazioni → Avanzate.'**
  String receiptScanErrorInvalidKey(String provider);

  /// No description provided for @receiptScanErrorQuota.
  ///
  /// In it, this message translates to:
  /// **'Limite di richieste di {provider} raggiunto. Riprova più tardi.'**
  String receiptScanErrorQuota(String provider);

  /// No description provided for @receiptScanErrorNetwork.
  ///
  /// In it, this message translates to:
  /// **'{provider} non risponde: controlla la connessione e riprova tra poco.'**
  String receiptScanErrorNetwork(String provider);

  /// No description provided for @receiptScanErrorGeneric.
  ///
  /// In it, this message translates to:
  /// **'Impossibile leggere lo scontrino. Riprova con una foto più nitida.'**
  String get receiptScanErrorGeneric;

  /// No description provided for @receiptScanNotifTitle.
  ///
  /// In it, this message translates to:
  /// **'Scansione scontrino completata'**
  String get receiptScanNotifTitle;

  /// No description provided for @receiptScanNotifReadyFallback.
  ///
  /// In it, this message translates to:
  /// **'Apri l\'app per confermare'**
  String get receiptScanNotifReadyFallback;

  /// No description provided for @receiptScanNotifError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile leggere lo scontrino. Apri l\'app per riprovare.'**
  String get receiptScanNotifError;

  /// No description provided for @settingsOcrRowTitle.
  ///
  /// In it, this message translates to:
  /// **'OCR su dispositivo'**
  String get settingsOcrRowTitle;

  /// No description provided for @settingsOcrRowSubAndroid.
  ///
  /// In it, this message translates to:
  /// **'Il telefono legge lo scontrino da solo. È gratis e la foto resta qui.'**
  String get settingsOcrRowSubAndroid;

  /// No description provided for @settingsOcrRowSubIos.
  ///
  /// In it, this message translates to:
  /// **'Il telefono legge lo scontrino da solo. È gratis e la foto resta qui.'**
  String get settingsOcrRowSubIos;

  /// No description provided for @settingsOcrEnhanceTitle.
  ///
  /// In it, this message translates to:
  /// **'Migliora leggibilità immagine'**
  String get settingsOcrEnhanceTitle;

  /// No description provided for @settingsOcrEnhanceSub.
  ///
  /// In it, this message translates to:
  /// **'Raddrizza e schiarisce la foto, così si legge meglio'**
  String get settingsOcrEnhanceSub;

  /// No description provided for @settingsReceiptEngineTitle.
  ///
  /// In it, this message translates to:
  /// **'Motore predefinito'**
  String get settingsReceiptEngineTitle;

  /// No description provided for @receiptScanButtonSubOcr.
  ///
  /// In it, this message translates to:
  /// **'Fai una foto: il telefono scrive importo, data e negozio'**
  String get receiptScanButtonSubOcr;

  /// No description provided for @receiptScanAnalyzingOcr.
  ///
  /// In it, this message translates to:
  /// **'Lettura OCR in corso...'**
  String get receiptScanAnalyzingOcr;

  /// No description provided for @receiptScanAnalyzingOcrSub.
  ///
  /// In it, this message translates to:
  /// **'Ci pensa il telefono: la foto resta qui'**
  String get receiptScanAnalyzingOcrSub;

  /// No description provided for @receiptScanErrorOcrEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun testo leggibile trovato. Prova con una foto più nitida e ben illuminata.'**
  String get receiptScanErrorOcrEmpty;

  /// No description provided for @settingsSectionCalendar.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get settingsSectionCalendar;

  /// No description provided for @settingsCalendarSyncRow.
  ///
  /// In it, this message translates to:
  /// **'Calendari del dispositivo'**
  String get settingsCalendarSyncRow;

  /// No description provided for @settingsCalendarSyncRowSub.
  ///
  /// In it, this message translates to:
  /// **'Vedi qui anche gli impegni di Google, iCloud e Outlook'**
  String get settingsCalendarSyncRowSub;

  /// No description provided for @settingsCalendarSyncBadge.
  ///
  /// In it, this message translates to:
  /// **'Presto'**
  String get settingsCalendarSyncBadge;

  /// No description provided for @settingsCalendarSyncSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Vedi nell\'app gli impegni che hai già nel telefono. Quelli che crei qui compaiono anche nel tuo calendario.'**
  String get settingsCalendarSyncSubtitle;

  /// No description provided for @calendarSyncNativeExplain.
  ///
  /// In it, this message translates to:
  /// **'Dai il permesso una volta sola: non devi accedere di nuovo ai tuoi account e funziona anche senza Internet.'**
  String get calendarSyncNativeExplain;

  /// No description provided for @calendarSyncGrantButton.
  ///
  /// In it, this message translates to:
  /// **'Collega calendari del dispositivo'**
  String get calendarSyncGrantButton;

  /// No description provided for @calendarSyncConnectedToast.
  ///
  /// In it, this message translates to:
  /// **'Calendari del dispositivo collegati'**
  String get calendarSyncConnectedToast;

  /// No description provided for @calendarSyncRefreshedToast.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzati {count} eventi dal dispositivo'**
  String calendarSyncRefreshedToast(int count);

  /// No description provided for @calendarSyncToggleTitle.
  ///
  /// In it, this message translates to:
  /// **'Sincronizza calendari'**
  String get calendarSyncToggleTitle;

  /// No description provided for @calendarSyncToggleSub.
  ///
  /// In it, this message translates to:
  /// **'Mostra gli eventi del dispositivo in Calendario e Home'**
  String get calendarSyncToggleSub;

  /// No description provided for @calendarSyncVisibleHeading.
  ///
  /// In it, this message translates to:
  /// **'CALENDARI VISIBILI'**
  String get calendarSyncVisibleHeading;

  /// No description provided for @calendarSyncRefreshAction.
  ///
  /// In it, this message translates to:
  /// **'Aggiorna'**
  String get calendarSyncRefreshAction;

  /// No description provided for @calendarSyncNoCalendarsFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun calendario trovato sul dispositivo. Aggiungi prima un account Google, iCloud o Outlook nelle impostazioni di sistema.'**
  String get calendarSyncNoCalendarsFound;

  /// No description provided for @calendarSyncDefaultWriteHeading.
  ///
  /// In it, this message translates to:
  /// **'SALVA NUOVI EVENTI IN'**
  String get calendarSyncDefaultWriteHeading;

  /// No description provided for @settingsNotificationsRow.
  ///
  /// In it, this message translates to:
  /// **'Notifiche'**
  String get settingsNotificationsRow;

  /// No description provided for @settingsNotificationsOn.
  ///
  /// In it, this message translates to:
  /// **'Attive'**
  String get settingsNotificationsOn;

  /// No description provided for @settingsNotificationsOff.
  ///
  /// In it, this message translates to:
  /// **'Disattivate'**
  String get settingsNotificationsOff;

  /// No description provided for @notificationsEyebrow.
  ///
  /// In it, this message translates to:
  /// **'Notifiche'**
  String get notificationsEyebrow;

  /// No description provided for @notificationsTitle.
  ///
  /// In it, this message translates to:
  /// **'Resta sempre aggiornato'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Un avviso nel giorno dello stipendio e quando uno scontrino è pronto. Nient\'altro.'**
  String get notificationsSubtitle;

  /// No description provided for @notificationsBenefitPayday.
  ///
  /// In it, this message translates to:
  /// **'Avviso nel giorno dello stipendio, all\'inizio del nuovo ciclo'**
  String get notificationsBenefitPayday;

  /// No description provided for @notificationsAllowButton.
  ///
  /// In it, this message translates to:
  /// **'Attiva notifiche'**
  String get notificationsAllowButton;

  /// No description provided for @notificationsDisableButton.
  ///
  /// In it, this message translates to:
  /// **'Disattiva notifiche'**
  String get notificationsDisableButton;

  /// No description provided for @notificationsActiveBadge.
  ///
  /// In it, this message translates to:
  /// **'Notifiche attive'**
  String get notificationsActiveBadge;

  /// No description provided for @notificationsLaterButton.
  ///
  /// In it, this message translates to:
  /// **'Non ora'**
  String get notificationsLaterButton;

  /// No description provided for @notificationsDontAskAgainButton.
  ///
  /// In it, this message translates to:
  /// **'Non chiederlo più'**
  String get notificationsDontAskAgainButton;

  /// No description provided for @permissionDisableInApp.
  ///
  /// In it, this message translates to:
  /// **'Disattiva autorizzazione'**
  String get permissionDisableInApp;

  /// No description provided for @permissionOpenSystemSettings.
  ///
  /// In it, this message translates to:
  /// **'Apri impostazioni dispositivo'**
  String get permissionOpenSystemSettings;

  /// No description provided for @settingsUpdatesSection.
  ///
  /// In it, this message translates to:
  /// **'Aggiornamenti'**
  String get settingsUpdatesSection;

  /// No description provided for @settingsUpdatesRow.
  ///
  /// In it, this message translates to:
  /// **'Aggiornamenti app'**
  String get settingsUpdatesRow;

  /// No description provided for @settingsUpdatesRowSub.
  ///
  /// In it, this message translates to:
  /// **'Controlla nuove versioni su Android'**
  String get settingsUpdatesRowSub;

  /// No description provided for @settingsUpdatesChannel.
  ///
  /// In it, this message translates to:
  /// **'Canale stabile'**
  String get settingsUpdatesChannel;

  /// No description provided for @settingsUpdatesFound.
  ///
  /// In it, this message translates to:
  /// **'Nuova versione disponibile: v{version} (build {build})'**
  String settingsUpdatesFound(String version, int build);

  /// No description provided for @settingsUpdatesCheckError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile verificare gli aggiornamenti ora'**
  String get settingsUpdatesCheckError;

  /// No description provided for @wizardStepPasscodeTitle.
  ///
  /// In it, this message translates to:
  /// **'Proteggi con un codice'**
  String get wizardStepPasscodeTitle;

  /// No description provided for @wizardStepPasscodeSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Puoi impostare subito un codice di accesso a 4 o 6 cifre oppure configurarlo più tardi in Sicurezza.'**
  String get wizardStepPasscodeSubtitle;

  /// No description provided for @wizardStepAiTitle.
  ///
  /// In it, this message translates to:
  /// **'Scansiona gli scontrini'**
  String get wizardStepAiTitle;

  /// No description provided for @wizardStepAiSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Fotografa lo scontrino e la spesa si compila da sola.'**
  String get wizardStepAiSubtitle;

  /// No description provided for @wizardAiSlide1Title.
  ///
  /// In it, this message translates to:
  /// **'Scatta e registra in un secondo'**
  String get wizardAiSlide1Title;

  /// No description provided for @wizardAiSlide1Body.
  ///
  /// In it, this message translates to:
  /// **'Fotografa uno scontrino o sceglilo dalla galleria: totale, data, ora e negozio si compilano da soli.'**
  String get wizardAiSlide1Body;

  /// No description provided for @wizardAiSlide2Title.
  ///
  /// In it, this message translates to:
  /// **'Vuoi più precisione? Usa l\'intelligenza artificiale'**
  String get wizardAiSlide2Title;

  /// No description provided for @wizardAiSlide2Body.
  ///
  /// In it, this message translates to:
  /// **'Un servizio come Gemini, Claude o ChatGPT può leggere lo scontrino al posto del telefono. Ti serve una chiave API: un codice personale che crei sul loro sito e incolli qui.'**
  String get wizardAiSlide2Body;

  /// No description provided for @wizardAiSlide3Title.
  ///
  /// In it, this message translates to:
  /// **'Controllo totale e conferma sempre tua'**
  String get wizardAiSlide3Title;

  /// No description provided for @wizardAiSlide3Body.
  ///
  /// In it, this message translates to:
  /// **'Prima di salvare, controlli sempre i dati. Puoi cambiare servizio o spegnerlo quando vuoi in Impostazioni → Avanzate.'**
  String get wizardAiSlide3Body;

  /// No description provided for @wizardReceiptsEyebrow.
  ///
  /// In it, this message translates to:
  /// **'SCONTRINI'**
  String get wizardReceiptsEyebrow;

  /// No description provided for @wizardOcrSlideTitle.
  ///
  /// In it, this message translates to:
  /// **'Tutto sul telefono, senza chiavi'**
  String get wizardOcrSlideTitle;

  /// No description provided for @wizardOcrSlideBody.
  ///
  /// In it, this message translates to:
  /// **'Il telefono riconosce il testo stampato sullo scontrino e ne ricava totale, data e negozio. La foto non viene inviata a nessuno.'**
  String get wizardOcrSlideBody;

  /// No description provided for @ocrIntroTitle.
  ///
  /// In it, this message translates to:
  /// **'Come funziona l\'OCR'**
  String get ocrIntroTitle;

  /// No description provided for @ocrIntroBody.
  ///
  /// In it, this message translates to:
  /// **'OCR significa riconoscimento ottico dei caratteri: il telefono trasforma il testo di una foto in parole e numeri che l\'app può usare.'**
  String get ocrIntroBody;

  /// No description provided for @ocrIntroStep1.
  ///
  /// In it, this message translates to:
  /// **'Fotografi lo scontrino o lo scegli dalla galleria.'**
  String get ocrIntroStep1;

  /// No description provided for @ocrIntroStep2.
  ///
  /// In it, this message translates to:
  /// **'Il telefono legge il testo e l\'app cerca totale, data e negozio.'**
  String get ocrIntroStep2;

  /// No description provided for @ocrIntroStep3.
  ///
  /// In it, this message translates to:
  /// **'Controlli i dati e salvi la spesa.'**
  String get ocrIntroStep3;

  /// No description provided for @ocrIntroNote.
  ///
  /// In it, this message translates to:
  /// **'È gratis e la foto viene letta sul telefono. Con scontrini sbiaditi o stropicciati può sbagliare: in quei casi l\'AI è di solito più precisa.'**
  String get ocrIntroNote;

  /// No description provided for @ocrIntroActivate.
  ///
  /// In it, this message translates to:
  /// **'Attiva OCR'**
  String get ocrIntroActivate;

  /// No description provided for @ocrIntroEnabled.
  ///
  /// In it, this message translates to:
  /// **'OCR attivato'**
  String get ocrIntroEnabled;

  /// No description provided for @ocrIntroDeactivate.
  ///
  /// In it, this message translates to:
  /// **'Disattiva OCR'**
  String get ocrIntroDeactivate;

  /// No description provided for @wizardProvidersActive.
  ///
  /// In it, this message translates to:
  /// **'Provider attivi'**
  String get wizardProvidersActive;

  /// No description provided for @wizardOcrRowSub.
  ///
  /// In it, this message translates to:
  /// **'Ci pensa il telefono, gratis'**
  String get wizardOcrRowSub;

  /// No description provided for @securityNotifDetailsRow.
  ///
  /// In it, this message translates to:
  /// **'Mostra contenuto notifiche'**
  String get securityNotifDetailsRow;

  /// No description provided for @securityNotifDetailsSub.
  ///
  /// In it, this message translates to:
  /// **'Se disattivato, importo e negozio non compaiono nelle notifiche'**
  String get securityNotifDetailsSub;

  /// No description provided for @securitySectionTitle.
  ///
  /// In it, this message translates to:
  /// **'Sicurezza'**
  String get securitySectionTitle;

  /// No description provided for @securityPasscodeRow.
  ///
  /// In it, this message translates to:
  /// **'Codice di accesso'**
  String get securityPasscodeRow;

  /// No description provided for @securityPasscodeActive.
  ///
  /// In it, this message translates to:
  /// **'Codice di accesso attivo'**
  String get securityPasscodeActive;

  /// No description provided for @securityPasscodeNotSet.
  ///
  /// In it, this message translates to:
  /// **'Nessun codice impostato'**
  String get securityPasscodeNotSet;

  /// No description provided for @securitySetPasscode.
  ///
  /// In it, this message translates to:
  /// **'Imposta codice'**
  String get securitySetPasscode;

  /// No description provided for @securityChangePasscode.
  ///
  /// In it, this message translates to:
  /// **'Modifica codice'**
  String get securityChangePasscode;

  /// No description provided for @securityRemovePasscode.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi codice'**
  String get securityRemovePasscode;

  /// No description provided for @securityCreatePinDynamic.
  ///
  /// In it, this message translates to:
  /// **'Crea un codice a {digits} cifre'**
  String securityCreatePinDynamic(int digits);

  /// No description provided for @securityPinDigitsOption.
  ///
  /// In it, this message translates to:
  /// **'{digits} cifre'**
  String securityPinDigitsOption(int digits);

  /// No description provided for @securityVerifyCurrentPinTitle.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice attuale'**
  String get securityVerifyCurrentPinTitle;

  /// No description provided for @securityVerifyToRemoveTitle.
  ///
  /// In it, this message translates to:
  /// **'Conferma il codice per rimuoverlo'**
  String get securityVerifyToRemoveTitle;

  /// No description provided for @securityTimeoutRow.
  ///
  /// In it, this message translates to:
  /// **'Richiedi codice'**
  String get securityTimeoutRow;

  /// No description provided for @securityTimeoutImmediate.
  ///
  /// In it, this message translates to:
  /// **'Appena uscito'**
  String get securityTimeoutImmediate;

  /// No description provided for @securityTimeout1Min.
  ///
  /// In it, this message translates to:
  /// **'Dopo 1 minuto'**
  String get securityTimeout1Min;

  /// No description provided for @securityTimeoutMinutes.
  ///
  /// In it, this message translates to:
  /// **'Dopo {minutes} minuti'**
  String securityTimeoutMinutes(int minutes);

  /// No description provided for @securityConfirmPinTitle.
  ///
  /// In it, this message translates to:
  /// **'Conferma il codice'**
  String get securityConfirmPinTitle;

  /// No description provided for @securityEnterPinTitle.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice'**
  String get securityEnterPinTitle;

  /// No description provided for @securityPinWrong.
  ///
  /// In it, this message translates to:
  /// **'Codice errato, riprova'**
  String get securityPinWrong;

  /// No description provided for @securityPinMismatch.
  ///
  /// In it, this message translates to:
  /// **'I codici non coincidono'**
  String get securityPinMismatch;

  /// No description provided for @securityPasscodeSavedToast.
  ///
  /// In it, this message translates to:
  /// **'Codice di accesso salvato'**
  String get securityPasscodeSavedToast;

  /// No description provided for @securityPasscodeRemovedToast.
  ///
  /// In it, this message translates to:
  /// **'Codice di accesso rimosso'**
  String get securityPasscodeRemovedToast;

  /// No description provided for @securityBiometricLabel.
  ///
  /// In it, this message translates to:
  /// **'Sblocco biometrico'**
  String get securityBiometricLabel;

  /// No description provided for @securityFingerprintLabel.
  ///
  /// In it, this message translates to:
  /// **'Impronta digitale'**
  String get securityFingerprintLabel;

  /// No description provided for @securityBiometricNotEnrolledToast.
  ///
  /// In it, this message translates to:
  /// **'Registra prima un\'impronta digitale o un volto nelle impostazioni del dispositivo'**
  String get securityBiometricNotEnrolledToast;

  /// No description provided for @securityBiometricSub.
  ///
  /// In it, this message translates to:
  /// **'Sblocca rapidamente l\'app con il tuo volto o impronta'**
  String get securityBiometricSub;

  /// No description provided for @securityBiometricReason.
  ///
  /// In it, this message translates to:
  /// **'Autenticati per sbloccare Diamond-Aevum'**
  String get securityBiometricReason;

  /// No description provided for @securityShakeToHideRow.
  ///
  /// In it, this message translates to:
  /// **'Scuoti per nascondere importi'**
  String get securityShakeToHideRow;

  /// No description provided for @securityShakeToHideSub.
  ///
  /// In it, this message translates to:
  /// **'Qualcuno guarda? Scuoti il telefono e gli importi spariscono. Scuoti di nuovo per rivederli.'**
  String get securityShakeToHideSub;

  /// No description provided for @securityHideAmountsRow.
  ///
  /// In it, this message translates to:
  /// **'Nascondi importi'**
  String get securityHideAmountsRow;

  /// No description provided for @securityHideAmountsSub.
  ///
  /// In it, this message translates to:
  /// **'Al posto dei numeri vedi dei puntini'**
  String get securityHideAmountsSub;

  /// No description provided for @exportRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta dati'**
  String get exportRowTitle;

  /// No description provided for @exportRowSub.
  ///
  /// In it, this message translates to:
  /// **'Salva una copia dei movimenti, da aprire con Excel'**
  String get exportRowSub;

  /// No description provided for @importRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa dati'**
  String get importRowTitle;

  /// No description provided for @importRowSub.
  ///
  /// In it, this message translates to:
  /// **'Porta qui i movimenti di un\'altra app, della banca o di Excel'**
  String get importRowSub;

  /// No description provided for @exportSheetTitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta movimenti'**
  String get exportSheetTitle;

  /// No description provided for @exportFormatLabel.
  ///
  /// In it, this message translates to:
  /// **'Formato file'**
  String get exportFormatLabel;

  /// No description provided for @exportPeriodLabel.
  ///
  /// In it, this message translates to:
  /// **'Periodo da esportare'**
  String get exportPeriodLabel;

  /// No description provided for @exportRange30.
  ///
  /// In it, this message translates to:
  /// **'Ultimi 30 giorni'**
  String get exportRange30;

  /// No description provided for @exportRange60.
  ///
  /// In it, this message translates to:
  /// **'Ultimi 60 giorni'**
  String get exportRange60;

  /// No description provided for @exportRange365.
  ///
  /// In it, this message translates to:
  /// **'Ultimi 365 giorni'**
  String get exportRange365;

  /// No description provided for @exportRangeAll.
  ///
  /// In it, this message translates to:
  /// **'Tutto'**
  String get exportRangeAll;

  /// No description provided for @exportRangeCustom.
  ///
  /// In it, this message translates to:
  /// **'Personalizzato'**
  String get exportRangeCustom;

  /// No description provided for @exportDateFrom.
  ///
  /// In it, this message translates to:
  /// **'Dal'**
  String get exportDateFrom;

  /// No description provided for @exportDateTo.
  ///
  /// In it, this message translates to:
  /// **'Al'**
  String get exportDateTo;

  /// No description provided for @exportCountPreview.
  ///
  /// In it, this message translates to:
  /// **'{count} movimenti selezionati per l\'esportazione'**
  String exportCountPreview(int count);

  /// No description provided for @exportActionButton.
  ///
  /// In it, this message translates to:
  /// **'Esporta file'**
  String get exportActionButton;

  /// No description provided for @exportNoTransactions.
  ///
  /// In it, this message translates to:
  /// **'Nessun movimento nel periodo selezionato.'**
  String get exportNoTransactions;

  /// No description provided for @exportSuccessMessage.
  ///
  /// In it, this message translates to:
  /// **'Esportati {count} movimenti'**
  String exportSuccessMessage(int count);

  /// No description provided for @importSuccessMessage.
  ///
  /// In it, this message translates to:
  /// **'Importati {count} movimenti'**
  String importSuccessMessage(int count);

  /// No description provided for @avatarPickerTitle.
  ///
  /// In it, this message translates to:
  /// **'Foto profilo'**
  String get avatarPickerTitle;

  /// No description provided for @avatarChangePhoto.
  ///
  /// In it, this message translates to:
  /// **'Cambia foto profilo'**
  String get avatarChangePhoto;

  /// No description provided for @avatarChooseGallery.
  ///
  /// In it, this message translates to:
  /// **'Galleria'**
  String get avatarChooseGallery;

  /// No description provided for @avatarTakePhoto.
  ///
  /// In it, this message translates to:
  /// **'Scatta foto'**
  String get avatarTakePhoto;

  /// No description provided for @avatarCameraErrorToast.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire la fotocamera su questo dispositivo'**
  String get avatarCameraErrorToast;

  /// No description provided for @debugLogsTitle.
  ///
  /// In it, this message translates to:
  /// **'Log di sistema'**
  String get debugLogsTitle;

  /// No description provided for @debugLogsSub.
  ///
  /// In it, this message translates to:
  /// **'Visualizza ed esporta i log salvati localmente'**
  String get debugLogsSub;

  /// No description provided for @debugLogsExportAction.
  ///
  /// In it, this message translates to:
  /// **'Esporta'**
  String get debugLogsExportAction;

  /// No description provided for @debugLogsClearAction.
  ///
  /// In it, this message translates to:
  /// **'Svuota log'**
  String get debugLogsClearAction;

  /// No description provided for @debugLogsExportedToast.
  ///
  /// In it, this message translates to:
  /// **'File di log esportato'**
  String get debugLogsExportedToast;

  /// No description provided for @debugLogsClearedToast.
  ///
  /// In it, this message translates to:
  /// **'Log svuotati'**
  String get debugLogsClearedToast;

  /// No description provided for @debugLogsEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun log per il filtro selezionato'**
  String get debugLogsEmpty;

  /// No description provided for @debugDistributionTitle.
  ///
  /// In it, this message translates to:
  /// **'Canale Android (ANDROID_DISTRIBUTION)'**
  String get debugDistributionTitle;

  /// No description provided for @debugDistributionSub.
  ///
  /// In it, this message translates to:
  /// **'Simula versione scaricata online (Standalone) o Play Store'**
  String get debugDistributionSub;

  /// No description provided for @debugPlayIntro.
  ///
  /// In it, this message translates to:
  /// **'Avvia animazione iniziale'**
  String get debugPlayIntro;

  /// No description provided for @debugPlayIntroSub.
  ///
  /// In it, this message translates to:
  /// **'Riproduce l\'animazione del primo avvio, senza toccare i dati'**
  String get debugPlayIntroSub;

  /// No description provided for @debugTestUpdatePrompt.
  ///
  /// In it, this message translates to:
  /// **'Testa prompt aggiornamento'**
  String get debugTestUpdatePrompt;

  /// No description provided for @debugTestUpdatePromptSub.
  ///
  /// In it, this message translates to:
  /// **'Mostra il messaggio di aggiornamento per il canale attuale'**
  String get debugTestUpdatePromptSub;

  /// No description provided for @updatePromptTitle.
  ///
  /// In it, this message translates to:
  /// **'Aggiornamento disponibile'**
  String get updatePromptTitle;

  /// No description provided for @updatePromptIosBody.
  ///
  /// In it, this message translates to:
  /// **'È disponibile una nuova versione di Diamond-Aevum. Aggiorna l\'app per ricevere le ultime novità e miglioramenti.'**
  String get updatePromptIosBody;

  /// No description provided for @updatePromptPlayStoreBody.
  ///
  /// In it, this message translates to:
  /// **'È disponibile una nuova versione di Diamond-Aevum su Google Play. Aggiorna l\'app dallo store per ottenere le ultime novità.'**
  String get updatePromptPlayStoreBody;

  /// No description provided for @updatePromptStandaloneBody.
  ///
  /// In it, this message translates to:
  /// **'È disponibile una nuova versione standalone. Puoi scaricarla e aggiornarla direttamente dall\'app.'**
  String get updatePromptStandaloneBody;

  /// No description provided for @updateStandaloneDownloadAction.
  ///
  /// In it, this message translates to:
  /// **'Scarica e aggiorna'**
  String get updateStandaloneDownloadAction;

  /// No description provided for @updateInstallNowAction.
  ///
  /// In it, this message translates to:
  /// **'Installa aggiornamento'**
  String get updateInstallNowAction;

  /// No description provided for @updateStandaloneReadyBody.
  ///
  /// In it, this message translates to:
  /// **'APK scaricato: pronto per l\'installazione.'**
  String get updateStandaloneReadyBody;

  /// No description provided for @updateChangelogTitle.
  ///
  /// In it, this message translates to:
  /// **'Novità di questa versione'**
  String get updateChangelogTitle;

  /// No description provided for @updateDownloadFailed.
  ///
  /// In it, this message translates to:
  /// **'Download non riuscito. Riprova tra poco.'**
  String get updateDownloadFailed;

  /// No description provided for @updateInstallPermissionToast.
  ///
  /// In it, this message translates to:
  /// **'Consenti l\'installazione da questa fonte e poi premi di nuovo Installa.'**
  String get updateInstallPermissionToast;

  /// No description provided for @permissionCameraGrantedToast.
  ///
  /// In it, this message translates to:
  /// **'Accesso alla fotocamera attivato'**
  String get permissionCameraGrantedToast;

  /// No description provided for @permissionCameraDeniedToast.
  ///
  /// In it, this message translates to:
  /// **'Accesso alla fotocamera non consentito'**
  String get permissionCameraDeniedToast;

  /// No description provided for @permissionGalleryGrantedToast.
  ///
  /// In it, this message translates to:
  /// **'Accesso alla galleria attivato'**
  String get permissionGalleryGrantedToast;

  /// No description provided for @permissionGalleryDeniedToast.
  ///
  /// In it, this message translates to:
  /// **'Accesso alla galleria non consentito'**
  String get permissionGalleryDeniedToast;

  /// No description provided for @avatarResetDefault.
  ///
  /// In it, this message translates to:
  /// **'Predefinito'**
  String get avatarResetDefault;

  /// No description provided for @avatarTabMesh.
  ///
  /// In it, this message translates to:
  /// **'Stili Mesh'**
  String get avatarTabMesh;

  /// No description provided for @avatarTabPalettes.
  ///
  /// In it, this message translates to:
  /// **'Palette Colore'**
  String get avatarTabPalettes;

  /// No description provided for @avatarCropSquareTitle.
  ///
  /// In it, this message translates to:
  /// **'Ritaglia quadrato 1:1'**
  String get avatarCropSquareTitle;

  /// No description provided for @avatarCropSquareHint.
  ///
  /// In it, this message translates to:
  /// **'Pizzica o trascina l\'immagine nel quadrato: verrà mostrata tonda nel profilo.'**
  String get avatarCropSquareHint;

  /// No description provided for @settingsThemesLightGroup.
  ///
  /// In it, this message translates to:
  /// **'Temi chiari'**
  String get settingsThemesLightGroup;

  /// No description provided for @settingsThemesDarkGroup.
  ///
  /// In it, this message translates to:
  /// **'Temi scuri'**
  String get settingsThemesDarkGroup;

  /// No description provided for @settingsThemesShowMore.
  ///
  /// In it, this message translates to:
  /// **'Mostra altro'**
  String get settingsThemesShowMore;

  /// No description provided for @settingsThemesShowLess.
  ///
  /// In it, this message translates to:
  /// **'Mostra di meno'**
  String get settingsThemesShowLess;

  /// No description provided for @themeClassicWhite.
  ///
  /// In it, this message translates to:
  /// **'Classic White'**
  String get themeClassicWhite;

  /// No description provided for @themeClassicDark.
  ///
  /// In it, this message translates to:
  /// **'Classic Dark'**
  String get themeClassicDark;

  /// No description provided for @themeLightPorcelain.
  ///
  /// In it, this message translates to:
  /// **'Porcellana'**
  String get themeLightPorcelain;

  /// No description provided for @themeLightGlacier.
  ///
  /// In it, this message translates to:
  /// **'Ghiaccio'**
  String get themeLightGlacier;

  /// No description provided for @themeLightCashmere.
  ///
  /// In it, this message translates to:
  /// **'Cashmere'**
  String get themeLightCashmere;

  /// No description provided for @themeLightRoseQuartz.
  ///
  /// In it, this message translates to:
  /// **'Quarzo'**
  String get themeLightRoseQuartz;

  /// No description provided for @themeLightBotanical.
  ///
  /// In it, this message translates to:
  /// **'Salvia'**
  String get themeLightBotanical;

  /// No description provided for @themeLightBordeaux.
  ///
  /// In it, this message translates to:
  /// **'Avorio'**
  String get themeLightBordeaux;

  /// No description provided for @themeLightPeachAqua.
  ///
  /// In it, this message translates to:
  /// **'Pesca'**
  String get themeLightPeachAqua;

  /// No description provided for @themeLightSkyCream.
  ///
  /// In it, this message translates to:
  /// **'Cielo'**
  String get themeLightSkyCream;

  /// No description provided for @themeDarkObsidian.
  ///
  /// In it, this message translates to:
  /// **'Ambra'**
  String get themeDarkObsidian;

  /// No description provided for @themeDarkNightfall.
  ///
  /// In it, this message translates to:
  /// **'Mezzanotte'**
  String get themeDarkNightfall;

  /// No description provided for @themeDarkPinewood.
  ///
  /// In it, this message translates to:
  /// **'Foresta'**
  String get themeDarkPinewood;

  /// No description provided for @themeDarkVelvetPlum.
  ///
  /// In it, this message translates to:
  /// **'Rubino'**
  String get themeDarkVelvetPlum;

  /// No description provided for @themeDarkTwilight.
  ///
  /// In it, this message translates to:
  /// **'Lavanda'**
  String get themeDarkTwilight;

  /// No description provided for @themeDarkMochaGold.
  ///
  /// In it, this message translates to:
  /// **'Champagne'**
  String get themeDarkMochaGold;

  /// No description provided for @themeDarkCobalt.
  ///
  /// In it, this message translates to:
  /// **'Cobalto'**
  String get themeDarkCobalt;

  /// No description provided for @themeDarkEmerald.
  ///
  /// In it, this message translates to:
  /// **'Smeraldo'**
  String get themeDarkEmerald;

  /// No description provided for @settingsUpdatesAutoCheck.
  ///
  /// In it, this message translates to:
  /// **'Controllo automatico'**
  String get settingsUpdatesAutoCheck;

  /// No description provided for @settingsUpdatesAutoCheckSub.
  ///
  /// In it, this message translates to:
  /// **'Quando apri l\'app, ti dice se c\'è una versione nuova'**
  String get settingsUpdatesAutoCheckSub;

  /// No description provided for @settingsUpdatesCheckNow.
  ///
  /// In it, this message translates to:
  /// **'Verifica aggiornamenti'**
  String get settingsUpdatesCheckNow;

  /// No description provided for @settingsUpdatesUpToDate.
  ///
  /// In it, this message translates to:
  /// **'Diamond-Aevum è aggiornata all\'ultima versione'**
  String get settingsUpdatesUpToDate;

  /// No description provided for @catIncSalary.
  ///
  /// In it, this message translates to:
  /// **'Stipendio'**
  String get catIncSalary;

  /// No description provided for @catIncGifts.
  ///
  /// In it, this message translates to:
  /// **'Regali'**
  String get catIncGifts;

  /// No description provided for @catIncOtherIncome.
  ///
  /// In it, this message translates to:
  /// **'Altre entrate'**
  String get catIncOtherIncome;

  /// No description provided for @catIncLoan.
  ///
  /// In it, this message translates to:
  /// **'Prestito'**
  String get catIncLoan;

  /// No description provided for @catIncParentalLeave.
  ///
  /// In it, this message translates to:
  /// **'Congedo Parentale'**
  String get catIncParentalLeave;

  /// No description provided for @catIncInsurance.
  ///
  /// In it, this message translates to:
  /// **'Premio Assicurativo'**
  String get catIncInsurance;

  /// No description provided for @catIncRefunds.
  ///
  /// In it, this message translates to:
  /// **'Rimborsi'**
  String get catIncRefunds;

  /// No description provided for @catIncSales.
  ///
  /// In it, this message translates to:
  /// **'Vendite'**
  String get catIncSales;

  /// No description provided for @catIncInvestments.
  ///
  /// In it, this message translates to:
  /// **'Investimenti'**
  String get catIncInvestments;

  /// No description provided for @catIncBonus.
  ///
  /// In it, this message translates to:
  /// **'Bonus'**
  String get catIncBonus;

  /// No description provided for @catIncRent.
  ///
  /// In it, this message translates to:
  /// **'Affitti'**
  String get catIncRent;

  /// No description provided for @catIncOther.
  ///
  /// In it, this message translates to:
  /// **'Altro'**
  String get catIncOther;

  /// No description provided for @catExpGroceries.
  ///
  /// In it, this message translates to:
  /// **'Spesa'**
  String get catExpGroceries;

  /// No description provided for @catExpHome.
  ///
  /// In it, this message translates to:
  /// **'Casa'**
  String get catExpHome;

  /// No description provided for @catExpLeisure.
  ///
  /// In it, this message translates to:
  /// **'Svago'**
  String get catExpLeisure;

  /// No description provided for @catExpHealth.
  ///
  /// In it, this message translates to:
  /// **'Salute'**
  String get catExpHealth;

  /// No description provided for @catExpShopping.
  ///
  /// In it, this message translates to:
  /// **'Acquisti'**
  String get catExpShopping;

  /// No description provided for @catExpTransport.
  ///
  /// In it, this message translates to:
  /// **'Trasporti'**
  String get catExpTransport;

  /// No description provided for @catExpStudy.
  ///
  /// In it, this message translates to:
  /// **'Studio'**
  String get catExpStudy;

  /// No description provided for @catExpGifts.
  ///
  /// In it, this message translates to:
  /// **'Regali'**
  String get catExpGifts;

  /// No description provided for @catExpBeauty.
  ///
  /// In it, this message translates to:
  /// **'Bellezza'**
  String get catExpBeauty;

  /// No description provided for @catExpWork.
  ///
  /// In it, this message translates to:
  /// **'Lavoro'**
  String get catExpWork;

  /// No description provided for @catExpOther.
  ///
  /// In it, this message translates to:
  /// **'Altro'**
  String get catExpOther;

  /// No description provided for @catExpFuel.
  ///
  /// In it, this message translates to:
  /// **'Carburante'**
  String get catExpFuel;

  /// No description provided for @settingsSectionPrivacy.
  ///
  /// In it, this message translates to:
  /// **'Privacy'**
  String get settingsSectionPrivacy;

  /// No description provided for @settingsSectionFeedback.
  ///
  /// In it, this message translates to:
  /// **'Feedback'**
  String get settingsSectionFeedback;

  /// No description provided for @privacyRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Informativa sulla privacy'**
  String get privacyRowTitle;

  /// No description provided for @privacyRowSub.
  ///
  /// In it, this message translates to:
  /// **'Quali dati usa l\'app e dove vanno'**
  String get privacyRowSub;

  /// No description provided for @legalNotesRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Note legali'**
  String get legalNotesRowTitle;

  /// No description provided for @legalNotesRowSub.
  ///
  /// In it, this message translates to:
  /// **'Soldi, scontrini e marchi: cosa sapere'**
  String get legalNotesRowSub;

  /// No description provided for @legalUpdated.
  ///
  /// In it, this message translates to:
  /// **'Ultimo aggiornamento: 1 gennaio 2027'**
  String get legalUpdated;

  /// No description provided for @legalStorageTitle.
  ///
  /// In it, this message translates to:
  /// **'I tuoi dati restano sul dispositivo'**
  String get legalStorageTitle;

  /// No description provided for @legalStorageBody.
  ///
  /// In it, this message translates to:
  /// **'Profilo, movimenti, budget, categorie, impegni e preferenze sono salvati solo su questo dispositivo. Lo sviluppatore non ha server che li ricevono, non può vederli e non li raccoglie. Il codice di accesso (in forma di hash) e le tue chiavi API sono custoditi nell\'archivio sicuro del sistema.'**
  String get legalStorageBody;

  /// No description provided for @legalNetworkTitle.
  ///
  /// In it, this message translates to:
  /// **'Quando l\'app si collega a Internet'**
  String get legalNetworkTitle;

  /// No description provided for @legalNetworkBody.
  ///
  /// In it, this message translates to:
  /// **'• Aggiornamenti: l\'app legge un file di versione da GitHub e, se lo scegli, scarica da lì l\'aggiornamento. GitHub riceve dati tecnici come il tuo indirizzo IP.\n• Scansione Gemini, Claude o ChatGPT, solo se la attivi: la foto dello scontrino viene inviata a Google, ad Anthropic o a OpenAI con la tua chiave API.\n• Modello locale, solo se lo attivi: la foto viene inviata all\'indirizzo che hai inserito.\n• OCR su dispositivo Android: foto e testo sono elaborati sul telefono, ma il componente ML Kit di Google invia a Google dati tecnici di utilizzo e prestazioni. Su iPhone il riconoscimento usa Apple Vision sul dispositivo.\n• Utenti attivi, solo se accetti: una volta al giorno l\'app comunica al sito dello sviluppatore di essere stata aperta e, la prima volta, che è una nuova installazione. Non invia identificativi né tuoi contenuti: il sito salva solo il numero totale di aperture di ogni giorno. Come per ogni connessione, Cloudflare, che ospita il sito, riceve l\'indirizzo IP; lo sviluppatore non lo salva.\n• Feedback, solo quando premi Invia: allo stesso sito arrivano il messaggio, l\'email se la scrivi, la lingua, la versione dell\'app e il sistema.'**
  String get legalNetworkBody;

  /// No description provided for @legalPermissionsTitle.
  ///
  /// In it, this message translates to:
  /// **'Autorizzazioni'**
  String get legalPermissionsTitle;

  /// No description provided for @legalPermissionsBody.
  ///
  /// In it, this message translates to:
  /// **'Fotocamera, foto, calendario, notifiche e biometria sono facoltativi e usati solo per le relative funzioni. L\'app non riceve mai i dati della tua impronta o del tuo volto. Puoi revocare i permessi in qualsiasi momento dalle impostazioni di sistema.'**
  String get legalPermissionsBody;

  /// No description provided for @legalRightsTitle.
  ///
  /// In it, this message translates to:
  /// **'Il controllo sui tuoi dati'**
  String get legalRightsTitle;

  /// No description provided for @legalRightsBody.
  ///
  /// In it, this message translates to:
  /// **'Puoi modificare i tuoi dati nell\'app, esportare i movimenti in CSV o Excel ed eliminare tutto da Impostazioni → Zona pericolosa → Elimina tutti i dati. Per i dati trattati da Google, Anthropic, OpenAI o GitHub valgono le loro informative.'**
  String get legalRightsBody;

  /// No description provided for @legalFinanceTitle.
  ///
  /// In it, this message translates to:
  /// **'Nessuna consulenza finanziaria'**
  String get legalFinanceTitle;

  /// No description provided for @legalFinanceBody.
  ///
  /// In it, this message translates to:
  /// **'Diamond-Aevum è uno strumento di annotazione personale. Non fornisce consulenza finanziaria, fiscale, contabile o di investimento, non si collega a conti bancari e non muove denaro.'**
  String get legalFinanceBody;

  /// No description provided for @legalReceiptsTitle.
  ///
  /// In it, this message translates to:
  /// **'Scontrini e lettura automatica'**
  String get legalReceiptsTitle;

  /// No description provided for @legalReceiptsBody.
  ///
  /// In it, this message translates to:
  /// **'I valori letti da AI o OCR possono essere errati: controllali sempre prima di salvare. La scansione non sostituisce il documento originale: conservalo quando ti serve per garanzie, detrazioni o obblighi fiscali.'**
  String get legalReceiptsBody;

  /// No description provided for @legalTrademarksTitle.
  ///
  /// In it, this message translates to:
  /// **'Marchi'**
  String get legalTrademarksTitle;

  /// No description provided for @legalTrademarksBody.
  ///
  /// In it, this message translates to:
  /// **'Google, Gemini, Claude, ChatGPT, Apple e gli altri nomi e loghi appartengono ai rispettivi proprietari. Diamond-Aevum è un progetto indipendente, non affiliato né approvato da loro.'**
  String get legalTrademarksBody;

  /// No description provided for @legalContactTitle.
  ///
  /// In it, this message translates to:
  /// **'Contatti'**
  String get legalContactTitle;

  /// No description provided for @legalContactBody.
  ///
  /// In it, this message translates to:
  /// **'Per domande, usa Invia feedback in Impostazioni → Feedback: il messaggio arriva in privato allo sviluppatore. Puoi anche aprire una segnalazione su GitHub, ma lì è pubblica: non inserire dati personali.\nEmail: app@stefanopislaru.com'**
  String get legalContactBody;

  /// No description provided for @legalContactLink.
  ///
  /// In it, this message translates to:
  /// **'Apri il progetto su GitHub'**
  String get legalContactLink;

  /// No description provided for @licensesRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Licenze open source'**
  String get licensesRowTitle;

  /// No description provided for @licensesRowSub.
  ///
  /// In it, this message translates to:
  /// **'Font Inter, Flutter e librerie'**
  String get licensesRowSub;

  /// No description provided for @settingsSectionDanger.
  ///
  /// In it, this message translates to:
  /// **'Zona pericolosa'**
  String get settingsSectionDanger;

  /// No description provided for @eraseRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina tutti i dati'**
  String get eraseRowTitle;

  /// No description provided for @eraseRowSub.
  ///
  /// In it, this message translates to:
  /// **'Cancella tutto e ricomincia da zero'**
  String get eraseRowSub;

  /// No description provided for @eraseConfirmTitle.
  ///
  /// In it, this message translates to:
  /// **'Eliminare tutti i dati?'**
  String get eraseConfirmTitle;

  /// No description provided for @eraseConfirmBody.
  ///
  /// In it, this message translates to:
  /// **'Verranno eliminati da questo dispositivo profilo, movimenti, budget, categorie, impegni dell\'app, foto, codice di accesso, chiave API, preferenze e log.\n\nI file esportati e gli eventi nei calendari del telefono resteranno. Se vuoi una copia, esporta prima i dati.'**
  String get eraseConfirmBody;

  /// No description provided for @eraseVerifyTitle.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice per eliminare i dati'**
  String get eraseVerifyTitle;

  /// No description provided for @eraseFinalTitle.
  ///
  /// In it, this message translates to:
  /// **'L\'operazione è irreversibile'**
  String get eraseFinalTitle;

  /// No description provided for @eraseFinalBody.
  ///
  /// In it, this message translates to:
  /// **'Non sarà possibile recuperare i dati. Vuoi eliminarli definitivamente?'**
  String get eraseFinalBody;

  /// No description provided for @eraseFinalAction.
  ///
  /// In it, this message translates to:
  /// **'Elimina tutto'**
  String get eraseFinalAction;

  /// No description provided for @currencyCommonHeading.
  ///
  /// In it, this message translates to:
  /// **'PIÙ COMUNI'**
  String get currencyCommonHeading;

  /// No description provided for @currencyAllHeading.
  ///
  /// In it, this message translates to:
  /// **'TUTTE LE VALUTE'**
  String get currencyAllHeading;

  /// No description provided for @currencySearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca valuta o Paese'**
  String get currencySearchHint;

  /// No description provided for @currencySearchEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna valuta trovata.'**
  String get currencySearchEmpty;

  /// No description provided for @currencyNoConversionNote.
  ///
  /// In it, this message translates to:
  /// **'Gli importi già salvati non vengono convertiti.'**
  String get currencyNoConversionNote;

  /// No description provided for @calendarTypeEvent.
  ///
  /// In it, this message translates to:
  /// **'Evento'**
  String get calendarTypeEvent;

  /// No description provided for @calendarTypeChecklist.
  ///
  /// In it, this message translates to:
  /// **'Checklist'**
  String get calendarTypeChecklist;

  /// No description provided for @calendarTypeEventSub.
  ///
  /// In it, this message translates to:
  /// **'Salvato nel calendario del telefono, con un avviso.'**
  String get calendarTypeEventSub;

  /// No description provided for @calendarTypeChecklistSub.
  ///
  /// In it, this message translates to:
  /// **'Resta solo in quest\'app e si può spuntare. Non invia avvisi.'**
  String get calendarTypeChecklistSub;

  /// No description provided for @calendarReminderRow.
  ///
  /// In it, this message translates to:
  /// **'Avviso'**
  String get calendarReminderRow;

  /// No description provided for @calendarReminderNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuno'**
  String get calendarReminderNone;

  /// No description provided for @calendarReminderAtTime.
  ///
  /// In it, this message translates to:
  /// **'All\'ora dell\'evento'**
  String get calendarReminderAtTime;

  /// No description provided for @calendarReminderMinutesBefore.
  ///
  /// In it, this message translates to:
  /// **'{count} min prima'**
  String calendarReminderMinutesBefore(int count);

  /// No description provided for @calendarReminderHourBefore.
  ///
  /// In it, this message translates to:
  /// **'1 ora prima'**
  String get calendarReminderHourBefore;

  /// No description provided for @calendarReminderDayBefore.
  ///
  /// In it, this message translates to:
  /// **'1 giorno prima'**
  String get calendarReminderDayBefore;

  /// No description provided for @calendarReminderDayBeforeAt9.
  ///
  /// In it, this message translates to:
  /// **'Giorno prima, 9:00'**
  String get calendarReminderDayBeforeAt9;

  /// No description provided for @calendarEventSavedToast.
  ///
  /// In it, this message translates to:
  /// **'Salvato nel calendario {name}'**
  String calendarEventSavedToast(String name);

  /// No description provided for @calendarErrorPermission.
  ///
  /// In it, this message translates to:
  /// **'Per salvare l\'evento nel telefono serve il permesso per il calendario. Consentilo, oppure scegli Checklist.'**
  String get calendarErrorPermission;

  /// No description provided for @calendarErrorSave.
  ///
  /// In it, this message translates to:
  /// **'Il calendario del telefono non ha accettato la modifica. Riprova, oppure falla dall\'app del calendario.'**
  String get calendarErrorSave;

  /// No description provided for @betaDialogTitle.
  ///
  /// In it, this message translates to:
  /// **'Versione beta'**
  String get betaDialogTitle;

  /// No description provided for @betaDialogBody.
  ///
  /// In it, this message translates to:
  /// **'Diamond-Aevum è ancora in sviluppo: qualcosa può cambiare o non funzionare alla perfezione. Per sicurezza esporta ogni tanto i tuoi dati dalle Impostazioni.'**
  String get betaDialogBody;

  /// No description provided for @aiKeyCheckingTitle.
  ///
  /// In it, this message translates to:
  /// **'Provo la chiave…'**
  String get aiKeyCheckingTitle;

  /// No description provided for @aiKeyCheckingBody.
  ///
  /// In it, this message translates to:
  /// **'Invio a {provider} una piccola richiesta di prova.'**
  String aiKeyCheckingBody(String provider);

  /// No description provided for @aiKeyWorkingTitle.
  ///
  /// In it, this message translates to:
  /// **'La chiave funziona'**
  String get aiKeyWorkingTitle;

  /// No description provided for @aiKeyWorkingBody.
  ///
  /// In it, this message translates to:
  /// **'{provider} ha risposto. Ora puoi scansionare gli scontrini.'**
  String aiKeyWorkingBody(String provider);

  /// No description provided for @aiKeyQuotaTitle.
  ///
  /// In it, this message translates to:
  /// **'Chiave valida, limite raggiunto'**
  String get aiKeyQuotaTitle;

  /// No description provided for @aiKeyQuotaBody.
  ///
  /// In it, this message translates to:
  /// **'{company} riconosce la chiave, ma le richieste disponibili sono finite per ora. È stata salvata: riprova più tardi.'**
  String aiKeyQuotaBody(String company);

  /// No description provided for @aiKeyRejectedTitle.
  ///
  /// In it, this message translates to:
  /// **'La chiave non funziona'**
  String get aiKeyRejectedTitle;

  /// No description provided for @aiKeyRejectedBody.
  ///
  /// In it, this message translates to:
  /// **'{company} l\'ha rifiutata, quindi non è stata salvata. Controlla di averla copiata per intero.'**
  String aiKeyRejectedBody(String company);

  /// No description provided for @aiKeyUnreachableTitle.
  ///
  /// In it, this message translates to:
  /// **'Non riesco a verificarla'**
  String get aiKeyUnreachableTitle;

  /// No description provided for @aiKeyUnreachableBody.
  ///
  /// In it, this message translates to:
  /// **'{provider} non ha risposto. Controlla la connessione e riprova.'**
  String aiKeyUnreachableBody(String provider);

  /// No description provided for @aiKeyFixAction.
  ///
  /// In it, this message translates to:
  /// **'Correggi la chiave'**
  String get aiKeyFixAction;

  /// No description provided for @aiKeyRetryAction.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get aiKeyRetryAction;

  /// No description provided for @aiKeySaveAnywayAction.
  ///
  /// In it, this message translates to:
  /// **'Salva senza verificare'**
  String get aiKeySaveAnywayAction;

  /// No description provided for @checklistNewTitle.
  ///
  /// In it, this message translates to:
  /// **'Nuova checklist'**
  String get checklistNewTitle;

  /// No description provided for @checklistEditTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifica checklist'**
  String get checklistEditTitle;

  /// No description provided for @checklistTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Spesa, cose da pagare...'**
  String get checklistTitleHint;

  /// No description provided for @checklistItemsLabel.
  ///
  /// In it, this message translates to:
  /// **'Voci'**
  String get checklistItemsLabel;

  /// No description provided for @checklistItemHint.
  ///
  /// In it, this message translates to:
  /// **'Voce {number}'**
  String checklistItemHint(int number);

  /// No description provided for @checklistAddItem.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi voce'**
  String get checklistAddItem;

  /// No description provided for @paydayReminderRow.
  ///
  /// In it, this message translates to:
  /// **'Avviso dello stipendio'**
  String get paydayReminderRow;

  /// No description provided for @paydayReminderRowSub.
  ///
  /// In it, this message translates to:
  /// **'Verso le 9:00 del giorno dello stipendio'**
  String get paydayReminderRowSub;

  /// No description provided for @paydayReminderTitle.
  ///
  /// In it, this message translates to:
  /// **'Oggi è il giorno dello stipendio'**
  String get paydayReminderTitle;

  /// No description provided for @paydayReminderBody.
  ///
  /// In it, this message translates to:
  /// **'Inizia un nuovo periodo. Quando arriva, registra l\'entrata.'**
  String get paydayReminderBody;

  /// No description provided for @notificationsBenefitReceipt.
  ///
  /// In it, this message translates to:
  /// **'Avviso quando la lettura di uno scontrino è finita'**
  String get notificationsBenefitReceipt;

  /// No description provided for @paydaySnoozeAction.
  ///
  /// In it, this message translates to:
  /// **'Ricordamelo stasera'**
  String get paydaySnoozeAction;

  /// No description provided for @paydaySnoozedLabel.
  ///
  /// In it, this message translates to:
  /// **'Te lo ricordo stasera verso le 20:00.'**
  String get paydaySnoozedLabel;

  /// No description provided for @paydayCardAdd.
  ///
  /// In it, this message translates to:
  /// **'Registra l\'entrata'**
  String get paydayCardAdd;

  /// No description provided for @paydayEveningTitle.
  ///
  /// In it, this message translates to:
  /// **'È arrivato lo stipendio?'**
  String get paydayEveningTitle;

  /// No description provided for @paydayEveningBody.
  ///
  /// In it, this message translates to:
  /// **'Se è arrivato, registra l\'entrata.'**
  String get paydayEveningBody;

  /// No description provided for @aiClaudeConsentDataBody.
  ///
  /// In it, this message translates to:
  /// **'• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di Anthropic usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).'**
  String get aiClaudeConsentDataBody;

  /// No description provided for @aiConsentUsageHeading.
  ///
  /// In it, this message translates to:
  /// **'Come {company} usa le foto'**
  String aiConsentUsageHeading(String company);

  /// No description provided for @aiClaudeConsentUsageBody.
  ///
  /// In it, this message translates to:
  /// **'• Secondo i termini commerciali di Anthropic, i dati inviati tramite API non vengono usati per addestrare i modelli, salvo tuo consenso.\n• Anthropic li conserva di norma per 30 giorni, più a lungo solo in casi particolari come obblighi di legge o abusi.\n• Il servizio è a pagamento: i costi vengono addebitati al tuo account Anthropic.'**
  String get aiClaudeConsentUsageBody;

  /// No description provided for @aiChatGptConsentDataBody.
  ///
  /// In it, this message translates to:
  /// **'• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di OpenAI usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).'**
  String get aiChatGptConsentDataBody;

  /// No description provided for @aiChatGptConsentUsageBody.
  ///
  /// In it, this message translates to:
  /// **'• Secondo i termini commerciali di OpenAI, i dati inviati tramite API non vengono usati per addestrare i modelli, salvo tuo consenso.\n• OpenAI li conserva di norma per 30 giorni, più a lungo solo in casi particolari come obblighi di legge o abusi.\n• Il servizio è a pagamento: i costi vengono addebitati al tuo account OpenAI.'**
  String get aiChatGptConsentUsageBody;

  /// No description provided for @aiTermsLinkLabel.
  ///
  /// In it, this message translates to:
  /// **'Leggi i termini di {company}'**
  String aiTermsLinkLabel(String company);

  /// No description provided for @aiConsentCheckbox.
  ///
  /// In it, this message translates to:
  /// **'Ho almeno 18 anni, accetto i termini di {company} e comprendo che le foto degli scontrini vengono inviate dal mio dispositivo a {company}.'**
  String aiConsentCheckbox(String company);

  /// No description provided for @aiEnableProviderRow.
  ///
  /// In it, this message translates to:
  /// **'Abilita {provider}'**
  String aiEnableProviderRow(String provider);

  /// No description provided for @aiKeyNoCreditTitle.
  ///
  /// In it, this message translates to:
  /// **'Chiave valida, manca il credito'**
  String get aiKeyNoCreditTitle;

  /// No description provided for @aiKeyNoCreditBody.
  ///
  /// In it, this message translates to:
  /// **'{company} riconosce la chiave, ma sul tuo account non c\'è credito. È stata salvata: aggiungi credito per scansionare.'**
  String aiKeyNoCreditBody(String company);

  /// No description provided for @receiptScanErrorNoCredit.
  ///
  /// In it, this message translates to:
  /// **'Il credito del tuo account {company} è finito. Aggiungine altro o scegli un altro provider.'**
  String receiptScanErrorNoCredit(String company);

  /// No description provided for @receiptScanErrorLocalModel.
  ///
  /// In it, this message translates to:
  /// **'Il modello non è più disponibile sul server o non legge le immagini. Controllalo in Impostazioni → Avanzate.'**
  String get receiptScanErrorLocalModel;

  /// No description provided for @localModelName.
  ///
  /// In it, this message translates to:
  /// **'Modello locale'**
  String get localModelName;

  /// No description provided for @localModelShort.
  ///
  /// In it, this message translates to:
  /// **'Locale'**
  String get localModelShort;

  /// No description provided for @localModelRowSub.
  ///
  /// In it, this message translates to:
  /// **'Per esperti: un\'AI installata sul tuo computer'**
  String get localModelRowSub;

  /// No description provided for @localModelIntro.
  ///
  /// In it, this message translates to:
  /// **'Usa un modello che gira su un tuo computer, server o sul telefono. La foto va solo all\'indirizzo che inserisci qui.'**
  String get localModelIntro;

  /// No description provided for @localModelHelp.
  ///
  /// In it, this message translates to:
  /// **'Funziona con Ollama, LM Studio, llama.cpp e gli altri programmi compatibili con le API di OpenAI. Il modello deve saper leggere le immagini. Telefono e computer devono essere sulla stessa rete, e il programma deve accettare connessioni dalla rete (in Ollama: OLLAMA_HOST=0.0.0.0).'**
  String get localModelHelp;

  /// No description provided for @localModelAddressLabel.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo del server'**
  String get localModelAddressLabel;

  /// No description provided for @localModelKeyLabel.
  ///
  /// In it, this message translates to:
  /// **'Chiave API (facoltativa)'**
  String get localModelKeyLabel;

  /// No description provided for @localModelModelLabel.
  ///
  /// In it, this message translates to:
  /// **'Modello'**
  String get localModelModelLabel;

  /// No description provided for @localModelModelHint.
  ///
  /// In it, this message translates to:
  /// **'Nome del modello'**
  String get localModelModelHint;

  /// No description provided for @localModelFindAction.
  ///
  /// In it, this message translates to:
  /// **'Cerca i modelli'**
  String get localModelFindAction;

  /// No description provided for @localModelNoneFound.
  ///
  /// In it, this message translates to:
  /// **'Il server risponde, ma non ha modelli. Scaricane uno o scrivi il nome a mano.'**
  String get localModelNoneFound;

  /// No description provided for @localModelAddressInvalid.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo non valido. Esempio: 192.168.1.10:11434'**
  String get localModelAddressInvalid;

  /// No description provided for @localModelAddressHttps.
  ///
  /// In it, this message translates to:
  /// **'Fuori dalla rete di casa serve un indirizzo https, altrimenti le foto viaggerebbero in chiaro.'**
  String get localModelAddressHttps;

  /// No description provided for @localModelCheckingTitle.
  ///
  /// In it, this message translates to:
  /// **'Provo il modello…'**
  String get localModelCheckingTitle;

  /// No description provided for @localModelCheckingBody.
  ///
  /// In it, this message translates to:
  /// **'Il primo avvio può richiedere qualche minuto.'**
  String get localModelCheckingBody;

  /// No description provided for @localModelWorkingTitle.
  ///
  /// In it, this message translates to:
  /// **'Il modello funziona'**
  String get localModelWorkingTitle;

  /// No description provided for @localModelFailedTitle.
  ///
  /// In it, this message translates to:
  /// **'Il modello non risponde bene'**
  String get localModelFailedTitle;

  /// No description provided for @localModelUnreachableTitle.
  ///
  /// In it, this message translates to:
  /// **'Server non raggiungibile'**
  String get localModelUnreachableTitle;

  /// No description provided for @localModelUnreachableBody.
  ///
  /// In it, this message translates to:
  /// **'Controlla che il programma sia acceso, che l\'indirizzo sia giusto e che il telefono sia sulla stessa rete.'**
  String get localModelUnreachableBody;

  /// No description provided for @localModelKeyRejected.
  ///
  /// In it, this message translates to:
  /// **'Il server ha rifiutato la chiave API.'**
  String get localModelKeyRejected;

  /// No description provided for @localModelMissing.
  ///
  /// In it, this message translates to:
  /// **'Il server non conosce questo modello. Controlla il nome o l\'indirizzo.'**
  String get localModelMissing;

  /// No description provided for @localModelNoVision.
  ///
  /// In it, this message translates to:
  /// **'Questo modello non legge le immagini. Scegline uno che le supporti.'**
  String get localModelNoVision;

  /// No description provided for @localModelIncompatible.
  ///
  /// In it, this message translates to:
  /// **'Il server ha risposto in un modo che l\'app non capisce.'**
  String get localModelIncompatible;

  /// No description provided for @localModelFixAction.
  ///
  /// In it, this message translates to:
  /// **'Modifica i dati'**
  String get localModelFixAction;

  /// No description provided for @localModelRemoveAction.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi il modello'**
  String get localModelRemoveAction;

  /// No description provided for @localModelSavedToast.
  ///
  /// In it, this message translates to:
  /// **'Modello locale salvato'**
  String get localModelSavedToast;

  /// No description provided for @localModelRemovedToast.
  ///
  /// In it, this message translates to:
  /// **'Modello locale rimosso'**
  String get localModelRemovedToast;

  /// No description provided for @importTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa movimenti'**
  String get importTitle;

  /// No description provided for @importReading.
  ///
  /// In it, this message translates to:
  /// **'Leggo il file…'**
  String get importReading;

  /// No description provided for @importSaving.
  ///
  /// In it, this message translates to:
  /// **'Salvo i movimenti…'**
  String get importSaving;

  /// No description provided for @importFoundTitle.
  ///
  /// In it, this message translates to:
  /// **'{count} movimenti da importare'**
  String importFoundTitle(int count);

  /// No description provided for @importNothingTitle.
  ///
  /// In it, this message translates to:
  /// **'Niente di nuovo da importare'**
  String get importNothingTitle;

  /// No description provided for @importPeriod.
  ///
  /// In it, this message translates to:
  /// **'Dal {start} al {end}'**
  String importPeriod(String start, String end);

  /// No description provided for @importIncomeLine.
  ///
  /// In it, this message translates to:
  /// **'Entrate ({count})'**
  String importIncomeLine(int count);

  /// No description provided for @importExpenseLine.
  ///
  /// In it, this message translates to:
  /// **'Uscite ({count})'**
  String importExpenseLine(int count);

  /// No description provided for @importSkippedTitle.
  ///
  /// In it, this message translates to:
  /// **'Righe lasciate fuori'**
  String get importSkippedTitle;

  /// No description provided for @importSkippedDuplicates.
  ///
  /// In it, this message translates to:
  /// **'Già presenti nell\'app'**
  String get importSkippedDuplicates;

  /// No description provided for @importSkippedTransfers.
  ///
  /// In it, this message translates to:
  /// **'Spostamenti tra i tuoi conti'**
  String get importSkippedTransfers;

  /// No description provided for @importSkippedUnfinished.
  ///
  /// In it, this message translates to:
  /// **'In attesa, annullate o rifiutate'**
  String get importSkippedUnfinished;

  /// No description provided for @importSkippedUnreadable.
  ///
  /// In it, this message translates to:
  /// **'Senza una data o un importo valido'**
  String get importSkippedUnreadable;

  /// No description provided for @importForeignTitle.
  ///
  /// In it, this message translates to:
  /// **'Includi gli importi in altra valuta'**
  String get importForeignTitle;

  /// No description provided for @importForeignSub.
  ///
  /// In it, this message translates to:
  /// **'{count} movimenti in {currencies}. Il numero resta uguale, senza conversione.'**
  String importForeignSub(int count, String currencies);

  /// No description provided for @importCreateCategories.
  ///
  /// In it, this message translates to:
  /// **'Crea le categorie mancanti ({count})'**
  String importCreateCategories(int count);

  /// No description provided for @importMonthFirst.
  ///
  /// In it, this message translates to:
  /// **'Il mese viene prima del giorno'**
  String get importMonthFirst;

  /// No description provided for @importMonthFirstSub.
  ///
  /// In it, this message translates to:
  /// **'Le date del file si possono leggere in due modi: controlla il periodo qui sopra.'**
  String get importMonthFirstSub;

  /// No description provided for @importColumnsTitle.
  ///
  /// In it, this message translates to:
  /// **'Colonne del file'**
  String get importColumnsTitle;

  /// No description provided for @importColumnsHint.
  ///
  /// In it, this message translates to:
  /// **'Se qualcosa non torna, tocca una voce e scegli la colonna giusta.'**
  String get importColumnsHint;

  /// No description provided for @importColumnsNeeded.
  ///
  /// In it, this message translates to:
  /// **'Non riesco a riconoscere tutte le colonne. Indica almeno la data e l\'importo.'**
  String get importColumnsNeeded;

  /// No description provided for @importColumnNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna'**
  String get importColumnNone;

  /// No description provided for @importColumnNumber.
  ///
  /// In it, this message translates to:
  /// **'Colonna {number}'**
  String importColumnNumber(int number);

  /// No description provided for @importFieldDate.
  ///
  /// In it, this message translates to:
  /// **'Data'**
  String get importFieldDate;

  /// No description provided for @importFieldAmount.
  ///
  /// In it, this message translates to:
  /// **'Importo'**
  String get importFieldAmount;

  /// No description provided for @importFieldIncome.
  ///
  /// In it, this message translates to:
  /// **'Importo entrate'**
  String get importFieldIncome;

  /// No description provided for @importFieldExpense.
  ///
  /// In it, this message translates to:
  /// **'Importo uscite'**
  String get importFieldExpense;

  /// No description provided for @importFieldType.
  ///
  /// In it, this message translates to:
  /// **'Entrata o uscita'**
  String get importFieldType;

  /// No description provided for @importFieldCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria'**
  String get importFieldCategory;

  /// No description provided for @importFieldNote.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get importFieldNote;

  /// No description provided for @importFieldCurrency.
  ///
  /// In it, this message translates to:
  /// **'Valuta'**
  String get importFieldCurrency;

  /// No description provided for @importAction.
  ///
  /// In it, this message translates to:
  /// **'Importa'**
  String get importAction;

  /// No description provided for @importDoneTitle.
  ///
  /// In it, this message translates to:
  /// **'Importazione completata'**
  String get importDoneTitle;

  /// No description provided for @importErrorTitle.
  ///
  /// In it, this message translates to:
  /// **'Non riesco a leggere il file'**
  String get importErrorTitle;

  /// No description provided for @importErrorOldExcel.
  ///
  /// In it, this message translates to:
  /// **'È un file Excel del vecchio tipo .xls o protetto da password. Aprilo con Excel, Fogli Google o LibreOffice, salvalo come .xlsx o CSV e riprova.'**
  String get importErrorOldExcel;

  /// No description provided for @importErrorEmpty.
  ///
  /// In it, this message translates to:
  /// **'Il file è vuoto oppure supera i 20 MB.'**
  String get importErrorEmpty;

  /// No description provided for @importErrorUnreadable.
  ///
  /// In it, this message translates to:
  /// **'Il contenuto non è una tabella che l\'app conosce. Servono un file CSV, Excel (.xlsx) o OpenDocument (.ods).'**
  String get importErrorUnreadable;

  /// No description provided for @feedbackRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Invia feedback'**
  String get feedbackRowTitle;

  /// No description provided for @feedbackRowSub.
  ///
  /// In it, this message translates to:
  /// **'Segnala un problema o proponi una funzione'**
  String get feedbackRowSub;

  /// No description provided for @languageSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca una lingua'**
  String get languageSearchHint;

  /// No description provided for @languageSearchEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna lingua trovata.'**
  String get languageSearchEmpty;

  /// No description provided for @amountsHiddenToast.
  ///
  /// In it, this message translates to:
  /// **'Dati nascosti'**
  String get amountsHiddenToast;

  /// No description provided for @amountsShownToast.
  ///
  /// In it, this message translates to:
  /// **'Dati visibili'**
  String get amountsShownToast;

  /// No description provided for @helpRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Come funziona l\'app'**
  String get helpRowTitle;

  /// No description provided for @helpRowSub.
  ///
  /// In it, this message translates to:
  /// **'Le cose principali, in parole semplici'**
  String get helpRowSub;

  /// No description provided for @helpCycleTitle.
  ///
  /// In it, this message translates to:
  /// **'Da uno stipendio all\'altro'**
  String get helpCycleTitle;

  /// No description provided for @helpCycleBody.
  ///
  /// In it, this message translates to:
  /// **'Scegli il giorno in cui vieni pagato. Se è il 27, per l\'app il mese va dal 27 al 26. L\'importo grande in Home è quello che ti resta: le entrate meno le uscite.'**
  String get helpCycleBody;

  /// No description provided for @helpMoneyTitle.
  ///
  /// In it, this message translates to:
  /// **'Entrate e uscite'**
  String get helpMoneyTitle;

  /// No description provided for @helpMoneyBody.
  ///
  /// In it, this message translates to:
  /// **'In Finanza premi Aggiungi e scrivi quanto hai speso o ricevuto. In Grafico vedi dove vanno i soldi e puoi mettere un limite di spesa a ogni categoria.'**
  String get helpMoneyBody;

  /// No description provided for @helpReceiptsTitle.
  ///
  /// In it, this message translates to:
  /// **'Scontrini'**
  String get helpReceiptsTitle;

  /// No description provided for @helpReceiptsBody.
  ///
  /// In it, this message translates to:
  /// **'Fotografa uno scontrino e l\'app prova a scrivere da sola importo, data e negozio. Può sbagliare: controlla sempre prima di salvare.'**
  String get helpReceiptsBody;

  /// No description provided for @helpCalendarTitle.
  ///
  /// In it, this message translates to:
  /// **'Impegni e liste'**
  String get helpCalendarTitle;

  /// No description provided for @helpCalendarBody.
  ///
  /// In it, this message translates to:
  /// **'In Calendario vedi cosa hai speso ogni giorno, segni gli impegni e fai liste da spuntare.'**
  String get helpCalendarBody;

  /// No description provided for @helpDataTitle.
  ///
  /// In it, this message translates to:
  /// **'Dove sono i tuoi dati'**
  String get helpDataTitle;

  /// No description provided for @helpDataBody.
  ///
  /// In it, this message translates to:
  /// **'Solo su questo telefono, senza account. Se perdi il telefono o elimini l\'app, perdi anche i dati: ogni tanto salvane una copia con Esporta dati.'**
  String get helpDataBody;

  /// No description provided for @usageRowTitle.
  ///
  /// In it, this message translates to:
  /// **'Conteggio utenti attivi'**
  String get usageRowTitle;

  /// No description provided for @usageRowSub.
  ///
  /// In it, this message translates to:
  /// **'Conta chi usa l\'app, senza nome né importi'**
  String get usageRowSub;

  /// No description provided for @usageStepTitle.
  ///
  /// In it, this message translates to:
  /// **'Possiamo contarti tra chi usa l\'app?'**
  String get usageStepTitle;

  /// No description provided for @usageStepSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Serve solo a sapere quante persone usano Diamond-Aevum. Nient\'altro.'**
  String get usageStepSubtitle;

  /// No description provided for @usageSentTitle.
  ///
  /// In it, this message translates to:
  /// **'Cosa viene inviato, una volta al giorno'**
  String get usageSentTitle;

  /// No description provided for @usageSentBody.
  ///
  /// In it, this message translates to:
  /// **'Solo che l\'app è stata aperta e, la prima volta, che è una nuova installazione.'**
  String get usageSentBody;

  /// No description provided for @usageNotSentTitle.
  ///
  /// In it, this message translates to:
  /// **'Cosa non viene inviato'**
  String get usageNotSentTitle;

  /// No description provided for @usageNotSentBody.
  ///
  /// In it, this message translates to:
  /// **'Nome, email, importi, movimenti, impegni e quello che fai nell\'app.'**
  String get usageNotSentBody;

  /// No description provided for @usageChangeNote.
  ///
  /// In it, this message translates to:
  /// **'Puoi cambiare idea quando vuoi in Impostazioni → Privacy.'**
  String get usageChangeNote;

  /// No description provided for @usageAccept.
  ///
  /// In it, this message translates to:
  /// **'Sì, contami'**
  String get usageAccept;

  /// No description provided for @usageDecline.
  ///
  /// In it, this message translates to:
  /// **'No, grazie'**
  String get usageDecline;

  /// No description provided for @feedbackIntro.
  ///
  /// In it, this message translates to:
  /// **'Il messaggio arriva in privato allo sviluppatore.'**
  String get feedbackIntro;

  /// No description provided for @feedbackMessageLabel.
  ///
  /// In it, this message translates to:
  /// **'Messaggio'**
  String get feedbackMessageLabel;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In it, this message translates to:
  /// **'Cosa non funziona o cosa vorresti?'**
  String get feedbackMessageHint;

  /// No description provided for @feedbackEmailLabel.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get feedbackEmailLabel;

  /// No description provided for @feedbackEmailHint.
  ///
  /// In it, this message translates to:
  /// **'Solo se vuoi una risposta'**
  String get feedbackEmailHint;

  /// No description provided for @feedbackAttached.
  ///
  /// In it, this message translates to:
  /// **'Con il messaggio partono anche la lingua, la versione dell\'app e il sistema: {details}.'**
  String feedbackAttached(String details);

  /// No description provided for @feedbackSend.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get feedbackSend;

  /// No description provided for @feedbackSentTitle.
  ///
  /// In it, this message translates to:
  /// **'Grazie!'**
  String get feedbackSentTitle;

  /// No description provided for @feedbackSentBody.
  ///
  /// In it, this message translates to:
  /// **'Il messaggio è arrivato.'**
  String get feedbackSentBody;

  /// No description provided for @feedbackErrorEmail.
  ///
  /// In it, this message translates to:
  /// **'Controlla l\'email: sembra scritta male.'**
  String get feedbackErrorEmail;

  /// No description provided for @feedbackErrorTooMany.
  ///
  /// In it, this message translates to:
  /// **'Troppi invii in poco tempo. Riprova tra qualche minuto.'**
  String get feedbackErrorTooMany;

  /// No description provided for @feedbackErrorFailed.
  ///
  /// In it, this message translates to:
  /// **'Invio non riuscito. Il testo è ancora qui: controlla la connessione e riprova.'**
  String get feedbackErrorFailed;

  /// No description provided for @recurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Pagamenti ricorrenti'**
  String get recurringTitle;

  /// No description provided for @recurringIntro.
  ///
  /// In it, this message translates to:
  /// **'Affitto, abbonamenti, bollette: scrivili una volta e il giorno giusto l\'app li aggiunge da sola ai movimenti. I soldi non si spostano, è solo un promemoria nei conti.'**
  String get recurringIntro;

  /// No description provided for @recurringNoteHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Affitto'**
  String get recurringNoteHint;

  /// No description provided for @recurringEveryLabel.
  ///
  /// In it, this message translates to:
  /// **'Si ripete'**
  String get recurringEveryLabel;

  /// No description provided for @repeatWeek.
  ///
  /// In it, this message translates to:
  /// **'Ogni settimana'**
  String get repeatWeek;

  /// No description provided for @repeatMonth.
  ///
  /// In it, this message translates to:
  /// **'Ogni mese'**
  String get repeatMonth;

  /// No description provided for @repeatTwoMonths.
  ///
  /// In it, this message translates to:
  /// **'Ogni 2 mesi'**
  String get repeatTwoMonths;

  /// No description provided for @repeatThreeMonths.
  ///
  /// In it, this message translates to:
  /// **'Ogni 3 mesi'**
  String get repeatThreeMonths;

  /// No description provided for @repeatYear.
  ///
  /// In it, this message translates to:
  /// **'Ogni anno'**
  String get repeatYear;

  /// No description provided for @recurringNextLabel.
  ///
  /// In it, this message translates to:
  /// **'Prossima volta'**
  String get recurringNextLabel;

  /// No description provided for @recurringDeleteNote.
  ///
  /// In it, this message translates to:
  /// **'I movimenti già aggiunti restano.'**
  String get recurringDeleteNote;

  /// No description provided for @recurringUpcoming.
  ///
  /// In it, this message translates to:
  /// **'In arrivo prima dello stipendio: {amount}'**
  String recurringUpcoming(String amount);

  /// No description provided for @widgetDescription.
  ///
  /// In it, this message translates to:
  /// **'Quanto ti resta fino al prossimo stipendio'**
  String get widgetDescription;

  /// No description provided for @widgetStale.
  ///
  /// In it, this message translates to:
  /// **'Apri l\'app per aggiornare'**
  String get widgetStale;

  /// No description provided for @securityWidgetRow.
  ///
  /// In it, this message translates to:
  /// **'Mostra importi nel widget'**
  String get securityWidgetRow;

  /// No description provided for @securityWidgetSub.
  ///
  /// In it, this message translates to:
  /// **'Se disattivato, il widget mostra dei puntini: si legge anche senza codice'**
  String get securityWidgetSub;

  /// No description provided for @helpRecurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Pagamenti ricorrenti'**
  String get helpRecurringTitle;

  /// No description provided for @helpRecurringBody.
  ///
  /// In it, this message translates to:
  /// **'In Finanza apri Pagamenti ricorrenti e scrivi quello che paghi sempre uguale, per esempio l\'affitto. Il giorno giusto l\'app lo aggiunge da sola.'**
  String get helpRecurringBody;

  /// No description provided for @helpWidgetTitle.
  ///
  /// In it, this message translates to:
  /// **'Widget'**
  String get helpWidgetTitle;

  /// No description provided for @helpWidgetBody.
  ///
  /// In it, this message translates to:
  /// **'Tieni premuto sulla schermata principale del telefono, scegli Widget e cerca Diamond Aevum: vedi quanto ti resta senza aprire l\'app.'**
  String get helpWidgetBody;

  /// No description provided for @widgetPayday.
  ///
  /// In it, this message translates to:
  /// **'{days} allo stipendio'**
  String widgetPayday(String days);

  /// No description provided for @widgetUpcoming.
  ///
  /// In it, this message translates to:
  /// **'In arrivo {amount}'**
  String widgetUpcoming(String amount);

  /// No description provided for @emailRowSub.
  ///
  /// In it, this message translates to:
  /// **'Oppure scrivi un\'email'**
  String get emailRowSub;

  /// No description provided for @emailCopiedToast.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo email copiato'**
  String get emailCopiedToast;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'el',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'tr',
    'uk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
