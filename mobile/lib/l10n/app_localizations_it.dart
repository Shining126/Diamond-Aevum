// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get appVersionTag => 'v0.0.4';

  @override
  String get navFinance => 'Finanza';

  @override
  String get navBudget => 'Grafico';

  @override
  String get navHome => 'Home';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonContinue => 'Continua';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonSkip => 'Salta';

  @override
  String get commonDone => 'Fatto';

  @override
  String get commonOptional => 'Opzionale';

  @override
  String get commonIncome => 'Entrate';

  @override
  String get commonExpense => 'Uscite';

  @override
  String get commonIncomeSingle => 'Entrata';

  @override
  String get commonExpenseSingle => 'Uscita';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Categoria';

  @override
  String get commonCategories => 'Categorie';

  @override
  String get commonAmount => 'Importo';

  @override
  String get commonNote => 'Nota';

  @override
  String get commonDate => 'Data';

  @override
  String get commonToday => 'Oggi';

  @override
  String get commonNoData => 'Nessun movimento in questo ciclo';

  @override
  String get wizardWelcomeTitle => 'Benvenuto';

  @override
  String get wizardWelcomeSubtitle =>
      'Finanze personali, ciclo stipendio reale e calendario in un unico spazio curato.';

  @override
  String get wizardStart => 'Inizia configurazione';

  @override
  String get wizardStepIdentityTitle => 'Come ti chiami?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Il tuo nome e cognome restano salvati solo sul tuo dispositivo.';

  @override
  String get wizardFirstName => 'Nome';

  @override
  String get wizardLastName => 'Cognome';

  @override
  String get wizardFirstNameHint => 'Es. Stefano';

  @override
  String get wizardLastNameHint => 'Es. Rossi';

  @override
  String get wizardStepPersonalTitle => 'Dettagli personali';

  @override
  String get wizardStepPersonalSubtitle =>
      'Servono per personalizzare il tuo profilo e le statistiche future.';

  @override
  String get wizardStepGenderTitle => 'Come ti identifichi?';

  @override
  String get wizardStepGenderSubtitle =>
      'Un passaggio rapido e facoltativo per personalizzare il tuo profilo.';

  @override
  String get wizardStepBirthTitle => 'Quando sei nato?';

  @override
  String get wizardStepBirthSubtitle =>
      'La tua data di nascita resta privata e salvata solo sul dispositivo.';

  @override
  String get wizardStepEmailTitle => 'Qual è la tua email?';

  @override
  String get wizardStepEmailSubtitle =>
      'Inserisci un indirizzo email valido per completare il tuo profilo.';

  @override
  String get wizardStepPaydayTitle => 'Quando arriva lo stipendio?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Calcoliamo ogni mese finanziario a partire da questo giorno, così il saldo è sempre reale.';

  @override
  String get wizardStepAppearanceTitle => 'Scegli la luminosità';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Puoi cambiare tra chiaro, scuro o automatico in qualsiasi momento.';

  @override
  String get wizardGender => 'Sesso';

  @override
  String get wizardGenderMale => 'Uomo';

  @override
  String get wizardGenderFemale => 'Donna';

  @override
  String get wizardGenderOther => 'Altro';

  @override
  String get wizardGenderPreferNot => 'Preferisco non dirlo';

  @override
  String get wizardBirthDate => 'Data di nascita';

  @override
  String get wizardBirthDateSelect => 'Seleziona data';

  @override
  String get wizardEmail => 'Email';

  @override
  String get wizardEmailHint => 'nome@esempio.it';

  @override
  String get wizardStepIncomeTitle => 'Entrate e stipendio';

  @override
  String get wizardStepIncomeSubtitle =>
      'Imposta il giorno in cui ricevi lo stipendio per calcolare cicli mensili reali, senza falsare il saldo.';

  @override
  String get wizardMainIncomeSource => 'Entrata principale';

  @override
  String get wizardEstimatedIncome => 'Stipendio mensile stimato';

  @override
  String get wizardPaydayLabel => 'Giorno dello stipendio';

  @override
  String wizardPaydayHelper(int day) {
    return 'Il tuo ciclo mensile partirà ogni mese dal giorno $day.';
  }

  @override
  String get wizardCurrency => 'Valuta';

  @override
  String get wizardStepSpendingTitle => 'In cosa spendi di più?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Seleziona le tue categorie di spesa più frequenti: potrai sempre modificarle.';

  @override
  String get wizardTopSpendingLabel => 'In cosa spendi di più?';

  @override
  String get wizardFinish => 'Entra in Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Stipendio';

  @override
  String get incomeSourceFreelance => 'Libera professione';

  @override
  String get incomeSourceBusiness => 'Attività propria';

  @override
  String get incomeSourcePension => 'Pensione';

  @override
  String get incomeSourceOther => 'Altro';

  @override
  String homeGreeting(String name) {
    return 'Ciao, $name';
  }

  @override
  String get homeCycleNet => 'Disponibilità';

  @override
  String get homeVsLastMonth => 'Rispetto al mese scorso';

  @override
  String homeDaysToPayday(int days) {
    return '$days giorni al prossimo stipendio';
  }

  @override
  String get homeDailyAllowance => 'Disponibile al giorno';

  @override
  String get homeCycleMovements => 'Movimenti del ciclo';

  @override
  String get homeNextPaydayLabel => 'Prossimo stipendio';

  @override
  String commonDaysShort(int days) {
    return '$days gg';
  }

  @override
  String get homeQuickAddExpense => 'Spesa';

  @override
  String get homeQuickAddIncome => 'Entrata';

  @override
  String get homeQuickAddEvent => 'Evento';

  @override
  String get homeTodayAgenda => 'Oggi in calendario';

  @override
  String get homeNoEventsToday => 'Nessun impegno programmato oggi.';

  @override
  String get homeRecentMovements => 'Ultimi movimenti';

  @override
  String get homeSeeAll => 'Vedi tutto';

  @override
  String get homeNoMovements =>
      'Aggiungi manualmente la tua prima entrata o spesa per iniziare.';

  @override
  String get financeTitle => 'Finanza';

  @override
  String get financeCycleLabel => 'Ciclo stipendio';

  @override
  String get financeChartTitle => 'Entrate e uscite a colonne';

  @override
  String get financeTransactionsTitle => 'Movimenti del ciclo';

  @override
  String get financeAddTransaction => 'Nuovo movimento';

  @override
  String get financeEditTransaction => 'Modifica movimento';

  @override
  String get financeDeleteConfirm => 'Eliminare questo movimento?';

  @override
  String get financeNoteHint => 'Es. Supermercato, bolletta, stipendio...';

  @override
  String get financeAllFilter => 'Tutti';

  @override
  String get budgetTitle => 'Grafico';

  @override
  String get budgetSubtitle =>
      'Distribuzione di entrate e uscite nel ciclo attivo';

  @override
  String get budgetTabBoth => 'Entrambi';

  @override
  String get budgetTabExpenses => 'Uscite';

  @override
  String get budgetTabIncome => 'Entrate';

  @override
  String get budgetDetailExpenses => 'Dettaglio uscite';

  @override
  String get budgetDetailIncome => 'Dettaglio entrate';

  @override
  String get budgetTotalIncome => 'Totale entrate';

  @override
  String get budgetTotalExpenses => 'Totale uscite';

  @override
  String get budgetSavingsRate => 'Risparmio';

  @override
  String get budgetManageCategories => 'Gestisci categorie';

  @override
  String get budgetAddCategory => 'Nuova categoria';

  @override
  String get budgetEditCategory => 'Modifica categoria';

  @override
  String get budgetCategoryName => 'Nome categoria';

  @override
  String get budgetCategoryColor => 'Colore';

  @override
  String get budgetCategoryIcon => 'Icona';

  @override
  String get budgetDeleteCategoryConfirm => 'Eliminare questa categoria?';

  @override
  String get budgetNoExpensesCycle =>
      'Nessuna uscita registrata in questo ciclo.';

  @override
  String get budgetNoIncomeCycle =>
      'Nessuna entrata registrata in questo ciclo.';

  @override
  String get budgetPageTitle => 'Budget';

  @override
  String get budgetPeriodCycle => 'Ciclo di pagamento';

  @override
  String get budgetPeriodMonth => 'Mese';

  @override
  String get budgetOverallTitle => 'Riepilogo budget';

  @override
  String get budgetEmptyHint =>
      'Tocca una categoria qui sotto per impostare il limite di spesa che vuoi rispettare.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Rimanenti $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Budget superato di $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Limiti per categoria';

  @override
  String get budgetLimitAmountLabel => 'Limite di spesa';

  @override
  String get budgetRemoveLimit => 'Rimuovi limite';

  @override
  String get budgetNoLimitSet => 'Nessun limite';

  @override
  String get budgetTapToSetLimit => 'Tocca per impostare un budget';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarAddEvent => 'Nuovo evento';

  @override
  String get calendarEditEvent => 'Modifica evento';

  @override
  String get calendarEventTitle => 'Titolo';

  @override
  String get calendarEventTitleHint => 'Es. Pagamento affitto, palestra...';

  @override
  String get calendarEventTime => 'Orario';

  @override
  String get calendarPaydayMarker => 'Giorno stipendio';

  @override
  String get calendarEventsForDay => 'Impegni del giorno';

  @override
  String get calendarMovementsForDay => 'Movimenti del giorno';

  @override
  String get calendarNoEventsDay => 'Nessun impegno in questa data.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsSectionProfile => 'Profilo';

  @override
  String get settingsSectionFinance => 'Finanze';

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get settingsSectionLanguage => 'Lingua';

  @override
  String get settingsSectionApp => 'Applicazione';

  @override
  String get settingsSectionPermissions => 'Autorizzazioni';

  @override
  String get settingsSectionAdvanced => 'Avanzate';

  @override
  String get settingsSectionInfo => 'Info';

  @override
  String get settingsCameraRow => 'Fotocamera';

  @override
  String get settingsGalleryRow => 'Galleria';

  @override
  String get settingsPermissionPreviewNotice =>
      'Autorizzazione disponibile in un prossimo aggiornamento.';

  @override
  String get settingsAuthorRow => 'Autore';

  @override
  String get settingsLicenseRow => 'Licenza';

  @override
  String get settingsSectionDebug => 'Strumenti di test (Debug)';

  @override
  String get settingsEditProfile => 'Modifica profilo';

  @override
  String get settingsPaydayRow => 'Giorno dello stipendio';

  @override
  String settingsPaydayValue(int day) {
    return 'Ogni mese il $day';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Entrata mensile stimata';

  @override
  String get settingsCurrencyRow => 'Valuta';

  @override
  String get settingsCategoriesRow => 'Gestisci categorie';

  @override
  String get settingsThemeMode => 'Luminosità';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsAccentPalette => 'Colore accento';

  @override
  String get settingsAccentDynamic => 'Dinamico';

  @override
  String get settingsLanguageRow => 'Lingua dell\'app';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsDebugMode => 'Modalità Debug';

  @override
  String get settingsDebugModeSub =>
      'Abilita funzioni di test e simulazione dati';

  @override
  String get settingsDebugSeedData => 'Carica dati di test';

  @override
  String get settingsDebugSeedDataSub =>
      'Inserisce entrate, spese ed eventi di prova nel ciclo attivo';

  @override
  String get settingsDebugSeedDone => 'Dati di test aggiunti al ciclo attivo';

  @override
  String get settingsDebugClearData => 'Svuota movimenti e calendario';

  @override
  String get settingsDebugClearDataSub =>
      'Rimuove tutti i movimenti e gli eventi salvati';

  @override
  String get settingsDebugClearDone => 'Movimenti ed eventi rimossi';

  @override
  String get settingsDebugResetCategories => 'Ripristina categorie predefinite';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Riporta le 7 entrate e 10 uscite di base';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Categorie predefinite ripristinate';

  @override
  String get settingsRestartWizard => 'Riapri wizard iniziale';

  @override
  String get settingsRestartWizardSub =>
      'Riconfigura profilo, stipendio e preferenze';

  @override
  String get settingsVersionInfo =>
      'Mobile v0.0.4 (build 6) · Autogestione & Finanze';

  @override
  String get settingsSectionPro => 'PRO';

  @override
  String get settingsProServerRow => 'Account & Server personale';

  @override
  String get settingsProServerRowSub =>
      'Collega un server personale per sincronizzazione e backup';

  @override
  String get settingsProServerSubtitle =>
      'Collega il tuo account a un server self-hosted personale per sincronizzare dati e backup tra i tuoi dispositivi.';

  @override
  String get settingsProServerUrlLabel => 'Indirizzo server';

  @override
  String get settingsProServerTokenLabel => 'Account / Token';

  @override
  String get settingsProAiRow => 'Scansione scontrini AI';

  @override
  String get settingsProAiRowSub => 'Gemini API Key gratuita, Claude o ChatGPT';

  @override
  String get settingsProAiSubtitle =>
      'Riconosci automaticamente importo, data e categoria dagli scontrini utilizzando la tua API Key personale.';

  @override
  String get settingsProAiFreeBadge => 'API gratuita';

  @override
  String get settingsProAiGeminiDesc =>
      'Supporto API Key gratuita per scansione scontrini';

  @override
  String get settingsProAiClaudeDesc =>
      'Riconoscimento scontrini con API Key personale';

  @override
  String get settingsProAiChatGptDesc =>
      'Estrazione automatica spese con API Key personale';

  @override
  String get settingsProAiApiKeyLabel => 'Chiave API (anteprima)';

  @override
  String get settingsProUnavailableNotice =>
      'Funzionalità PRO non ancora attiva: sarà disponibile in un prossimo aggiornamento.';

  @override
  String get settingsSectionCalendar => 'Calendario';

  @override
  String get settingsCalendarSyncRow => 'Account del calendario';

  @override
  String get settingsCalendarSyncRowSub => 'Collega i tuoi calendari esterni';

  @override
  String get settingsCalendarSyncBadge => 'Presto';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Scegli i servizi con cui sincronizzare i tuoi eventi e promemoria. Le integrazioni account saranno attive in un prossimo aggiornamento.';

  @override
  String get settingsCalendarSyncComingSoon => 'Disponibile prossimamente';

  @override
  String get settingsCalendarConnect => 'Collega';

  @override
  String get settingsCalendarTwoWaySync => 'Sincronizzazione bidirezionale';

  @override
  String get settingsCalendarSyncPreviewNotice =>
      'Sincronizzazione account disponibile in un prossimo aggiornamento.';

  @override
  String get settingsNotificationsRow => 'Notifiche';

  @override
  String get settingsNotificationsOn => 'Attive';

  @override
  String get settingsNotificationsOff => 'Disattivate';

  @override
  String get notificationsEyebrow => 'Notifiche';

  @override
  String get notificationsTitle => 'Resta sempre aggiornato';

  @override
  String get notificationsSubtitle =>
      'Attiva le notifiche per ricevere promemoria puntuali sullo stipendio e sugli impegni in calendario.';

  @override
  String get notificationsBenefitPayday =>
      'Avviso nel giorno dello stipendio e all\'avvio del nuovo ciclo';

  @override
  String get notificationsBenefitCalendar =>
      'Promemoria per gli eventi e le scadenze in calendario';

  @override
  String get notificationsBenefitCycle =>
      'Riepilogo rapido dell\'andamento del tuo ciclo finanziario';

  @override
  String get notificationsAllowButton => 'Attiva notifiche';

  @override
  String get notificationsLaterButton => 'Non ora';

  @override
  String get settingsUpdatesSection => 'Aggiornamenti';

  @override
  String get settingsUpdatesRow => 'Aggiornamenti app';

  @override
  String get settingsUpdatesRowSub => 'Controlla nuove versioni su Android';

  @override
  String get settingsUpdatesChannel => 'Canale stabile · Build 6';

  @override
  String get settingsThemePaletteLabel => 'Tema colore';

  @override
  String get settingsThemesLightGroup => 'Temi chiari';

  @override
  String get settingsThemesDarkGroup => 'Temi scuri';

  @override
  String get themeDefault => 'Predefinito';

  @override
  String get themeClassicWhite => 'Classic White';

  @override
  String get themeClassicDark => 'Classic Dark';

  @override
  String get themeLightPorcelain => 'Porcellana';

  @override
  String get themeLightGlacier => 'Ghiaccio';

  @override
  String get themeLightCashmere => 'Cashmere';

  @override
  String get themeLightRoseQuartz => 'Quarzo';

  @override
  String get themeLightBotanical => 'Salvia';

  @override
  String get themeLightBordeaux => 'Avorio';

  @override
  String get themeLightPeachAqua => 'Pesca';

  @override
  String get themeLightSkyCream => 'Cielo';

  @override
  String get themeDarkObsidian => 'Ambra';

  @override
  String get themeDarkNightfall => 'Mezzanotte';

  @override
  String get themeDarkPinewood => 'Foresta';

  @override
  String get themeDarkVelvetPlum => 'Rubino';

  @override
  String get themeDarkTwilight => 'Lavanda';

  @override
  String get themeDarkMochaGold => 'Champagne';

  @override
  String get themeDarkCobalt => 'Cobalto';

  @override
  String get themeDarkEmerald => 'Smeraldo';

  @override
  String get settingsUpdatesAutoCheck => 'Controllo automatico';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Verifica la disponibilità di nuove versioni all\'avvio';

  @override
  String get settingsUpdatesCheckNow => 'Verifica aggiornamenti';

  @override
  String get settingsUpdatesUpToDate =>
      'Diamond-Aevum è aggiornata all\'ultima versione';

  @override
  String get presetDiamond => 'Zaffiro';

  @override
  String get presetIndigo => 'Indaco';

  @override
  String get presetAmethyst => 'Ametista';

  @override
  String get presetEmerald => 'Smeraldo';

  @override
  String get presetAmber => 'Ambra';

  @override
  String get presetCoral => 'Corallo';

  @override
  String get catIncSalary => 'Stipendio';

  @override
  String get catIncGifts => 'Regali';

  @override
  String get catIncOtherIncome => 'Altre entrate';

  @override
  String get catIncLoan => 'Prestito';

  @override
  String get catIncParentalLeave => 'Congedo Parentale';

  @override
  String get catIncInsurance => 'Premio Assicurativo';

  @override
  String get catIncOther => 'Altro';

  @override
  String get catExpLeisure => 'Svago';

  @override
  String get catExpHealth => 'Salute';

  @override
  String get catExpShopping => 'Acquisti';

  @override
  String get catExpTransport => 'Trasporti';

  @override
  String get catExpStudy => 'Studio';

  @override
  String get catExpGifts => 'Regali';

  @override
  String get catExpBeauty => 'Bellezza';

  @override
  String get catExpWork => 'Lavoro';

  @override
  String get catExpOther => 'Altro';

  @override
  String get catExpFuel => 'Carburante';
}
