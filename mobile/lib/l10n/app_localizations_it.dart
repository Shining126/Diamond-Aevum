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
  String get commonDone => 'Fatto';

  @override
  String get commonOk => 'OK';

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
  String get commonNote => 'Nota';

  @override
  String get commonDate => 'Data';

  @override
  String get commonNoData => 'Nessun movimento in questo ciclo';

  @override
  String get wizardWelcomeTitle => 'Benvenuto';

  @override
  String get wizardWelcomeSubtitle =>
      'Segna quanto entra e quanto esce, e vedi quanto ti resta fino al prossimo stipendio.';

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
  String get wizardStepPaydayTitle => 'Quando arriva lo stipendio?';

  @override
  String get wizardStepPaydaySubtitle =>
      'L\'app conta da uno stipendio all\'altro, non dal 1° al 31. Così vedi quanto puoi spendere davvero.';

  @override
  String get wizardStepAppearanceTitle => 'Scegli la luminosità';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Puoi cambiare tra chiaro, scuro o automatico in qualsiasi momento.';

  @override
  String get wizardGender => 'Sesso';

  @override
  String get wizardGenderMale => 'Maschio';

  @override
  String get wizardGenderFemale => 'Femmina';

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
      'Scegli il giorno in cui vieni pagato: da lì l\'app comincia a contare ogni mese.';

  @override
  String get wizardMainIncomeSource => 'Entrata principale';

  @override
  String get wizardEstimatedIncome => 'Stipendio mensile stimato';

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
  String get homeNextPaydayLabel => 'Prossimo stipendio';

  @override
  String commonDaysShort(int days) {
    return '$days gg';
  }

  @override
  String get homeQuickAddEvent => 'Evento';

  @override
  String get homeTodayAgenda => 'Oggi in calendario';

  @override
  String get homeNoEventsToday => 'Nessun impegno programmato oggi.';

  @override
  String get homeRecentCategories => 'Ultime categorie usate';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Vedi tutto';

  @override
  String get homeNoMovements =>
      'Aggiungi manualmente la tua prima entrata o spesa per iniziare.';

  @override
  String get financeTitle => 'Finanza';

  @override
  String get financeViewTitle => 'Vista di Finanza';

  @override
  String get financeViewColumns => 'Colonne';

  @override
  String get financeViewColumnsSub => 'Entrate e uscite a confronto';

  @override
  String get financeViewTrend => 'Andamento';

  @override
  String get financeViewTrendSub => 'Quanto ti resta, giorno per giorno';

  @override
  String get financeViewDays => 'Giorni';

  @override
  String get financeViewDaysSub => 'In quali giorni spendi di più';

  @override
  String get financeViewCompact => 'Essenziale';

  @override
  String get financeViewCompactSub => 'Senza grafico, subito i movimenti';

  @override
  String get financeTrendLeft => 'Ti restano';

  @override
  String get financeTrendToday => 'Oggi';

  @override
  String get financeDaysTitle => 'Uscite giorno per giorno';

  @override
  String get financeDaysLess => 'Meno';

  @override
  String get financeDaysMore => 'Più spese';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni al prossimo stipendio',
      one: '1 giorno al prossimo stipendio',
    );
    return '$_temp0';
  }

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
  String get financeNoteHint => 'Es. Supermercato, bolletta, stipendio...';

  @override
  String get financeAllFilter => 'Tutti';

  @override
  String get budgetTitle => 'Grafico';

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
  String get calendarViewYear => 'Anno';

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
  String get financeChooseCategory => 'Scegli una categoria';

  @override
  String get financeShowMore => 'Mostra altro';

  @override
  String financeSavedInPeriod(String range) {
    return 'Salvato nel periodo $range';
  }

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
  String get settingsLanguageRow => 'Lingua dell\'app';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsDebugEnabledToast => 'Modalità Debug attivata';

  @override
  String get settingsDebugDisabledToast => 'Modalità Debug disattivata';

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
      'Ripristina le 12 categorie di entrata e le 12 di uscita';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Categorie predefinite ripristinate';

  @override
  String get settingsRestartWizard => 'Riapri wizard iniziale';

  @override
  String get settingsRestartWizardSub =>
      'Riconfigura profilo, stipendio e preferenze';

  @override
  String get settingsSectionDataSync => 'Sincronizzazione dati';

  @override
  String get settingsSearchHint => 'Cerca nelle impostazioni...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Nessuna impostazione trovata per \"$query\"';
  }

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
  String get settingsProAiRow => 'Provider per scontrini';

  @override
  String get settingsProAiRowSub =>
      'Chi legge i tuoi scontrini: il telefono o un\'AI';

  @override
  String get settingsProAiEyebrow => 'SCANSIONE SCONTRINI AI';

  @override
  String get settingsProAiSheetTitle => 'Provider per scontrini';

  @override
  String get settingsProAiSubtitle =>
      'Fotografi lo scontrino e l\'app scrive da sola importo, data e negozio. Scegli chi lo legge: puoi attivarne più di uno.';

  @override
  String get settingsProUnavailableNotice =>
      'Funzionalità PRO non ancora attiva: sarà disponibile in un prossimo aggiornamento.';

  @override
  String get aiConfigureAction => 'Configura';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Configura $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Modifica $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Come creare la tua API Key $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'La chiave API è un codice personale: permette all\'app di usare Gemini con il tuo account. Apri Google AI Studio, accedi con Google, premi \"Create API key\", copia il codice e incollalo qui.';

  @override
  String get aiKeyGuideClaude =>
      'La chiave API è un codice personale: permette all\'app di usare Claude con il tuo account. Apri la Console di Claude, vai su API Keys, crea una chiave e incollala qui. È a pagamento: serve del credito e ogni scontrino costa qualcosa.';

  @override
  String get aiKeyGuideChatGpt =>
      'La chiave API è un codice personale: permette all\'app di usare ChatGPT con il tuo account. Apri OpenAI Platform, vai su API Keys, crea una chiave e incollala qui. È a pagamento: serve del credito e ogni scontrino costa qualcosa. L\'abbonamento a ChatGPT non comprende le API.';

  @override
  String get aiGeminiConsentTitle => 'Termini e Privacy';

  @override
  String get aiGeminiConsentDataHeading => 'I dati escono dal dispositivo';

  @override
  String get aiGeminiConsentDataBody =>
      '• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di Google Gemini usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Spazio Economico Europeo, Svizzera e Regno Unito: secondo i termini di Google, le foto e i dati inviati non vengono usati per migliorare i suoi prodotti.\n• Altri Paesi: con la quota gratuita Google può usare foto e dati per migliorare i propri prodotti e modelli AI, e dei revisori umani possono leggerli.\n• Limiti ed eventuali costi dipendono dal tuo account Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Accetta e continua';

  @override
  String get aiRemoveKeyAction => 'Rimuovi API Key';

  @override
  String aiKeySavedToast(String provider) {
    return 'API Key $provider salvata';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'API Key $provider rimossa';
  }

  @override
  String get receiptScanButton => 'Scansiona scontrino';

  @override
  String get receiptScanButtonSub =>
      'Leggi importo, data e negozio da foto o galleria';

  @override
  String get receiptScanAnalyzing => 'Analisi scontrino in corso...';

  @override
  String get receiptScanAnalyzingSub =>
      'Se esci dall\'app ti avviseremo con una notifica';

  @override
  String get receiptScanConfirmHint =>
      'Dati estratti dallo scontrino: verifica i campi e premi Salva.';

  @override
  String get receiptScanMissingAmountHint =>
      'Totale non leggibile con certezza: inserisci l\'importo manualmente o riprova con una foto più nitida.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider ha rifiutato la chiave API. Controllala in Impostazioni → Avanzate.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Limite di richieste di $provider raggiunto. Riprova più tardi.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider non risponde: controlla la connessione e riprova tra poco.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Impossibile leggere lo scontrino. Riprova con una foto più nitida.';

  @override
  String get receiptScanNotifTitle => 'Scansione scontrino completata';

  @override
  String get receiptScanNotifReadyFallback => 'Apri l\'app per confermare';

  @override
  String get receiptScanNotifError =>
      'Impossibile leggere lo scontrino. Apri l\'app per riprovare.';

  @override
  String get settingsOcrRowTitle => 'OCR su dispositivo';

  @override
  String get settingsOcrRowSubAndroid =>
      'Il telefono legge lo scontrino da solo. È gratis e la foto resta qui.';

  @override
  String get settingsOcrRowSubIos =>
      'Il telefono legge lo scontrino da solo. È gratis e la foto resta qui.';

  @override
  String get settingsOcrEnhanceTitle => 'Migliora leggibilità immagine';

  @override
  String get settingsOcrEnhanceSub =>
      'Raddrizza e schiarisce la foto, così si legge meglio';

  @override
  String get settingsReceiptEngineTitle => 'Motore predefinito';

  @override
  String get receiptScanButtonSubOcr =>
      'Fai una foto: il telefono scrive importo, data e negozio';

  @override
  String get receiptScanAnalyzingOcr => 'Lettura OCR in corso...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Ci pensa il telefono: la foto resta qui';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Nessun testo leggibile trovato. Prova con una foto più nitida e ben illuminata.';

  @override
  String get settingsSectionCalendar => 'Calendario';

  @override
  String get settingsCalendarSyncRow => 'Calendari del dispositivo';

  @override
  String get settingsCalendarSyncRowSub =>
      'Vedi qui anche gli impegni di Google, iCloud e Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Presto';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Vedi nell\'app gli impegni che hai già nel telefono. Quelli che crei qui compaiono anche nel tuo calendario.';

  @override
  String get calendarSyncNativeExplain =>
      'Dai il permesso una volta sola: non devi accedere di nuovo ai tuoi account e funziona anche senza Internet.';

  @override
  String get calendarSyncGrantButton => 'Collega calendari del dispositivo';

  @override
  String get calendarSyncConnectedToast =>
      'Calendari del dispositivo collegati';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Sincronizzati $count eventi dal dispositivo';
  }

  @override
  String get calendarSyncToggleTitle => 'Sincronizza calendari';

  @override
  String get calendarSyncToggleSub =>
      'Mostra gli eventi del dispositivo in Calendario e Home';

  @override
  String get calendarSyncVisibleHeading => 'CALENDARI VISIBILI';

  @override
  String get calendarSyncRefreshAction => 'Aggiorna';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Nessun calendario trovato sul dispositivo. Aggiungi prima un account Google, iCloud o Outlook nelle impostazioni di sistema.';

  @override
  String get calendarSyncDefaultWriteHeading => 'SALVA NUOVI EVENTI IN';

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
      'Un avviso nel giorno dello stipendio e quando uno scontrino è pronto. Nient\'altro.';

  @override
  String get notificationsBenefitPayday =>
      'Avviso nel giorno dello stipendio, all\'inizio del nuovo ciclo';

  @override
  String get notificationsAllowButton => 'Attiva notifiche';

  @override
  String get notificationsDisableButton => 'Disattiva notifiche';

  @override
  String get notificationsActiveBadge => 'Notifiche attive';

  @override
  String get notificationsLaterButton => 'Non ora';

  @override
  String get notificationsDontAskAgainButton => 'Non chiederlo più';

  @override
  String get permissionDisableInApp => 'Disattiva autorizzazione';

  @override
  String get permissionOpenSystemSettings => 'Apri impostazioni dispositivo';

  @override
  String get settingsUpdatesSection => 'Aggiornamenti';

  @override
  String get settingsUpdatesRow => 'Aggiornamenti app';

  @override
  String get settingsUpdatesRowSub => 'Controlla nuove versioni su Android';

  @override
  String get settingsUpdatesChannel => 'Canale stabile';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Nuova versione disponibile: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Impossibile verificare gli aggiornamenti ora';

  @override
  String get wizardStepPasscodeTitle => 'Proteggi con un codice';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Puoi impostare subito un codice di accesso a 4 o 6 cifre oppure configurarlo più tardi in Sicurezza.';

  @override
  String get wizardStepAiTitle => 'Scansiona gli scontrini';

  @override
  String get wizardStepAiSubtitle =>
      'Fotografa lo scontrino e la spesa si compila da sola.';

  @override
  String get wizardAiSlide1Title => 'Scatta e registra in un secondo';

  @override
  String get wizardAiSlide1Body =>
      'Fotografa uno scontrino o sceglilo dalla galleria: totale, data, ora e negozio si compilano da soli.';

  @override
  String get wizardAiSlide2Title =>
      'Vuoi più precisione? Usa l\'intelligenza artificiale';

  @override
  String get wizardAiSlide2Body =>
      'Un servizio come Gemini, Claude o ChatGPT può leggere lo scontrino al posto del telefono. Ti serve una chiave API: un codice personale che crei sul loro sito e incolli qui.';

  @override
  String get wizardAiSlide3Title => 'Controllo totale e conferma sempre tua';

  @override
  String get wizardAiSlide3Body =>
      'Prima di salvare, controlli sempre i dati. Puoi cambiare servizio o spegnerlo quando vuoi in Impostazioni → Avanzate.';

  @override
  String get wizardReceiptsEyebrow => 'SCONTRINI';

  @override
  String get wizardOcrSlideTitle => 'Tutto sul telefono, senza chiavi';

  @override
  String get wizardOcrSlideBody =>
      'Il telefono riconosce il testo stampato sullo scontrino e ne ricava totale, data e negozio. La foto non viene inviata a nessuno.';

  @override
  String get ocrIntroTitle => 'Come funziona l\'OCR';

  @override
  String get ocrIntroBody =>
      'OCR significa riconoscimento ottico dei caratteri: il telefono trasforma il testo di una foto in parole e numeri che l\'app può usare.';

  @override
  String get ocrIntroStep1 =>
      'Fotografi lo scontrino o lo scegli dalla galleria.';

  @override
  String get ocrIntroStep2 =>
      'Il telefono legge il testo e l\'app cerca totale, data e negozio.';

  @override
  String get ocrIntroStep3 => 'Controlli i dati e salvi la spesa.';

  @override
  String get ocrIntroNote =>
      'È gratis e la foto viene letta sul telefono. Con scontrini sbiaditi o stropicciati può sbagliare: in quei casi l\'AI è di solito più precisa.';

  @override
  String get ocrIntroActivate => 'Attiva OCR';

  @override
  String get ocrIntroEnabled => 'OCR attivato';

  @override
  String get ocrIntroDeactivate => 'Disattiva OCR';

  @override
  String get wizardProvidersActive => 'Provider attivi';

  @override
  String get wizardOcrRowSub => 'Ci pensa il telefono, gratis';

  @override
  String get securityNotifDetailsRow => 'Mostra contenuto notifiche';

  @override
  String get securityNotifDetailsSub =>
      'Se disattivato, importo e negozio non compaiono nelle notifiche';

  @override
  String get securitySectionTitle => 'Sicurezza';

  @override
  String get securityPasscodeRow => 'Codice di accesso';

  @override
  String get securityPasscodeActive => 'Codice di accesso attivo';

  @override
  String get securityPasscodeNotSet => 'Nessun codice impostato';

  @override
  String get securitySetPasscode => 'Imposta codice';

  @override
  String get securityChangePasscode => 'Modifica codice';

  @override
  String get securityRemovePasscode => 'Rimuovi codice';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Crea un codice a $digits cifre';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits cifre';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Inserisci il codice attuale';

  @override
  String get securityVerifyToRemoveTitle => 'Conferma il codice per rimuoverlo';

  @override
  String get securityTimeoutRow => 'Richiedi codice';

  @override
  String get securityTimeoutImmediate => 'Appena uscito';

  @override
  String get securityTimeout1Min => 'Dopo 1 minuto';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Dopo $minutes minuti';
  }

  @override
  String get securityConfirmPinTitle => 'Conferma il codice';

  @override
  String get securityEnterPinTitle => 'Inserisci il codice';

  @override
  String get securityPinWrong => 'Codice errato, riprova';

  @override
  String get securityPinMismatch => 'I codici non coincidono';

  @override
  String get securityPasscodeSavedToast => 'Codice di accesso salvato';

  @override
  String get securityPasscodeRemovedToast => 'Codice di accesso rimosso';

  @override
  String get securityBiometricLabel => 'Sblocco biometrico';

  @override
  String get securityFingerprintLabel => 'Impronta digitale';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Registra prima un\'impronta digitale o un volto nelle impostazioni del dispositivo';

  @override
  String get securityBiometricSub =>
      'Sblocca rapidamente l\'app con il tuo volto o impronta';

  @override
  String get securityBiometricReason =>
      'Autenticati per sbloccare Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Scuoti per nascondere importi';

  @override
  String get securityShakeToHideSub =>
      'Qualcuno guarda? Scuoti il telefono e gli importi spariscono. Scuoti di nuovo per rivederli.';

  @override
  String get securityHideAmountsRow => 'Nascondi importi';

  @override
  String get securityHideAmountsSub => 'Al posto dei numeri vedi dei puntini';

  @override
  String get exportRowTitle => 'Esporta dati';

  @override
  String get exportRowSub =>
      'Salva una copia dei movimenti, da aprire con Excel';

  @override
  String get importRowTitle => 'Importa dati';

  @override
  String get importRowSub =>
      'Porta qui i movimenti di un\'altra app, della banca o di Excel';

  @override
  String get exportSheetTitle => 'Esporta movimenti';

  @override
  String get exportFormatLabel => 'Formato file';

  @override
  String get exportPeriodLabel => 'Periodo da esportare';

  @override
  String get exportRange30 => 'Ultimi 30 giorni';

  @override
  String get exportRange60 => 'Ultimi 60 giorni';

  @override
  String get exportRange365 => 'Ultimi 365 giorni';

  @override
  String get exportRangeAll => 'Tutto';

  @override
  String get exportRangeCustom => 'Personalizzato';

  @override
  String get exportDateFrom => 'Dal';

  @override
  String get exportDateTo => 'Al';

  @override
  String exportCountPreview(int count) {
    return '$count movimenti selezionati per l\'esportazione';
  }

  @override
  String get exportActionButton => 'Esporta file';

  @override
  String get exportNoTransactions =>
      'Nessun movimento nel periodo selezionato.';

  @override
  String exportSuccessMessage(int count) {
    return 'Esportati $count movimenti';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Importati $count movimenti';
  }

  @override
  String get avatarPickerTitle => 'Foto profilo';

  @override
  String get avatarChangePhoto => 'Cambia foto profilo';

  @override
  String get avatarChooseGallery => 'Galleria';

  @override
  String get avatarTakePhoto => 'Scatta foto';

  @override
  String get avatarCameraErrorToast =>
      'Impossibile aprire la fotocamera su questo dispositivo';

  @override
  String get debugLogsTitle => 'Log di sistema';

  @override
  String get debugLogsSub => 'Visualizza ed esporta i log salvati localmente';

  @override
  String get debugLogsExportAction => 'Esporta';

  @override
  String get debugLogsClearAction => 'Svuota log';

  @override
  String get debugLogsExportedToast => 'File di log esportato';

  @override
  String get debugLogsClearedToast => 'Log svuotati';

  @override
  String get debugLogsEmpty => 'Nessun log per il filtro selezionato';

  @override
  String get debugDistributionTitle => 'Canale Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simula versione scaricata online (Standalone) o Play Store';

  @override
  String get debugPlayIntro => 'Avvia animazione iniziale';

  @override
  String get debugPlayIntroSub =>
      'Riproduce l\'animazione del primo avvio, senza toccare i dati';

  @override
  String get debugTestUpdatePrompt => 'Testa prompt aggiornamento';

  @override
  String get debugTestUpdatePromptSub =>
      'Mostra il messaggio di aggiornamento per il canale attuale';

  @override
  String get updatePromptTitle => 'Aggiornamento disponibile';

  @override
  String get updatePromptIosBody =>
      'È disponibile una nuova versione di Diamond-Aevum. Aggiorna l\'app per ricevere le ultime novità e miglioramenti.';

  @override
  String get updatePromptPlayStoreBody =>
      'È disponibile una nuova versione di Diamond-Aevum su Google Play. Aggiorna l\'app dallo store per ottenere le ultime novità.';

  @override
  String get updatePromptStandaloneBody =>
      'È disponibile una nuova versione standalone. Puoi scaricarla e aggiornarla direttamente dall\'app.';

  @override
  String get updateStandaloneDownloadAction => 'Scarica e aggiorna';

  @override
  String get updateInstallNowAction => 'Installa aggiornamento';

  @override
  String get updateStandaloneReadyBody =>
      'APK scaricato: pronto per l\'installazione.';

  @override
  String get updateChangelogTitle => 'Novità di questa versione';

  @override
  String get updateDownloadFailed => 'Download non riuscito. Riprova tra poco.';

  @override
  String get updateInstallPermissionToast =>
      'Consenti l\'installazione da questa fonte e poi premi di nuovo Installa.';

  @override
  String get permissionCameraGrantedToast => 'Accesso alla fotocamera attivato';

  @override
  String get permissionCameraDeniedToast =>
      'Accesso alla fotocamera non consentito';

  @override
  String get permissionGalleryGrantedToast => 'Accesso alla galleria attivato';

  @override
  String get permissionGalleryDeniedToast =>
      'Accesso alla galleria non consentito';

  @override
  String get avatarResetDefault => 'Predefinito';

  @override
  String get avatarTabMesh => 'Stili Mesh';

  @override
  String get avatarTabPalettes => 'Palette Colore';

  @override
  String get avatarCropSquareTitle => 'Ritaglia quadrato 1:1';

  @override
  String get avatarCropSquareHint =>
      'Pizzica o trascina l\'immagine nel quadrato: verrà mostrata tonda nel profilo.';

  @override
  String get settingsThemesLightGroup => 'Temi chiari';

  @override
  String get settingsThemesDarkGroup => 'Temi scuri';

  @override
  String get settingsThemesShowMore => 'Mostra altro';

  @override
  String get settingsThemesShowLess => 'Mostra di meno';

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
      'Quando apri l\'app, ti dice se c\'è una versione nuova';

  @override
  String get settingsUpdatesCheckNow => 'Verifica aggiornamenti';

  @override
  String get settingsUpdatesUpToDate =>
      'Diamond-Aevum è aggiornata all\'ultima versione';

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
  String get catIncRefunds => 'Rimborsi';

  @override
  String get catIncSales => 'Vendite';

  @override
  String get catIncInvestments => 'Investimenti';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Affitti';

  @override
  String get catIncOther => 'Altro';

  @override
  String get catExpGroceries => 'Spesa';

  @override
  String get catExpHome => 'Casa';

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

  @override
  String get settingsSectionPrivacy => 'Privacy';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Informativa sulla privacy';

  @override
  String get privacyRowSub => 'Quali dati usa l\'app e dove vanno';

  @override
  String get legalNotesRowTitle => 'Note legali';

  @override
  String get legalNotesRowSub => 'Soldi, scontrini e marchi: cosa sapere';

  @override
  String get legalUpdated => 'Ultimo aggiornamento: 1 gennaio 2027';

  @override
  String get legalStorageTitle => 'I tuoi dati restano sul dispositivo';

  @override
  String get legalStorageBody =>
      'Profilo, movimenti, budget, categorie, impegni e preferenze sono salvati solo su questo dispositivo. Lo sviluppatore non ha server che li ricevono, non può vederli e non li raccoglie. Il codice di accesso (in forma di hash) e le tue chiavi API sono custoditi nell\'archivio sicuro del sistema.';

  @override
  String get legalNetworkTitle => 'Quando l\'app si collega a Internet';

  @override
  String get legalNetworkBody =>
      '• Aggiornamenti: l\'app legge un file di versione da GitHub e, se lo scegli, scarica da lì l\'aggiornamento. GitHub riceve dati tecnici come il tuo indirizzo IP.\n• Scansione Gemini, Claude o ChatGPT, solo se la attivi: la foto dello scontrino viene inviata a Google, ad Anthropic o a OpenAI con la tua chiave API.\n• Modello locale, solo se lo attivi: la foto viene inviata all\'indirizzo che hai inserito.\n• OCR su dispositivo Android: foto e testo sono elaborati sul telefono, ma il componente ML Kit di Google invia a Google dati tecnici di utilizzo e prestazioni. Su iPhone il riconoscimento usa Apple Vision sul dispositivo.\n• Utenti attivi, solo se accetti: una volta al giorno l\'app comunica al sito dello sviluppatore di essere stata aperta e, la prima volta, che è una nuova installazione. Non invia identificativi né tuoi contenuti: il sito salva solo il numero totale di aperture di ogni giorno. Come per ogni connessione, Cloudflare, che ospita il sito, riceve l\'indirizzo IP; lo sviluppatore non lo salva.\n• Feedback, solo quando premi Invia: allo stesso sito arrivano il messaggio, l\'email se la scrivi, la lingua, la versione dell\'app e il sistema.';

  @override
  String get legalPermissionsTitle => 'Autorizzazioni';

  @override
  String get legalPermissionsBody =>
      'Fotocamera, foto, calendario, notifiche e biometria sono facoltativi e usati solo per le relative funzioni. L\'app non riceve mai i dati della tua impronta o del tuo volto. Puoi revocare i permessi in qualsiasi momento dalle impostazioni di sistema.';

  @override
  String get legalRightsTitle => 'Il controllo sui tuoi dati';

  @override
  String get legalRightsBody =>
      'Puoi modificare i tuoi dati nell\'app, esportare i movimenti in CSV o Excel ed eliminare tutto da Impostazioni → Zona pericolosa → Elimina tutti i dati. Per i dati trattati da Google, Anthropic, OpenAI o GitHub valgono le loro informative.';

  @override
  String get legalFinanceTitle => 'Nessuna consulenza finanziaria';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum è uno strumento di annotazione personale. Non fornisce consulenza finanziaria, fiscale, contabile o di investimento, non si collega a conti bancari e non muove denaro.';

  @override
  String get legalReceiptsTitle => 'Scontrini e lettura automatica';

  @override
  String get legalReceiptsBody =>
      'I valori letti da AI o OCR possono essere errati: controllali sempre prima di salvare. La scansione non sostituisce il documento originale: conservalo quando ti serve per garanzie, detrazioni o obblighi fiscali.';

  @override
  String get legalTrademarksTitle => 'Marchi';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple e gli altri nomi e loghi appartengono ai rispettivi proprietari. Diamond-Aevum è un progetto indipendente, non affiliato né approvato da loro.';

  @override
  String get legalContactTitle => 'Contatti';

  @override
  String get legalContactBody =>
      'Per domande, usa Invia feedback in Impostazioni → Feedback: il messaggio arriva in privato allo sviluppatore. Puoi anche aprire una segnalazione su GitHub, ma lì è pubblica: non inserire dati personali.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Apri il progetto su GitHub';

  @override
  String get licensesRowTitle => 'Licenze open source';

  @override
  String get licensesRowSub => 'Font Inter, Flutter e librerie';

  @override
  String get settingsSectionDanger => 'Zona pericolosa';

  @override
  String get eraseRowTitle => 'Elimina tutti i dati';

  @override
  String get eraseRowSub => 'Cancella tutto e ricomincia da zero';

  @override
  String get eraseConfirmTitle => 'Eliminare tutti i dati?';

  @override
  String get eraseConfirmBody =>
      'Verranno eliminati da questo dispositivo profilo, movimenti, budget, categorie, impegni dell\'app, foto, codice di accesso, chiave API, preferenze e log.\n\nI file esportati e gli eventi nei calendari del telefono resteranno. Se vuoi una copia, esporta prima i dati.';

  @override
  String get eraseVerifyTitle => 'Inserisci il codice per eliminare i dati';

  @override
  String get eraseFinalTitle => 'L\'operazione è irreversibile';

  @override
  String get eraseFinalBody =>
      'Non sarà possibile recuperare i dati. Vuoi eliminarli definitivamente?';

  @override
  String get eraseFinalAction => 'Elimina tutto';

  @override
  String get currencyCommonHeading => 'PIÙ COMUNI';

  @override
  String get currencyAllHeading => 'TUTTE LE VALUTE';

  @override
  String get currencySearchHint => 'Cerca valuta o Paese';

  @override
  String get currencySearchEmpty => 'Nessuna valuta trovata.';

  @override
  String get currencyNoConversionNote =>
      'Gli importi già salvati non vengono convertiti.';

  @override
  String get calendarTypeEvent => 'Evento';

  @override
  String get calendarTypeChecklist => 'Checklist';

  @override
  String get calendarTypeEventSub =>
      'Salvato nel calendario del telefono, con un avviso.';

  @override
  String get calendarTypeChecklistSub =>
      'Resta solo in quest\'app e si può spuntare. Non invia avvisi.';

  @override
  String get calendarReminderRow => 'Avviso';

  @override
  String get calendarReminderNone => 'Nessuno';

  @override
  String get calendarReminderAtTime => 'All\'ora dell\'evento';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min prima';
  }

  @override
  String get calendarReminderHourBefore => '1 ora prima';

  @override
  String get calendarReminderDayBefore => '1 giorno prima';

  @override
  String get calendarReminderDayBeforeAt9 => 'Giorno prima, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Salvato nel calendario $name';
  }

  @override
  String get calendarErrorPermission =>
      'Per salvare l\'evento nel telefono serve il permesso per il calendario. Consentilo, oppure scegli Checklist.';

  @override
  String get calendarErrorSave =>
      'Il calendario del telefono non ha accettato la modifica. Riprova, oppure falla dall\'app del calendario.';

  @override
  String get betaDialogTitle => 'Versione beta';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum è ancora in sviluppo: qualcosa può cambiare o non funzionare alla perfezione. Per sicurezza esporta ogni tanto i tuoi dati dalle Impostazioni.';

  @override
  String get aiKeyCheckingTitle => 'Provo la chiave…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Invio a $provider una piccola richiesta di prova.';
  }

  @override
  String get aiKeyWorkingTitle => 'La chiave funziona';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider ha risposto. Ora puoi scansionare gli scontrini.';
  }

  @override
  String get aiKeyQuotaTitle => 'Chiave valida, limite raggiunto';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company riconosce la chiave, ma le richieste disponibili sono finite per ora. È stata salvata: riprova più tardi.';
  }

  @override
  String get aiKeyRejectedTitle => 'La chiave non funziona';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company l\'ha rifiutata, quindi non è stata salvata. Controlla di averla copiata per intero.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Non riesco a verificarla';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider non ha risposto. Controlla la connessione e riprova.';
  }

  @override
  String get aiKeyFixAction => 'Correggi la chiave';

  @override
  String get aiKeyRetryAction => 'Riprova';

  @override
  String get aiKeySaveAnywayAction => 'Salva senza verificare';

  @override
  String get checklistNewTitle => 'Nuova checklist';

  @override
  String get checklistEditTitle => 'Modifica checklist';

  @override
  String get checklistTitleHint => 'Es. Spesa, cose da pagare...';

  @override
  String get checklistItemsLabel => 'Voci';

  @override
  String checklistItemHint(int number) {
    return 'Voce $number';
  }

  @override
  String get checklistAddItem => 'Aggiungi voce';

  @override
  String get paydayReminderRow => 'Avviso dello stipendio';

  @override
  String get paydayReminderRowSub => 'Verso le 9:00 del giorno dello stipendio';

  @override
  String get paydayReminderTitle => 'Oggi è il giorno dello stipendio';

  @override
  String get paydayReminderBody =>
      'Inizia un nuovo periodo. Quando arriva, registra l\'entrata.';

  @override
  String get notificationsBenefitReceipt =>
      'Avviso quando la lettura di uno scontrino è finita';

  @override
  String get paydaySnoozeAction => 'Ricordamelo stasera';

  @override
  String get paydaySnoozedLabel => 'Te lo ricordo stasera verso le 20:00.';

  @override
  String get paydayCardAdd => 'Registra l\'entrata';

  @override
  String get paydayEveningTitle => 'È arrivato lo stipendio?';

  @override
  String get paydayEveningBody => 'Se è arrivato, registra l\'entrata.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di Anthropic usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Come $company usa le foto';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Secondo i termini commerciali di Anthropic, i dati inviati tramite API non vengono usati per addestrare i modelli, salvo tuo consenso.\n• Anthropic li conserva di norma per 30 giorni, più a lungo solo in casi particolari come obblighi di legge o abusi.\n• Il servizio è a pagamento: i costi vengono addebitati al tuo account Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Quando scansioni uno scontrino, la foto esce dal tuo telefono e viene inviata direttamente tramite HTTPS alle API di OpenAI usando la tua API Key personale.\n• L\'app non utilizza server intermedi: i dati estratti e la tua chiave restano salvati solo sul tuo dispositivo.\n• Prima di scattare, copri eventuali dati sensibili non necessari (es. cifre della carta).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Secondo i termini commerciali di OpenAI, i dati inviati tramite API non vengono usati per addestrare i modelli, salvo tuo consenso.\n• OpenAI li conserva di norma per 30 giorni, più a lungo solo in casi particolari come obblighi di legge o abusi.\n• Il servizio è a pagamento: i costi vengono addebitati al tuo account OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Leggi i termini di $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Ho almeno 18 anni, accetto i termini di $company e comprendo che le foto degli scontrini vengono inviate dal mio dispositivo a $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Abilita $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Chiave valida, manca il credito';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company riconosce la chiave, ma sul tuo account non c\'è credito. È stata salvata: aggiungi credito per scansionare.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Il credito del tuo account $company è finito. Aggiungine altro o scegli un altro provider.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Il modello non è più disponibile sul server o non legge le immagini. Controllalo in Impostazioni → Avanzate.';

  @override
  String get localModelName => 'Modello locale';

  @override
  String get localModelShort => 'Locale';

  @override
  String get localModelRowSub =>
      'Per esperti: un\'AI installata sul tuo computer';

  @override
  String get localModelIntro =>
      'Usa un modello che gira su un tuo computer, server o sul telefono. La foto va solo all\'indirizzo che inserisci qui.';

  @override
  String get localModelHelp =>
      'Funziona con Ollama, LM Studio, llama.cpp e gli altri programmi compatibili con le API di OpenAI. Il modello deve saper leggere le immagini. Telefono e computer devono essere sulla stessa rete, e il programma deve accettare connessioni dalla rete (in Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Indirizzo del server';

  @override
  String get localModelKeyLabel => 'Chiave API (facoltativa)';

  @override
  String get localModelModelLabel => 'Modello';

  @override
  String get localModelModelHint => 'Nome del modello';

  @override
  String get localModelFindAction => 'Cerca i modelli';

  @override
  String get localModelNoneFound =>
      'Il server risponde, ma non ha modelli. Scaricane uno o scrivi il nome a mano.';

  @override
  String get localModelAddressInvalid =>
      'Indirizzo non valido. Esempio: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Fuori dalla rete di casa serve un indirizzo https, altrimenti le foto viaggerebbero in chiaro.';

  @override
  String get localModelCheckingTitle => 'Provo il modello…';

  @override
  String get localModelCheckingBody =>
      'Il primo avvio può richiedere qualche minuto.';

  @override
  String get localModelWorkingTitle => 'Il modello funziona';

  @override
  String get localModelFailedTitle => 'Il modello non risponde bene';

  @override
  String get localModelUnreachableTitle => 'Server non raggiungibile';

  @override
  String get localModelUnreachableBody =>
      'Controlla che il programma sia acceso, che l\'indirizzo sia giusto e che il telefono sia sulla stessa rete.';

  @override
  String get localModelKeyRejected => 'Il server ha rifiutato la chiave API.';

  @override
  String get localModelMissing =>
      'Il server non conosce questo modello. Controlla il nome o l\'indirizzo.';

  @override
  String get localModelNoVision =>
      'Questo modello non legge le immagini. Scegline uno che le supporti.';

  @override
  String get localModelIncompatible =>
      'Il server ha risposto in un modo che l\'app non capisce.';

  @override
  String get localModelFixAction => 'Modifica i dati';

  @override
  String get localModelRemoveAction => 'Rimuovi il modello';

  @override
  String get localModelSavedToast => 'Modello locale salvato';

  @override
  String get localModelRemovedToast => 'Modello locale rimosso';

  @override
  String get importTitle => 'Importa movimenti';

  @override
  String get importReading => 'Leggo il file…';

  @override
  String get importSaving => 'Salvo i movimenti…';

  @override
  String importFoundTitle(int count) {
    return '$count movimenti da importare';
  }

  @override
  String get importNothingTitle => 'Niente di nuovo da importare';

  @override
  String importPeriod(String start, String end) {
    return 'Dal $start al $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Entrate ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Uscite ($count)';
  }

  @override
  String get importSkippedTitle => 'Righe lasciate fuori';

  @override
  String get importSkippedDuplicates => 'Già presenti nell\'app';

  @override
  String get importSkippedTransfers => 'Spostamenti tra i tuoi conti';

  @override
  String get importSkippedUnfinished => 'In attesa, annullate o rifiutate';

  @override
  String get importSkippedUnreadable => 'Senza una data o un importo valido';

  @override
  String get importForeignTitle => 'Includi gli importi in altra valuta';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count movimenti in $currencies. Il numero resta uguale, senza conversione.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Crea le categorie mancanti ($count)';
  }

  @override
  String get importMonthFirst => 'Il mese viene prima del giorno';

  @override
  String get importMonthFirstSub =>
      'Le date del file si possono leggere in due modi: controlla il periodo qui sopra.';

  @override
  String get importColumnsTitle => 'Colonne del file';

  @override
  String get importColumnsHint =>
      'Se qualcosa non torna, tocca una voce e scegli la colonna giusta.';

  @override
  String get importColumnsNeeded =>
      'Non riesco a riconoscere tutte le colonne. Indica almeno la data e l\'importo.';

  @override
  String get importColumnNone => 'Nessuna';

  @override
  String importColumnNumber(int number) {
    return 'Colonna $number';
  }

  @override
  String get importFieldDate => 'Data';

  @override
  String get importFieldAmount => 'Importo';

  @override
  String get importFieldIncome => 'Importo entrate';

  @override
  String get importFieldExpense => 'Importo uscite';

  @override
  String get importFieldType => 'Entrata o uscita';

  @override
  String get importFieldCategory => 'Categoria';

  @override
  String get importFieldNote => 'Nota';

  @override
  String get importFieldCurrency => 'Valuta';

  @override
  String get importAction => 'Importa';

  @override
  String get importDoneTitle => 'Importazione completata';

  @override
  String get importErrorTitle => 'Non riesco a leggere il file';

  @override
  String get importErrorOldExcel =>
      'È un file Excel del vecchio tipo .xls o protetto da password. Aprilo con Excel, Fogli Google o LibreOffice, salvalo come .xlsx o CSV e riprova.';

  @override
  String get importErrorEmpty => 'Il file è vuoto oppure supera i 20 MB.';

  @override
  String get importErrorUnreadable =>
      'Il contenuto non è una tabella che l\'app conosce. Servono un file CSV, Excel (.xlsx) o OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Invia feedback';

  @override
  String get feedbackRowSub => 'Segnala un problema o proponi una funzione';

  @override
  String get languageSearchHint => 'Cerca una lingua';

  @override
  String get languageSearchEmpty => 'Nessuna lingua trovata.';

  @override
  String get amountsHiddenToast => 'Dati nascosti';

  @override
  String get amountsShownToast => 'Dati visibili';

  @override
  String get helpRowTitle => 'Come funziona l\'app';

  @override
  String get helpRowSub => 'Le cose principali, in parole semplici';

  @override
  String get helpCycleTitle => 'Da uno stipendio all\'altro';

  @override
  String get helpCycleBody =>
      'Scegli il giorno in cui vieni pagato. Se è il 27, per l\'app il mese va dal 27 al 26. L\'importo grande in Home è quello che ti resta: le entrate meno le uscite.';

  @override
  String get helpMoneyTitle => 'Entrate e uscite';

  @override
  String get helpMoneyBody =>
      'In Finanza premi Aggiungi e scrivi quanto hai speso o ricevuto. In Grafico vedi dove vanno i soldi e puoi mettere un limite di spesa a ogni categoria.';

  @override
  String get helpReceiptsTitle => 'Scontrini';

  @override
  String get helpReceiptsBody =>
      'Fotografa uno scontrino e l\'app prova a scrivere da sola importo, data e negozio. Può sbagliare: controlla sempre prima di salvare.';

  @override
  String get helpCalendarTitle => 'Impegni e liste';

  @override
  String get helpCalendarBody =>
      'In Calendario vedi cosa hai speso ogni giorno, segni gli impegni e fai liste da spuntare.';

  @override
  String get helpDataTitle => 'Dove sono i tuoi dati';

  @override
  String get helpDataBody =>
      'Solo su questo telefono, senza account. Se perdi il telefono o elimini l\'app, perdi anche i dati: ogni tanto salvane una copia con Esporta dati.';

  @override
  String get usageRowTitle => 'Conteggio utenti attivi';

  @override
  String get usageRowSub => 'Conta chi usa l\'app, senza nome né importi';

  @override
  String get usageStepTitle => 'Possiamo contarti tra chi usa l\'app?';

  @override
  String get usageStepSubtitle =>
      'Serve solo a sapere quante persone usano Diamond-Aevum. Nient\'altro.';

  @override
  String get usageSentTitle => 'Cosa viene inviato, una volta al giorno';

  @override
  String get usageSentBody =>
      'Solo che l\'app è stata aperta e, la prima volta, che è una nuova installazione.';

  @override
  String get usageNotSentTitle => 'Cosa non viene inviato';

  @override
  String get usageNotSentBody =>
      'Nome, email, importi, movimenti, impegni e quello che fai nell\'app.';

  @override
  String get usageChangeNote =>
      'Puoi cambiare idea quando vuoi in Impostazioni → Privacy.';

  @override
  String get usageAccept => 'Sì, contami';

  @override
  String get usageDecline => 'No, grazie';

  @override
  String get feedbackIntro =>
      'Il messaggio arriva in privato allo sviluppatore.';

  @override
  String get feedbackMessageLabel => 'Messaggio';

  @override
  String get feedbackMessageHint => 'Cosa non funziona o cosa vorresti?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Solo se vuoi una risposta';

  @override
  String feedbackAttached(String details) {
    return 'Con il messaggio partono anche la lingua, la versione dell\'app e il sistema: $details.';
  }

  @override
  String get feedbackSend => 'Invia';

  @override
  String get feedbackSentTitle => 'Grazie!';

  @override
  String get feedbackSentBody => 'Il messaggio è arrivato.';

  @override
  String get feedbackErrorEmail => 'Controlla l\'email: sembra scritta male.';

  @override
  String get feedbackErrorTooMany =>
      'Troppi invii in poco tempo. Riprova tra qualche minuto.';

  @override
  String get feedbackErrorFailed =>
      'Invio non riuscito. Il testo è ancora qui: controlla la connessione e riprova.';

  @override
  String get recurringTitle => 'Pagamenti ricorrenti';

  @override
  String get recurringIntro =>
      'Affitto, abbonamenti, bollette: scrivili una volta e il giorno giusto l\'app li aggiunge da sola ai movimenti. I soldi non si spostano, è solo un promemoria nei conti.';

  @override
  String get recurringNoteHint => 'Es. Affitto';

  @override
  String get recurringEveryLabel => 'Si ripete';

  @override
  String get repeatWeek => 'Ogni settimana';

  @override
  String get repeatMonth => 'Ogni mese';

  @override
  String get repeatTwoMonths => 'Ogni 2 mesi';

  @override
  String get repeatThreeMonths => 'Ogni 3 mesi';

  @override
  String get repeatYear => 'Ogni anno';

  @override
  String get recurringNextLabel => 'Prossima volta';

  @override
  String get recurringDeleteNote => 'I movimenti già aggiunti restano.';

  @override
  String recurringUpcoming(String amount) {
    return 'In arrivo prima dello stipendio: $amount';
  }

  @override
  String get widgetDescription => 'Quanto ti resta fino al prossimo stipendio';

  @override
  String get widgetStale => 'Apri l\'app per aggiornare';

  @override
  String get securityWidgetRow => 'Mostra importi nel widget';

  @override
  String get securityWidgetSub =>
      'Se disattivato, il widget mostra dei puntini: si legge anche senza codice';

  @override
  String get helpRecurringTitle => 'Pagamenti ricorrenti';

  @override
  String get helpRecurringBody =>
      'In Finanza apri Pagamenti ricorrenti e scrivi quello che paghi sempre uguale, per esempio l\'affitto. Il giorno giusto l\'app lo aggiunge da sola.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Tieni premuto sulla schermata principale del telefono, scegli Widget e cerca Diamond Aevum: vedi quanto ti resta senza aprire l\'app.';

  @override
  String widgetPayday(String days) {
    return '$days allo stipendio';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'In arrivo $amount';
  }

  @override
  String get emailRowSub => 'Oppure scrivi un\'email';

  @override
  String get emailCopiedToast => 'Indirizzo email copiato';
}
