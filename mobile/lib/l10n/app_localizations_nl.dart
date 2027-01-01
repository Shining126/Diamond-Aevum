// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Financiën';

  @override
  String get navBudget => 'Grafiek';

  @override
  String get navHome => 'Start';

  @override
  String get navCalendar => 'Agenda';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonAdd => 'Toevoegen';

  @override
  String get commonEdit => 'Bewerken';

  @override
  String get commonDelete => 'Verwijderen';

  @override
  String get commonContinue => 'Doorgaan';

  @override
  String get commonBack => 'Terug';

  @override
  String get commonDone => 'Klaar';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Optioneel';

  @override
  String get commonIncome => 'Inkomsten';

  @override
  String get commonExpense => 'Uitgaven';

  @override
  String get commonIncomeSingle => 'Inkomst';

  @override
  String get commonExpenseSingle => 'Uitgave';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Categorie';

  @override
  String get commonCategories => 'Categorieën';

  @override
  String get commonNote => 'Notitie';

  @override
  String get commonDate => 'Datum';

  @override
  String get commonNoData => 'Geen transacties in deze cyclus';

  @override
  String get wizardWelcomeTitle => 'Welkom';

  @override
  String get wizardWelcomeSubtitle =>
      'Noteer wat erin komt en wat eruit gaat, en zie wat je overhoudt tot het volgende salaris.';

  @override
  String get wizardStart => 'Instellen beginnen';

  @override
  String get wizardStepIdentityTitle => 'Hoe heet je?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Je voor- en achternaam blijven alleen op je apparaat bewaard.';

  @override
  String get wizardFirstName => 'Voornaam';

  @override
  String get wizardLastName => 'Achternaam';

  @override
  String get wizardFirstNameHint => 'bijv. Sam';

  @override
  String get wizardLastNameHint => 'bijv. de Vries';

  @override
  String get wizardStepGenderTitle => 'Hoe identificeer je je?';

  @override
  String get wizardStepGenderSubtitle =>
      'Een klein detail om je profiel persoonlijk te maken.';

  @override
  String get wizardStepBirthTitle => 'Wanneer ben je jarig?';

  @override
  String get wizardStepBirthSubtitle =>
      'Je geboortedatum blijft privé en wordt alleen op dit apparaat bewaard.';

  @override
  String get wizardStepPaydayTitle => 'Wanneer komt je salaris binnen?';

  @override
  String get wizardStepPaydaySubtitle =>
      'De app telt van salaris tot salaris, niet van de 1e tot de 31e. Zo zie je wat je echt kunt uitgeven.';

  @override
  String get wizardStepAppearanceTitle => 'Kies het uiterlijk';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Wissel op elk moment tussen licht, donker en automatisch.';

  @override
  String get wizardGender => 'Geslacht';

  @override
  String get wizardGenderMale => 'Man';

  @override
  String get wizardGenderFemale => 'Vrouw';

  @override
  String get wizardGenderPreferNot => 'Zeg ik liever niet';

  @override
  String get wizardBirthDate => 'Geboortedatum';

  @override
  String get wizardBirthDateSelect => 'Datum kiezen';

  @override
  String get wizardEmail => 'E-mail';

  @override
  String get wizardEmailHint => 'naam@voorbeeld.nl';

  @override
  String get wizardStepIncomeTitle => 'Inkomen en salaris';

  @override
  String get wizardStepIncomeSubtitle =>
      'Kies de dag waarop je betaald wordt: vanaf dan telt de app elke maand.';

  @override
  String get wizardMainIncomeSource => 'Belangrijkste inkomstenbron';

  @override
  String get wizardEstimatedIncome => 'Geschat maandinkomen';

  @override
  String wizardPaydayHelper(int day) {
    return 'Je financiële cyclus begint op dag $day van elke maand.';
  }

  @override
  String get wizardCurrency => 'Valuta';

  @override
  String get wizardStepSpendingTitle => 'Waar geef je het meest aan uit?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Kies je meest voorkomende uitgavencategorieën: je kunt ze altijd aanpassen.';

  @override
  String get wizardFinish => 'Diamond-Aevum openen';

  @override
  String get incomeSourceSalary => 'Salaris';

  @override
  String get incomeSourceFreelance => 'Freelance';

  @override
  String get incomeSourceBusiness => 'Bedrijf';

  @override
  String get incomeSourcePension => 'Pensioen';

  @override
  String get incomeSourceOther => 'Anders';

  @override
  String homeGreeting(String name) {
    return 'Hoi, $name';
  }

  @override
  String get homeCycleNet => 'Beschikbaar';

  @override
  String get homeVsLastMonth => 't.o.v. vorige maand';

  @override
  String get homeNextPaydayLabel => 'Volgend salaris';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddEvent => 'Afspraak';

  @override
  String get homeTodayAgenda => 'Agenda van vandaag';

  @override
  String get homeNoEventsToday => 'Geen afspraken gepland voor vandaag.';

  @override
  String get homeRecentCategories => 'Laatst gebruikte categorieën';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacties',
      one: '1 transactie',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Alles bekijken';

  @override
  String get homeNoMovements =>
      'Voeg je eerste inkomst of uitgave toe om te beginnen.';

  @override
  String get financeTitle => 'Financiën';

  @override
  String get financeViewTitle => 'Weergave van Financiën';

  @override
  String get financeViewColumns => 'Kolommen';

  @override
  String get financeViewColumnsSub => 'Inkomsten en uitgaven vergeleken';

  @override
  String get financeViewTrend => 'Verloop';

  @override
  String get financeViewTrendSub => 'Wat je overhoudt, dag na dag';

  @override
  String get financeViewDays => 'Dagen';

  @override
  String get financeViewDaysSub => 'Op welke dagen je het meest uitgeeft';

  @override
  String get financeViewCompact => 'Compact';

  @override
  String get financeViewCompactSub => 'Geen grafiek, meteen de transacties';

  @override
  String get financeTrendLeft => 'Je hebt nog';

  @override
  String get financeTrendToday => 'Vandaag';

  @override
  String get financeDaysTitle => 'Uitgaven per dag';

  @override
  String get financeDaysLess => 'Minder';

  @override
  String get financeDaysMore => 'Meer uitgaven';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen tot het volgende salaris',
      one: '1 dag tot het volgende salaris',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Salariscyclus';

  @override
  String get financeChartTitle => 'Inkomsten en uitgaven per periode';

  @override
  String get financeTransactionsTitle => 'Transacties van de cyclus';

  @override
  String get financeAddTransaction => 'Nieuwe transactie';

  @override
  String get financeEditTransaction => 'Transactie bewerken';

  @override
  String get financeNoteHint => 'bijv. boodschappen, huur, salaris...';

  @override
  String get financeAllFilter => 'Alle';

  @override
  String get budgetTitle => 'Grafiek';

  @override
  String get budgetTabBoth => 'Beide';

  @override
  String get budgetTabExpenses => 'Uitgaven';

  @override
  String get budgetTabIncome => 'Inkomsten';

  @override
  String get budgetDetailExpenses => 'Uitgaven in detail';

  @override
  String get budgetDetailIncome => 'Inkomsten in detail';

  @override
  String get budgetTotalIncome => 'Totale inkomsten';

  @override
  String get budgetTotalExpenses => 'Totale uitgaven';

  @override
  String get budgetSavingsRate => 'Gespaard';

  @override
  String get budgetManageCategories => 'Categorieën beheren';

  @override
  String get budgetAddCategory => 'Nieuwe categorie';

  @override
  String get budgetEditCategory => 'Categorie bewerken';

  @override
  String get budgetCategoryName => 'Naam van de categorie';

  @override
  String get budgetCategoryColor => 'Kleur';

  @override
  String get budgetCategoryIcon => 'Pictogram';

  @override
  String get budgetNoExpensesCycle => 'Geen uitgaven in deze cyclus.';

  @override
  String get budgetNoIncomeCycle => 'Geen inkomsten in deze cyclus.';

  @override
  String get budgetPageTitle => 'Budget';

  @override
  String get budgetPeriodCycle => 'Salariscyclus';

  @override
  String get budgetPeriodMonth => 'Maand';

  @override
  String get budgetOverallTitle => 'Budgetoverzicht';

  @override
  String get budgetEmptyHint =>
      'Tik hieronder op een categorie om de uitgavenlimiet in te stellen waar je onder wilt blijven.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Nog $amount over';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Budget met $amount overschreden';
  }

  @override
  String get budgetCategoriesHeader => 'Limieten per categorie';

  @override
  String get budgetLimitAmountLabel => 'Uitgavenlimiet';

  @override
  String get budgetRemoveLimit => 'Limiet verwijderen';

  @override
  String get budgetNoLimitSet => 'Geen limiet';

  @override
  String get budgetTapToSetLimit => 'Tik om een budget in te stellen';

  @override
  String get calendarTitle => 'Agenda';

  @override
  String get calendarViewYear => 'Jaar';

  @override
  String get calendarAddEvent => 'Nieuwe afspraak';

  @override
  String get calendarEditEvent => 'Afspraak bewerken';

  @override
  String get calendarEventTitle => 'Titel';

  @override
  String get calendarEventTitleHint => 'bijv. huur betalen, sportschool...';

  @override
  String get calendarEventTime => 'Tijd';

  @override
  String get calendarPaydayMarker => 'Salarisdag';

  @override
  String get calendarEventsForDay => 'Afspraken op deze dag';

  @override
  String get calendarMovementsForDay => 'Transacties op deze dag';

  @override
  String get calendarNoEventsDay => 'Geen afspraken op deze datum.';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsSectionProfile => 'Profiel';

  @override
  String get settingsSectionFinance => 'Cyclus en financiën';

  @override
  String get settingsSectionAppearance => 'Uiterlijk';

  @override
  String get settingsSectionLanguage => 'Taal';

  @override
  String get settingsSectionPermissions => 'Machtigingen';

  @override
  String get settingsSectionAdvanced => 'Geavanceerd';

  @override
  String get settingsSectionInfo => 'Info';

  @override
  String get settingsCameraRow => 'Camera';

  @override
  String get settingsGalleryRow => 'Galerij';

  @override
  String get settingsAuthorRow => 'Auteur';

  @override
  String get settingsLicenseRow => 'Licentie';

  @override
  String get settingsSectionDebug => 'Testhulpmiddelen (Debug)';

  @override
  String get settingsEditProfile => 'Profiel bewerken';

  @override
  String get settingsPaydayRow => 'Salarisdag';

  @override
  String get financeChooseCategory => 'Kies een categorie';

  @override
  String get financeShowMore => 'Meer tonen';

  @override
  String financeSavedInPeriod(String range) {
    return 'Opgeslagen in de periode $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Dag $day van elke maand';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Geschat maandinkomen';

  @override
  String get settingsCurrencyRow => 'Valuta';

  @override
  String get settingsCategoriesRow => 'Categorieën beheren';

  @override
  String get settingsThemeMode => 'Helderheid';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsLanguageRow => 'App-taal';

  @override
  String get settingsLanguageSystem => 'Systeem';

  @override
  String get settingsDebugEnabledToast => 'Debugmodus ingeschakeld';

  @override
  String get settingsDebugDisabledToast => 'Debugmodus uitgeschakeld';

  @override
  String get settingsDebugSeedData => 'Testgegevens laden';

  @override
  String get settingsDebugSeedDataSub =>
      'Voegt voorbeeldinkomsten, -uitgaven en -afspraken toe aan de huidige cyclus';

  @override
  String get settingsDebugSeedDone =>
      'Testgegevens toegevoegd aan de huidige cyclus';

  @override
  String get settingsDebugClearData => 'Transacties en agenda wissen';

  @override
  String get settingsDebugClearDataSub =>
      'Verwijdert alle opgeslagen transacties en afspraken';

  @override
  String get settingsDebugClearDone => 'Transacties en afspraken gewist';

  @override
  String get settingsDebugResetCategories => 'Standaardcategorieën herstellen';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Herstelt de 12 inkomsten- en 12 uitgavencategorieën';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Standaardcategorieën hersteld';

  @override
  String get settingsRestartWizard => 'Eerste instelling herhalen';

  @override
  String get settingsRestartWizardSub =>
      'Stel profiel, salarisdag en voorkeuren opnieuw in';

  @override
  String get settingsSectionDataSync => 'Gegevens synchroniseren';

  @override
  String get settingsSearchHint => 'Zoeken in instellingen...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Geen instelling gevonden voor ‘$query’';
  }

  @override
  String get settingsProServerRow => 'Account en eigen server';

  @override
  String get settingsProServerRowSub =>
      'Verbind je eigen server voor synchronisatie en back-ups';

  @override
  String get settingsProServerSubtitle =>
      'Verbind je account met een eigen server om gegevens en back-ups tussen je apparaten te synchroniseren.';

  @override
  String get settingsProServerUrlLabel => 'Serveradres';

  @override
  String get settingsProServerTokenLabel => 'Account / Token';

  @override
  String get settingsProAiRow => 'Bonnen lezen';

  @override
  String get settingsProAiRowSub =>
      'Wie je bonnen leest: je telefoon of een AI';

  @override
  String get settingsProAiEyebrow => 'BONNEN SCANNEN MET AI';

  @override
  String get settingsProAiSheetTitle => 'Bonnen lezen';

  @override
  String get settingsProAiSubtitle =>
      'Je maakt een foto van de bon en de app vult bedrag, datum en winkel in. Kies wie hem leest: je kunt er meer dan één aanzetten.';

  @override
  String get settingsProUnavailableNotice =>
      'Deze PRO-functie is nog niet actief en komt in een volgende update.';

  @override
  String get aiConfigureAction => 'Instellen';

  @override
  String aiConfigureProviderTitle(String provider) {
    return '$provider instellen';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return '$provider bewerken';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Zo krijg je je $provider API-sleutel';
  }

  @override
  String get aiKeyGuideGemini =>
      'De API-sleutel is een persoonlijke code: daarmee gebruikt de app Gemini met jouw account. Open Google AI Studio, log in met Google, druk op ‘Create API key’, kopieer de code en plak hem hier.';

  @override
  String get aiKeyGuideClaude =>
      'De API-sleutel is een persoonlijke code: daarmee gebruikt de app Claude met jouw account. Open de Claude Console, ga naar API Keys, maak een sleutel en plak hem hier. Het is een betaalde dienst: je hebt tegoed nodig en elke bon kost iets.';

  @override
  String get aiKeyGuideChatGpt =>
      'De API-sleutel is een persoonlijke code: daarmee gebruikt de app ChatGPT met jouw account. Open OpenAI Platform, ga naar API Keys, maak een sleutel en plak hem hier. Het is een betaalde dienst: je hebt tegoed nodig en elke bon kost iets. De API zit niet bij een ChatGPT-abonnement.';

  @override
  String get aiGeminiConsentTitle => 'Voorwaarden en privacy';

  @override
  String get aiGeminiConsentDataHeading => 'Gegevens verlaten je apparaat';

  @override
  String get aiGeminiConsentDataBody =>
      '• Als je een bon scant, verlaat de foto je telefoon en gaat die via HTTPS rechtstreeks naar de API van Google Gemini met je persoonlijke API-sleutel.\n• De app gebruikt geen tussenliggende servers: de gelezen gegevens en je sleutel blijven alleen op je apparaat bewaard.\n• Bedek onnodige gevoelige gegevens (zoals kaartnummers) voordat je de foto maakt.';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Europese Economische Ruimte, Zwitserland en Verenigd Koninkrijk: volgens de voorwaarden van Google worden verzonden foto\'s en gegevens niet gebruikt om zijn producten te verbeteren.\n• Andere landen: met het gratis tegoed kan Google foto\'s en gegevens gebruiken om zijn producten en AI-modellen te verbeteren, en mensen kunnen ze lezen.\n• Limieten en eventuele kosten hangen af van je Google-account.';

  @override
  String get aiGeminiConsentAcceptButton => 'Accepteren en doorgaan';

  @override
  String get aiRemoveKeyAction => 'API-sleutel verwijderen';

  @override
  String aiKeySavedToast(String provider) {
    return '$provider API-sleutel opgeslagen';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return '$provider API-sleutel verwijderd';
  }

  @override
  String get receiptScanButton => 'Bon scannen';

  @override
  String get receiptScanButtonSub =>
      'Leest bedrag, datum en winkel van camera of galerij';

  @override
  String get receiptScanAnalyzing => 'Bon wordt geanalyseerd...';

  @override
  String get receiptScanAnalyzingSub =>
      'Als je de app verlaat, sturen we een melding';

  @override
  String get receiptScanConfirmHint =>
      'Gegevens van de bon gelezen: controleer de velden en tik op Opslaan.';

  @override
  String get receiptScanMissingAmountHint =>
      'Het totaal was niet zeker te lezen: vul het bedrag in of maak een scherpere foto.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider heeft de API-sleutel geweigerd. Controleer die bij Instellingen → Geavanceerd.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'De limiet van $provider is bereikt. Probeer het later opnieuw.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider reageert niet: controleer de verbinding en probeer het zo nog eens.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'De bon is niet te lezen. Probeer het met een scherpere foto.';

  @override
  String get receiptScanNotifTitle => 'Bon gescand';

  @override
  String get receiptScanNotifReadyFallback => 'Open de app om te bevestigen';

  @override
  String get receiptScanNotifError =>
      'De bon is niet te lezen. Open de app om het opnieuw te proberen.';

  @override
  String get settingsOcrRowTitle => 'OCR op het apparaat';

  @override
  String get settingsOcrRowSubAndroid =>
      'Je telefoon leest de bon zelf. Het is gratis en de foto blijft hier.';

  @override
  String get settingsOcrRowSubIos =>
      'Je telefoon leest de bon zelf. Het is gratis en de foto blijft hier.';

  @override
  String get settingsOcrEnhanceTitle => 'Leesbaarheid van de foto verbeteren';

  @override
  String get settingsOcrEnhanceSub =>
      'Zet de foto recht en maakt hem lichter, zodat hij beter leesbaar is';

  @override
  String get settingsReceiptEngineTitle => 'Standaardlezer';

  @override
  String get receiptScanButtonSubOcr =>
      'Maak een foto: je telefoon vult bedrag, datum en winkel in';

  @override
  String get receiptScanAnalyzingOcr => 'Bon wordt met OCR gelezen...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Je telefoon doet het: de foto blijft hier';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Geen leesbare tekst gevonden. Probeer een scherpere, goed belichte foto.';

  @override
  String get settingsSectionCalendar => 'Agenda';

  @override
  String get settingsCalendarSyncRow => 'Agenda\'s op het apparaat';

  @override
  String get settingsCalendarSyncRowSub =>
      'Zie hier ook je afspraken van Google, iCloud en Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Binnenkort';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Zie in de app de afspraken die al op je telefoon staan. Wat je hier maakt, komt ook in je agenda.';

  @override
  String get calendarSyncNativeExplain =>
      'Je geeft maar één keer toestemming: je hoeft niet opnieuw in te loggen en het werkt ook zonder internet.';

  @override
  String get calendarSyncGrantButton => 'Agenda\'s verbinden';

  @override
  String get calendarSyncConnectedToast =>
      'Agenda\'s op het apparaat verbonden';

  @override
  String calendarSyncRefreshedToast(int count) {
    return '$count afspraken van het apparaat gesynchroniseerd';
  }

  @override
  String get calendarSyncToggleTitle => 'Agenda\'s synchroniseren';

  @override
  String get calendarSyncToggleSub =>
      'Toont afspraken van het apparaat in Agenda en Start';

  @override
  String get calendarSyncVisibleHeading => 'ZICHTBARE AGENDA\'S';

  @override
  String get calendarSyncRefreshAction => 'Vernieuwen';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Geen agenda\'s gevonden op dit apparaat. Voeg eerst een Google-, iCloud- of Outlook-account toe in de systeeminstellingen.';

  @override
  String get calendarSyncDefaultWriteHeading => 'NIEUWE AFSPRAKEN OPSLAAN IN';

  @override
  String get settingsNotificationsRow => 'Meldingen';

  @override
  String get settingsNotificationsOn => 'Aan';

  @override
  String get settingsNotificationsOff => 'Uit';

  @override
  String get notificationsEyebrow => 'Meldingen';

  @override
  String get notificationsTitle => 'Houd je cyclus in de gaten';

  @override
  String get notificationsSubtitle =>
      'Een melding op je salarisdag en als een bon klaar is. Verder niets.';

  @override
  String get notificationsBenefitPayday =>
      'Melding op je salarisdag, als een nieuwe cyclus begint';

  @override
  String get notificationsAllowButton => 'Meldingen inschakelen';

  @override
  String get notificationsDisableButton => 'Meldingen uitschakelen';

  @override
  String get notificationsActiveBadge => 'Meldingen ingeschakeld';

  @override
  String get notificationsLaterButton => 'Niet nu';

  @override
  String get notificationsDontAskAgainButton => 'Niet meer vragen';

  @override
  String get permissionDisableInApp => 'Machtiging uitschakelen';

  @override
  String get permissionOpenSystemSettings => 'Apparaatinstellingen openen';

  @override
  String get settingsUpdatesSection => 'Updates';

  @override
  String get settingsUpdatesRow => 'App-updates';

  @override
  String get settingsUpdatesRowSub => 'Zoekt nieuwe versies voor Android';

  @override
  String get settingsUpdatesChannel => 'Stabiel kanaal';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Nieuwe versie beschikbaar: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError => 'Zoeken naar updates lukt nu niet';

  @override
  String get wizardStepPasscodeTitle => 'Beveilig met een code';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Kies nu een code van 4 of 6 cijfers, of sla dit over en stel hem later in bij Beveiliging.';

  @override
  String get wizardStepAiTitle => 'Scan je bonnen';

  @override
  String get wizardStepAiSubtitle =>
      'Maak een foto van de bon en de uitgave vult zichzelf in.';

  @override
  String get wizardAiSlide1Title => 'Foto maken en klaar';

  @override
  String get wizardAiSlide1Body =>
      'Maak een foto van een bon of kies er een uit de galerij: totaal, datum, tijd en winkel worden vanzelf ingevuld.';

  @override
  String get wizardAiSlide2Title =>
      'Liever nauwkeuriger? Gebruik kunstmatige intelligentie';

  @override
  String get wizardAiSlide2Body =>
      'Een dienst zoals Gemini, Claude of ChatGPT kan de bon lezen in plaats van je telefoon. Je hebt een API-sleutel nodig: een persoonlijke code die je op hun website maakt en hier plakt.';

  @override
  String get wizardAiSlide3Title => 'Volledige controle, snel bevestigen';

  @override
  String get wizardAiSlide3Body =>
      'Je controleert de gegevens altijd voordat je opslaat. Je kunt de dienst wisselen of uitzetten wanneer je wilt via Instellingen → Geavanceerd.';

  @override
  String get wizardReceiptsEyebrow => 'BONNEN';

  @override
  String get wizardOcrSlideTitle => 'Alles op je telefoon, zonder sleutel';

  @override
  String get wizardOcrSlideBody =>
      'Je telefoon herkent de gedrukte tekst op de bon en vindt het totaal, de datum en de winkel. De foto wordt naar niemand gestuurd.';

  @override
  String get ocrIntroTitle => 'Zo werkt OCR';

  @override
  String get ocrIntroBody =>
      'OCR staat voor optische tekenherkenning: je telefoon zet de tekst van een foto om in woorden en getallen die de app kan gebruiken.';

  @override
  String get ocrIntroStep1 =>
      'Je maakt een foto van de bon of kiest er een uit de galerij.';

  @override
  String get ocrIntroStep2 =>
      'Je telefoon leest de tekst en de app zoekt het totaal, de datum en de winkel.';

  @override
  String get ocrIntroStep3 =>
      'Je controleert de gegevens en slaat de uitgave op.';

  @override
  String get ocrIntroNote =>
      'Het is gratis en de foto wordt op je telefoon gelezen. Bij vervaagde of gekreukte bonnen kan het misgaan: AI is dan meestal nauwkeuriger.';

  @override
  String get ocrIntroActivate => 'OCR inschakelen';

  @override
  String get ocrIntroEnabled => 'OCR staat aan';

  @override
  String get ocrIntroDeactivate => 'OCR uitschakelen';

  @override
  String get wizardProvidersActive => 'Actieve lezers';

  @override
  String get wizardOcrRowSub => 'Je telefoon doet het, gratis';

  @override
  String get securityNotifDetailsRow => 'Inhoud van meldingen tonen';

  @override
  String get securityNotifDetailsSub =>
      'Als dit uit staat, ontbreken bedrag en winkel in de meldingen';

  @override
  String get securitySectionTitle => 'Beveiliging';

  @override
  String get securityPasscodeRow => 'Codevergrendeling';

  @override
  String get securityPasscodeActive => 'Code ingeschakeld';

  @override
  String get securityPasscodeNotSet => 'Geen code ingesteld';

  @override
  String get securitySetPasscode => 'Code instellen';

  @override
  String get securityChangePasscode => 'Code wijzigen';

  @override
  String get securityRemovePasscode => 'Code verwijderen';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Maak een code van $digits cijfers';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits cijfers';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Voer de huidige code in';

  @override
  String get securityVerifyToRemoveTitle =>
      'Voer de code in om die te verwijderen';

  @override
  String get securityTimeoutRow => 'Code vragen';

  @override
  String get securityTimeoutImmediate => 'Direct';

  @override
  String get securityTimeout1Min => 'Na 1 minuut';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Na $minutes minuten';
  }

  @override
  String get securityConfirmPinTitle => 'Bevestig de code';

  @override
  String get securityEnterPinTitle => 'Voer de code in';

  @override
  String get securityPinWrong => 'Verkeerde code, probeer opnieuw';

  @override
  String get securityPinMismatch => 'De codes komen niet overeen';

  @override
  String get securityPasscodeSavedToast => 'Code opgeslagen';

  @override
  String get securityPasscodeRemovedToast => 'Code verwijderd';

  @override
  String get securityBiometricLabel => 'Biometrisch ontgrendelen';

  @override
  String get securityFingerprintLabel => 'Vingerafdruk';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Stel eerst een vingerafdruk of gezicht in bij de apparaatinstellingen';

  @override
  String get securityBiometricSub =>
      'Ontgrendel de app snel met je gezicht of vingerafdruk';

  @override
  String get securityBiometricReason =>
      'Bevestig dat jij het bent om Diamond-Aevum te ontgrendelen';

  @override
  String get securityShakeToHideRow => 'Schudden om bedragen te verbergen';

  @override
  String get securityShakeToHideSub =>
      'Kijkt er iemand mee? Schud je telefoon en de bedragen verdwijnen. Schud nog eens om ze te zien.';

  @override
  String get securityHideAmountsRow => 'Bedragen verbergen';

  @override
  String get securityHideAmountsSub => 'In plaats van cijfers zie je puntjes';

  @override
  String get exportRowTitle => 'Gegevens exporteren';

  @override
  String get exportRowSub =>
      'Bewaar een kopie van je transacties, te openen met Excel';

  @override
  String get importRowTitle => 'Gegevens importeren';

  @override
  String get importRowSub =>
      'Haal transacties uit een andere app, van je bank of uit Excel';

  @override
  String get exportSheetTitle => 'Transacties exporteren';

  @override
  String get exportFormatLabel => 'Bestandsformaat';

  @override
  String get exportPeriodLabel => 'Periode';

  @override
  String get exportRange30 => 'Laatste 30 dagen';

  @override
  String get exportRange60 => 'Laatste 60 dagen';

  @override
  String get exportRange365 => 'Laatste 365 dagen';

  @override
  String get exportRangeAll => 'Alles';

  @override
  String get exportRangeCustom => 'Aangepast';

  @override
  String get exportDateFrom => 'Van';

  @override
  String get exportDateTo => 'Tot';

  @override
  String exportCountPreview(int count) {
    return '$count transacties geselecteerd voor export';
  }

  @override
  String get exportActionButton => 'Bestand exporteren';

  @override
  String get exportNoTransactions => 'Geen transacties in de gekozen periode.';

  @override
  String exportSuccessMessage(int count) {
    return '$count transacties geëxporteerd';
  }

  @override
  String importSuccessMessage(int count) {
    return '$count transacties geïmporteerd';
  }

  @override
  String get avatarPickerTitle => 'Profielfoto';

  @override
  String get avatarChangePhoto => 'Profielfoto wijzigen';

  @override
  String get avatarChooseGallery => 'Galerij';

  @override
  String get avatarTakePhoto => 'Foto maken';

  @override
  String get avatarCameraErrorToast =>
      'De camera kan op dit apparaat niet worden geopend';

  @override
  String get debugLogsTitle => 'Systeemlogboeken';

  @override
  String get debugLogsSub =>
      'Lokaal opgeslagen logboeken bekijken en exporteren';

  @override
  String get debugLogsExportAction => 'Exporteren';

  @override
  String get debugLogsClearAction => 'Logboeken wissen';

  @override
  String get debugLogsExportedToast => 'Logbestand geëxporteerd';

  @override
  String get debugLogsClearedToast => 'Logboeken gewist';

  @override
  String get debugLogsEmpty => 'Geen logboeken voor het gekozen filter';

  @override
  String get debugDistributionTitle => 'Android-kanaal (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simuleert de losse APK of de versie van Google Play';

  @override
  String get debugPlayIntro => 'Openingsanimatie afspelen';

  @override
  String get debugPlayIntroSub =>
      'Speelt de animatie van de eerste start af zonder je gegevens te wijzigen';

  @override
  String get debugTestUpdatePrompt => 'Updatemelding testen';

  @override
  String get debugTestUpdatePromptSub =>
      'Voorbeeld van de melding voor het actieve platform en kanaal';

  @override
  String get updatePromptTitle => 'Update beschikbaar';

  @override
  String get updatePromptIosBody =>
      'Er is een nieuwe versie van Diamond-Aevum. Werk de app bij voor de nieuwste functies en verbeteringen.';

  @override
  String get updatePromptPlayStoreBody =>
      'Er staat een nieuwe versie van Diamond-Aevum op Google Play. Werk de app bij via de winkel.';

  @override
  String get updatePromptStandaloneBody =>
      'Er is een nieuwe versie. Je kunt die direct in de app downloaden en installeren.';

  @override
  String get updateStandaloneDownloadAction => 'Downloaden en bijwerken';

  @override
  String get updateInstallNowAction => 'Update installeren';

  @override
  String get updateStandaloneReadyBody =>
      'APK gedownload: klaar om te installeren.';

  @override
  String get updateChangelogTitle => 'Wat is er nieuw';

  @override
  String get updateDownloadFailed =>
      'Downloaden mislukt. Probeer het later opnieuw.';

  @override
  String get updateInstallPermissionToast =>
      'Sta installaties uit deze bron toe en tik dan opnieuw op Installeren.';

  @override
  String get permissionCameraGrantedToast => 'Cameratoegang ingeschakeld';

  @override
  String get permissionCameraDeniedToast => 'Cameratoegang geweigerd';

  @override
  String get permissionGalleryGrantedToast =>
      'Toegang tot foto\'s ingeschakeld';

  @override
  String get permissionGalleryDeniedToast => 'Toegang tot foto\'s geweigerd';

  @override
  String get avatarResetDefault => 'Standaard';

  @override
  String get avatarTabMesh => 'Kleurverlopen';

  @override
  String get avatarTabPalettes => 'Kleurenpaletten';

  @override
  String get avatarCropSquareTitle => 'Vierkant bijsnijden 1:1';

  @override
  String get avatarCropSquareHint =>
      'Zoom of sleep binnen het vierkant: in je profiel is de foto rond.';

  @override
  String get settingsThemesLightGroup => 'Lichte thema\'s';

  @override
  String get settingsThemesDarkGroup => 'Donkere thema\'s';

  @override
  String get settingsThemesShowMore => 'Meer tonen';

  @override
  String get settingsThemesShowLess => 'Minder tonen';

  @override
  String get themeClassicWhite => 'Klassiek wit';

  @override
  String get themeClassicDark => 'Klassiek donker';

  @override
  String get themeLightPorcelain => 'Porselein';

  @override
  String get themeLightGlacier => 'Gletsjer';

  @override
  String get themeLightCashmere => 'Kasjmier';

  @override
  String get themeLightRoseQuartz => 'Rozenkwarts';

  @override
  String get themeLightBotanical => 'Botanisch';

  @override
  String get themeLightBordeaux => 'Ivoor en robijn';

  @override
  String get themeLightPeachAqua => 'Perzik en salie';

  @override
  String get themeLightSkyCream => 'Roomkleurige hemel';

  @override
  String get themeDarkObsidian => 'Amberleisteen';

  @override
  String get themeDarkNightfall => 'Middernacht';

  @override
  String get themeDarkPinewood => 'Dennenbos';

  @override
  String get themeDarkVelvetPlum => 'Nachtrobijn';

  @override
  String get themeDarkTwilight => 'Lavendel';

  @override
  String get themeDarkMochaGold => 'Champagne';

  @override
  String get themeDarkCobalt => 'Kobalt';

  @override
  String get themeDarkEmerald => 'Smaragd';

  @override
  String get settingsUpdatesAutoCheck => 'Automatisch controleren';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Als je de app opent, zegt hij of er een nieuwe versie is';

  @override
  String get settingsUpdatesCheckNow => 'Zoeken naar updates';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum is bijgewerkt';

  @override
  String get catIncSalary => 'Salaris';

  @override
  String get catIncGifts => 'Cadeaus';

  @override
  String get catIncOtherIncome => 'Andere inkomsten';

  @override
  String get catIncLoan => 'Lening';

  @override
  String get catIncParentalLeave => 'Ouderschapsverlof';

  @override
  String get catIncInsurance => 'Verzekeringsuitkering';

  @override
  String get catIncRefunds => 'Terugbetalingen';

  @override
  String get catIncSales => 'Verkoop';

  @override
  String get catIncInvestments => 'Beleggingen';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Huurinkomsten';

  @override
  String get catIncOther => 'Overig';

  @override
  String get catExpGroceries => 'Boodschappen';

  @override
  String get catExpHome => 'Huis';

  @override
  String get catExpLeisure => 'Vrije tijd';

  @override
  String get catExpHealth => 'Gezondheid';

  @override
  String get catExpShopping => 'Winkelen';

  @override
  String get catExpTransport => 'Vervoer';

  @override
  String get catExpStudy => 'Studie';

  @override
  String get catExpGifts => 'Cadeaus';

  @override
  String get catExpBeauty => 'Verzorging';

  @override
  String get catExpWork => 'Werk';

  @override
  String get catExpOther => 'Overig';

  @override
  String get catExpFuel => 'Brandstof';

  @override
  String get settingsSectionPrivacy => 'Privacy';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Privacybeleid';

  @override
  String get privacyRowSub =>
      'Welke gegevens de app gebruikt en waar ze heen gaan';

  @override
  String get legalNotesRowTitle => 'Juridische informatie';

  @override
  String get legalNotesRowSub => 'Geld, bonnen en merken: wat je moet weten';

  @override
  String get legalUpdated => 'Laatst bijgewerkt: 1 januari 2027';

  @override
  String get legalStorageTitle => 'Je gegevens blijven op je apparaat';

  @override
  String get legalStorageBody =>
      'Profiel, transacties, budgetten, categorieën, afspraken en voorkeuren worden alleen op dit apparaat bewaard. De ontwikkelaar heeft geen servers die ze ontvangen, kan ze niet zien en verzamelt ze niet. Je code (als hash) en je API-sleutels staan in de beveiligde opslag van het systeem.';

  @override
  String get legalNetworkTitle =>
      'Wanneer de app verbinding maakt met internet';

  @override
  String get legalNetworkBody =>
      '• Updates: de app leest een versiebestand van GitHub en downloadt daar, als jij dat wilt, de update. GitHub ontvangt technische gegevens zoals je IP-adres.\n• Scannen met Gemini, Claude of ChatGPT, alleen als je het inschakelt: de foto van de bon gaat met je API-sleutel naar Google, Anthropic of OpenAI.\n• Lokaal model, alleen als je het inschakelt: de foto gaat naar het adres dat je hebt ingevuld.\n• OCR op Android-apparaten: foto en tekst worden op de telefoon verwerkt, maar het onderdeel ML Kit van Google stuurt technische gebruiks- en prestatiegegevens naar Google. Op iPhone gebeurt de herkenning met Apple Vision op het apparaat.\n• Actieve gebruikers, alleen als je akkoord gaat: één keer per dag meldt de app aan de website van de ontwikkelaar dat hij is geopend en, de eerste keer, dat het een nieuwe installatie is. Er worden geen kenmerken of inhoud van jou verstuurd: de website bewaart alleen het totale aantal keren openen per dag. Zoals bij elke verbinding ontvangt Cloudflare, waar de website staat, het IP-adres; de ontwikkelaar bewaart het niet.\n• Feedback, alleen als je op Versturen tikt: dezelfde website ontvangt je bericht, je e-mailadres als je het invult, de taal, de appversie en het systeem.';

  @override
  String get legalPermissionsTitle => 'Machtigingen';

  @override
  String get legalPermissionsBody =>
      'Camera, foto\'s, agenda, meldingen en biometrie zijn optioneel en worden alleen voor die functies gebruikt. De app ontvangt nooit gegevens van je vingerafdruk of gezicht. Je kunt machtigingen altijd intrekken in de systeeminstellingen.';

  @override
  String get legalRightsTitle => 'Jij beheert je gegevens';

  @override
  String get legalRightsBody =>
      'Je kunt je gegevens in de app aanpassen, transacties exporteren als CSV of Excel en alles verwijderen via Instellingen → Gevarenzone → Alle gegevens verwijderen. Voor gegevens bij Google, Anthropic, OpenAI of GitHub geldt hun eigen beleid.';

  @override
  String get legalFinanceTitle => 'Geen financieel advies';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum is een hulpmiddel voor je eigen administratie. Het geeft geen financieel, fiscaal, boekhoudkundig of beleggingsadvies, maakt geen verbinding met bankrekeningen en verplaatst geen geld.';

  @override
  String get legalReceiptsTitle => 'Bonnen en automatisch lezen';

  @override
  String get legalReceiptsBody =>
      'Waarden die door AI of OCR zijn gelezen kunnen fout zijn: controleer ze altijd voor het opslaan. Een scan vervangt het origineel niet: bewaar het als je het nodig hebt voor garantie, aftrek of belasting.';

  @override
  String get legalTrademarksTitle => 'Merken';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple en de andere namen en logo\'s zijn van hun eigenaars. Diamond-Aevum is een onafhankelijk project, niet met hen verbonden en niet door hen goedgekeurd.';

  @override
  String get legalContactTitle => 'Contact';

  @override
  String get legalContactBody =>
      'Heb je vragen, gebruik dan ‘Feedback sturen’ via Instellingen → Feedback: je bericht gaat privé naar de ontwikkelaar. Je kunt ook een issue openen op GitHub, maar daar is het openbaar: zet er geen persoonlijke gegevens in.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Project op GitHub openen';

  @override
  String get licensesRowTitle => 'Opensourcelicenties';

  @override
  String get licensesRowSub => 'Lettertype Inter, Flutter en bibliotheken';

  @override
  String get settingsSectionDanger => 'Gevarenzone';

  @override
  String get eraseRowTitle => 'Alle gegevens verwijderen';

  @override
  String get eraseRowSub => 'Wis alles en begin opnieuw';

  @override
  String get eraseConfirmTitle => 'Alle gegevens verwijderen?';

  @override
  String get eraseConfirmBody =>
      'Profiel, transacties, budgetten, categorieën, afspraken in de app, foto, code, API-sleutels, voorkeuren en logboeken worden van dit apparaat verwijderd.\n\nGeëxporteerde bestanden en afspraken in de agenda\'s van je telefoon blijven staan. Wil je een kopie, exporteer dan eerst je gegevens.';

  @override
  String get eraseVerifyTitle =>
      'Voer de code in om de gegevens te verwijderen';

  @override
  String get eraseFinalTitle => 'Dit kan niet ongedaan worden gemaakt';

  @override
  String get eraseFinalBody =>
      'Je gegevens zijn niet te herstellen. Wil je ze definitief verwijderen?';

  @override
  String get eraseFinalAction => 'Alles verwijderen';

  @override
  String get currencyCommonHeading => 'MEEST GEBRUIKT';

  @override
  String get currencyAllHeading => 'ALLE VALUTA\'S';

  @override
  String get currencySearchHint => 'Zoek valuta of land';

  @override
  String get currencySearchEmpty => 'Geen valuta gevonden.';

  @override
  String get currencyNoConversionNote =>
      'Al opgeslagen bedragen worden niet omgerekend.';

  @override
  String get calendarTypeEvent => 'Afspraak';

  @override
  String get calendarTypeChecklist => 'Checklist';

  @override
  String get calendarTypeEventSub =>
      'Opgeslagen in de agenda van je telefoon, met een melding.';

  @override
  String get calendarTypeChecklistSub =>
      'Blijft alleen in deze app en kan worden afgevinkt. Stuurt geen meldingen.';

  @override
  String get calendarReminderRow => 'Melding';

  @override
  String get calendarReminderNone => 'Geen';

  @override
  String get calendarReminderAtTime => 'Op het tijdstip zelf';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min vooraf';
  }

  @override
  String get calendarReminderHourBefore => '1 uur vooraf';

  @override
  String get calendarReminderDayBefore => '1 dag vooraf';

  @override
  String get calendarReminderDayBeforeAt9 => 'Dag ervoor, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Opgeslagen in de agenda $name';
  }

  @override
  String get calendarErrorPermission =>
      'Om de afspraak op je telefoon op te slaan is toegang tot de agenda nodig. Sta die toe of kies Checklist.';

  @override
  String get calendarErrorSave =>
      'De agenda van je telefoon accepteerde de wijziging niet. Probeer opnieuw of doe het in de agenda-app.';

  @override
  String get betaDialogTitle => 'Bètaversie';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum is nog in ontwikkeling: sommige dingen kunnen veranderen of niet perfect werken. Exporteer voor de zekerheid af en toe je gegevens via Instellingen.';

  @override
  String get aiKeyCheckingTitle => 'Sleutel wordt getest…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Er gaat een klein testverzoek naar $provider.';
  }

  @override
  String get aiKeyWorkingTitle => 'De sleutel werkt';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider heeft geantwoord. Je kunt nu bonnen scannen.';
  }

  @override
  String get aiKeyQuotaTitle => 'Geldige sleutel, limiet bereikt';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company herkent de sleutel, maar de beschikbare verzoeken zijn voorlopig op. Hij is opgeslagen: probeer het later opnieuw.';
  }

  @override
  String get aiKeyRejectedTitle => 'De sleutel werkt niet';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company heeft hem geweigerd, dus hij is niet opgeslagen. Controleer of je hem helemaal hebt gekopieerd.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Controleren lukt niet';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider heeft niet geantwoord. Controleer de verbinding en probeer opnieuw.';
  }

  @override
  String get aiKeyFixAction => 'Sleutel corrigeren';

  @override
  String get aiKeyRetryAction => 'Opnieuw proberen';

  @override
  String get aiKeySaveAnywayAction => 'Opslaan zonder controle';

  @override
  String get checklistNewTitle => 'Nieuwe checklist';

  @override
  String get checklistEditTitle => 'Checklist bewerken';

  @override
  String get checklistTitleHint => 'Bijv. boodschappen, rekeningen...';

  @override
  String get checklistItemsLabel => 'Punten';

  @override
  String checklistItemHint(int number) {
    return 'Punt $number';
  }

  @override
  String get checklistAddItem => 'Punt toevoegen';

  @override
  String get paydayReminderRow => 'Salarismelding';

  @override
  String get paydayReminderRowSub => 'Rond 9:00 op je salarisdag';

  @override
  String get paydayReminderTitle => 'Het is salarisdag';

  @override
  String get paydayReminderBody =>
      'Een nieuwe periode begint. Leg je inkomst vast als het salaris binnen is.';

  @override
  String get notificationsBenefitReceipt => 'Melding als een bon is gelezen';

  @override
  String get paydaySnoozeAction => 'Herinner me vanavond';

  @override
  String get paydaySnoozedLabel => 'Ik herinner je vanavond rond 20:00.';

  @override
  String get paydayCardAdd => 'Inkomst vastleggen';

  @override
  String get paydayEveningTitle => 'Is je salaris binnen?';

  @override
  String get paydayEveningBody => 'Zo ja, leg de inkomst vast.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Als je een bon scant, verlaat de foto je telefoon en gaat die via HTTPS rechtstreeks naar de API van Anthropic met je persoonlijke API-sleutel.\n• De app gebruikt geen tussenliggende servers: de gelezen gegevens en je sleutel blijven alleen op je apparaat bewaard.\n• Bedek onnodige gevoelige gegevens (zoals kaartnummers) voordat je de foto maakt.';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Hoe $company je foto\'s gebruikt';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Volgens de commerciële voorwaarden van Anthropic worden gegevens die via de API zijn verzonden niet gebruikt om modellen te trainen, tenzij je dat toestaat.\n• Anthropic bewaart ze normaal 30 dagen, en langer alleen in bijzondere gevallen zoals wettelijke plichten of misbruik.\n• De dienst is betaald: de kosten gaan van je Anthropic-account af.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Als je een bon scant, verlaat de foto je telefoon en gaat die via HTTPS rechtstreeks naar de API van OpenAI met je persoonlijke API-sleutel.\n• De app gebruikt geen tussenliggende servers: de gelezen gegevens en je sleutel blijven alleen op je apparaat bewaard.\n• Bedek onnodige gevoelige gegevens (zoals kaartnummers) voordat je de foto maakt.';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Volgens de commerciële voorwaarden van OpenAI worden gegevens die via de API zijn verzonden niet gebruikt om modellen te trainen, tenzij je dat toestaat.\n• OpenAI bewaart ze normaal 30 dagen, en langer alleen in bijzondere gevallen zoals wettelijke plichten of misbruik.\n• De dienst is betaald: de kosten gaan van je OpenAI-account af.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Voorwaarden van $company lezen';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Ik ben minstens 18 jaar, ik accepteer de voorwaarden van $company en ik begrijp dat foto\'s van bonnen vanaf mijn apparaat naar $company gaan.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return '$provider inschakelen';
  }

  @override
  String get aiKeyNoCreditTitle => 'Geldige sleutel, geen tegoed';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company herkent de sleutel, maar je account heeft geen tegoed. Hij is opgeslagen: voeg tegoed toe om te scannen.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Het tegoed van je $company-account is op. Voeg tegoed toe of kies een andere lezer.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Het model staat niet meer op de server of kan geen foto\'s lezen. Controleer het bij Instellingen → Geavanceerd.';

  @override
  String get localModelName => 'Lokaal model';

  @override
  String get localModelShort => 'Lokaal';

  @override
  String get localModelRowSub => 'Voor experts: een AI op je eigen computer';

  @override
  String get localModelIntro =>
      'Gebruik een model dat op je eigen computer, server of telefoon draait. De foto gaat alleen naar het adres dat je hier invult.';

  @override
  String get localModelHelp =>
      'Werkt met Ollama, LM Studio, llama.cpp en andere programma\'s die de OpenAI-API ondersteunen. Het model moet foto\'s kunnen lezen. Telefoon en computer moeten op hetzelfde netwerk zitten, en het programma moet verbindingen vanaf het netwerk accepteren (in Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Serveradres';

  @override
  String get localModelKeyLabel => 'API-sleutel (optioneel)';

  @override
  String get localModelModelLabel => 'Model';

  @override
  String get localModelModelHint => 'Naam van het model';

  @override
  String get localModelFindAction => 'Modellen zoeken';

  @override
  String get localModelNoneFound =>
      'De server antwoordt, maar heeft geen modellen. Download er een of typ de naam.';

  @override
  String get localModelAddressInvalid =>
      'Ongeldig adres. Voorbeeld: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Buiten je thuisnetwerk is een https-adres nodig, anders gaan foto\'s onbeveiligd over het net.';

  @override
  String get localModelCheckingTitle => 'Model wordt getest…';

  @override
  String get localModelCheckingBody =>
      'De eerste start kan een paar minuten duren.';

  @override
  String get localModelWorkingTitle => 'Het model werkt';

  @override
  String get localModelFailedTitle => 'Het model antwoordt niet goed';

  @override
  String get localModelUnreachableTitle => 'Server niet bereikbaar';

  @override
  String get localModelUnreachableBody =>
      'Controleer of het programma draait, het adres klopt en de telefoon op hetzelfde netwerk zit.';

  @override
  String get localModelKeyRejected =>
      'De server heeft de API-sleutel geweigerd.';

  @override
  String get localModelMissing =>
      'De server kent dit model niet. Controleer de naam of het adres.';

  @override
  String get localModelNoVision =>
      'Dit model kan geen foto\'s lezen. Kies er een die dat wel kan.';

  @override
  String get localModelIncompatible =>
      'De server antwoordde op een manier die de app niet begrijpt.';

  @override
  String get localModelFixAction => 'Gegevens aanpassen';

  @override
  String get localModelRemoveAction => 'Model verwijderen';

  @override
  String get localModelSavedToast => 'Lokaal model opgeslagen';

  @override
  String get localModelRemovedToast => 'Lokaal model verwijderd';

  @override
  String get importTitle => 'Transacties importeren';

  @override
  String get importReading => 'Bestand wordt gelezen…';

  @override
  String get importSaving => 'Transacties worden opgeslagen…';

  @override
  String importFoundTitle(int count) {
    return '$count transacties om te importeren';
  }

  @override
  String get importNothingTitle => 'Niets nieuws om te importeren';

  @override
  String importPeriod(String start, String end) {
    return 'Van $start tot $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Inkomsten ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Uitgaven ($count)';
  }

  @override
  String get importSkippedTitle => 'Overgeslagen regels';

  @override
  String get importSkippedDuplicates => 'Al in de app';

  @override
  String get importSkippedTransfers =>
      'Overboekingen tussen je eigen rekeningen';

  @override
  String get importSkippedUnfinished =>
      'In behandeling, geannuleerd of geweigerd';

  @override
  String get importSkippedUnreadable => 'Zonder geldige datum of bedrag';

  @override
  String get importForeignTitle => 'Bedragen in andere valuta meenemen';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count transacties in $currencies. Het getal blijft gelijk, zonder omrekening.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Ontbrekende categorieën maken ($count)';
  }

  @override
  String get importMonthFirst => 'De maand staat voor de dag';

  @override
  String get importMonthFirstSub =>
      'De datums in dit bestand kun je op twee manieren lezen: controleer de periode hierboven.';

  @override
  String get importColumnsTitle => 'Kolommen van het bestand';

  @override
  String get importColumnsHint =>
      'Klopt er iets niet, tik dan op een regel en kies de juiste kolom.';

  @override
  String get importColumnsNeeded =>
      'Niet alle kolommen zijn herkend. Kies in elk geval de datum en het bedrag.';

  @override
  String get importColumnNone => 'Geen';

  @override
  String importColumnNumber(int number) {
    return 'Kolom $number';
  }

  @override
  String get importFieldDate => 'Datum';

  @override
  String get importFieldAmount => 'Bedrag';

  @override
  String get importFieldIncome => 'Bedrag inkomsten';

  @override
  String get importFieldExpense => 'Bedrag uitgaven';

  @override
  String get importFieldType => 'Inkomst of uitgave';

  @override
  String get importFieldCategory => 'Categorie';

  @override
  String get importFieldNote => 'Notitie';

  @override
  String get importFieldCurrency => 'Valuta';

  @override
  String get importAction => 'Importeren';

  @override
  String get importDoneTitle => 'Import voltooid';

  @override
  String get importErrorTitle => 'Bestand niet leesbaar';

  @override
  String get importErrorOldExcel =>
      'Dit is een oud Excel-bestand (.xls) of het is met een wachtwoord beveiligd. Open het met Excel, Google Spreadsheets of LibreOffice, sla het op als .xlsx of CSV en probeer opnieuw.';

  @override
  String get importErrorEmpty => 'Het bestand is leeg of groter dan 20 MB.';

  @override
  String get importErrorUnreadable =>
      'De inhoud is geen tabel die de app kent. Er is een CSV-, Excel- (.xlsx) of OpenDocument-bestand (.ods) nodig.';

  @override
  String get feedbackRowTitle => 'Feedback sturen';

  @override
  String get feedbackRowSub => 'Meld een probleem of stel een functie voor';

  @override
  String get languageSearchHint => 'Zoek een taal';

  @override
  String get languageSearchEmpty => 'Geen taal gevonden.';

  @override
  String get amountsHiddenToast => 'Gegevens verborgen';

  @override
  String get amountsShownToast => 'Gegevens zichtbaar';

  @override
  String get helpRowTitle => 'Hoe de app werkt';

  @override
  String get helpRowSub => 'Het belangrijkste, in gewone woorden';

  @override
  String get helpCycleTitle => 'Van salaris tot salaris';

  @override
  String get helpCycleBody =>
      'Kies de dag waarop je betaald wordt. Is dat de 27e, dan loopt de maand voor de app van de 27e tot de 26e. Het grote bedrag bij Start is wat je overhoudt: inkomsten min uitgaven.';

  @override
  String get helpMoneyTitle => 'Inkomsten en uitgaven';

  @override
  String get helpMoneyBody =>
      'Druk bij Financiën op Toevoegen en schrijf wat je hebt uitgegeven of gekregen. Bij Grafiek zie je waar het geld heen gaat en kun je per categorie een limiet instellen.';

  @override
  String get helpReceiptsTitle => 'Bonnen';

  @override
  String get helpReceiptsBody =>
      'Maak een foto van een bon en de app probeert bedrag, datum en winkel in te vullen. Hij kan zich vergissen: controleer altijd voordat je opslaat.';

  @override
  String get helpCalendarTitle => 'Afspraken en lijstjes';

  @override
  String get helpCalendarBody =>
      'Bij Agenda zie je wat je elke dag hebt uitgegeven, noteer je afspraken en maak je lijstjes om af te vinken.';

  @override
  String get helpDataTitle => 'Waar je gegevens staan';

  @override
  String get helpDataBody =>
      'Alleen op deze telefoon, zonder account. Raak je de telefoon kwijt of verwijder je de app, dan ben je ook de gegevens kwijt: bewaar af en toe een kopie met ‘Gegevens exporteren’.';

  @override
  String get usageRowTitle => 'Telling van actieve gebruikers';

  @override
  String get usageRowSub => 'Telt wie de app gebruikt, zonder naam of bedragen';

  @override
  String get usageStepTitle =>
      'Mogen we je meetellen als gebruiker van de app?';

  @override
  String get usageStepSubtitle =>
      'Zo weten we hoeveel mensen Diamond-Aevum gebruiken. Meer niet.';

  @override
  String get usageSentTitle => 'Wat één keer per dag wordt verstuurd';

  @override
  String get usageSentBody =>
      'Alleen dat de app is geopend en, de eerste keer, dat het een nieuwe installatie is.';

  @override
  String get usageNotSentTitle => 'Wat niet wordt verstuurd';

  @override
  String get usageNotSentBody =>
      'Naam, e-mail, bedragen, transacties, afspraken en wat je in de app doet.';

  @override
  String get usageChangeNote =>
      'Je kunt dit altijd wijzigen via Instellingen → Privacy.';

  @override
  String get usageAccept => 'Ja, tel mij mee';

  @override
  String get usageDecline => 'Nee, bedankt';

  @override
  String get feedbackIntro => 'Je bericht gaat privé naar de ontwikkelaar.';

  @override
  String get feedbackMessageLabel => 'Bericht';

  @override
  String get feedbackMessageHint =>
      'Wat werkt niet of wat zou je graag willen?';

  @override
  String get feedbackEmailLabel => 'E-mail';

  @override
  String get feedbackEmailHint => 'Alleen als je antwoord wilt';

  @override
  String feedbackAttached(String details) {
    return 'Met het bericht gaan ook de taal, de appversie en het systeem mee: $details.';
  }

  @override
  String get feedbackSend => 'Versturen';

  @override
  String get feedbackSentTitle => 'Bedankt!';

  @override
  String get feedbackSentBody => 'Je bericht is aangekomen.';

  @override
  String get feedbackErrorEmail =>
      'Controleer het e-mailadres: het lijkt niet te kloppen.';

  @override
  String get feedbackErrorTooMany =>
      'Te veel berichten in korte tijd. Probeer het over een paar minuten opnieuw.';

  @override
  String get feedbackErrorFailed =>
      'Niet verstuurd. Je tekst staat er nog: controleer de verbinding en probeer het opnieuw.';

  @override
  String get recurringTitle => 'Terugkerende betalingen';

  @override
  String get recurringIntro =>
      'Huur, abonnementen, rekeningen: noteer ze één keer en op de juiste dag zet de app ze zelf bij je transacties. Er wordt geen geld verplaatst, alleen je overzicht blijft kloppen.';

  @override
  String get recurringNoteHint => 'Bijv. Huur';

  @override
  String get recurringEveryLabel => 'Herhaalt zich';

  @override
  String get repeatWeek => 'Elke week';

  @override
  String get repeatMonth => 'Elke maand';

  @override
  String get repeatTwoMonths => 'Elke 2 maanden';

  @override
  String get repeatThreeMonths => 'Elke 3 maanden';

  @override
  String get repeatYear => 'Elk jaar';

  @override
  String get recurringNextLabel => 'Volgende keer';

  @override
  String get recurringDeleteNote =>
      'Transacties die al zijn toegevoegd, blijven staan.';

  @override
  String recurringUpcoming(String amount) {
    return 'Nog te betalen vóór je salaris: $amount';
  }

  @override
  String get widgetDescription => 'Wat je overhoudt tot je volgende salaris';

  @override
  String get widgetStale => 'Open de app om bij te werken';

  @override
  String get securityWidgetRow => 'Bedragen tonen in de widget';

  @override
  String get securityWidgetSub =>
      'Als dit uit staat, toont de widget puntjes: hij is ook zonder code te lezen';

  @override
  String get helpRecurringTitle => 'Terugkerende betalingen';

  @override
  String get helpRecurringBody =>
      'Open in Financiën de terugkerende betalingen en noteer wat je steeds hetzelfde betaalt, zoals de huur. Op de juiste dag voegt de app het zelf toe.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Houd het startscherm van je telefoon ingedrukt, kies Widgets en zoek Diamond Aevum: je ziet wat je overhoudt zonder de app te openen.';

  @override
  String widgetPayday(String days) {
    return '$days tot je salaris';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Nog te betalen $amount';
  }

  @override
  String get emailRowSub => 'Of schrijf een e-mail';

  @override
  String get emailCopiedToast => 'E-mailadres gekopieerd';
}
