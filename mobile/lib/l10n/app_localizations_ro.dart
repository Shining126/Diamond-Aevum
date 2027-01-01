// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finanțe';

  @override
  String get navBudget => 'Grafic';

  @override
  String get navHome => 'Acasă';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navSettings => 'Setări';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonSave => 'Salvează';

  @override
  String get commonAdd => 'Adaugă';

  @override
  String get commonEdit => 'Modifică';

  @override
  String get commonDelete => 'Șterge';

  @override
  String get commonContinue => 'Continuă';

  @override
  String get commonBack => 'Înapoi';

  @override
  String get commonDone => 'Gata';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Opțional';

  @override
  String get commonIncome => 'Venituri';

  @override
  String get commonExpense => 'Cheltuieli';

  @override
  String get commonIncomeSingle => 'Venit';

  @override
  String get commonExpenseSingle => 'Cheltuială';

  @override
  String get commonBalance => 'Sold';

  @override
  String get commonCategory => 'Categorie';

  @override
  String get commonCategories => 'Categorii';

  @override
  String get commonNote => 'Notă';

  @override
  String get commonDate => 'Dată';

  @override
  String get commonNoData => 'Nicio tranzacție în acest ciclu';

  @override
  String get wizardWelcomeTitle => 'Bun venit';

  @override
  String get wizardWelcomeSubtitle =>
      'Notează ce intră și ce iese și vezi cât îți rămâne până la următorul salariu.';

  @override
  String get wizardStart => 'Începe configurarea';

  @override
  String get wizardStepIdentityTitle => 'Cum te numești?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Numele și prenumele rămân salvate doar pe dispozitivul tău.';

  @override
  String get wizardFirstName => 'Prenume';

  @override
  String get wizardLastName => 'Nume';

  @override
  String get wizardFirstNameHint => 'ex. Andrei';

  @override
  String get wizardLastNameHint => 'ex. Popescu';

  @override
  String get wizardStepGenderTitle => 'Cum te identifici?';

  @override
  String get wizardStepGenderSubtitle =>
      'Un detaliu rapid pentru a-ți personaliza profilul.';

  @override
  String get wizardStepBirthTitle => 'Când te-ai născut?';

  @override
  String get wizardStepBirthSubtitle =>
      'Data nașterii rămâne privată și salvată doar pe acest dispozitiv.';

  @override
  String get wizardStepPaydayTitle => 'Când vine salariul?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Aplicația numără de la un salariu la altul, nu de la 1 la 31. Așa vezi cât poți cheltui cu adevărat.';

  @override
  String get wizardStepAppearanceTitle => 'Alege aspectul';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Treci oricând între luminos, întunecat și automat.';

  @override
  String get wizardGender => 'Gen';

  @override
  String get wizardGenderMale => 'Bărbat';

  @override
  String get wizardGenderFemale => 'Femeie';

  @override
  String get wizardGenderPreferNot => 'Prefer să nu spun';

  @override
  String get wizardBirthDate => 'Data nașterii';

  @override
  String get wizardBirthDateSelect => 'Alege data';

  @override
  String get wizardEmail => 'E-mail';

  @override
  String get wizardEmailHint => 'nume@exemplu.ro';

  @override
  String get wizardStepIncomeTitle => 'Venituri și salariu';

  @override
  String get wizardStepIncomeSubtitle =>
      'Alege ziua în care ești plătit: de acolo aplicația începe să numere fiecare lună.';

  @override
  String get wizardMainIncomeSource => 'Sursa principală de venit';

  @override
  String get wizardEstimatedIncome => 'Venit lunar estimat';

  @override
  String wizardPaydayHelper(int day) {
    return 'Ciclul tău financiar începe pe $day ale fiecărei luni.';
  }

  @override
  String get wizardCurrency => 'Monedă';

  @override
  String get wizardStepSpendingTitle => 'Pe ce cheltuiești cel mai mult?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Alege cele mai frecvente categorii de cheltuieli: le poți modifica oricând.';

  @override
  String get wizardFinish => 'Intră în Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Salariu';

  @override
  String get incomeSourceFreelance => 'Liber profesionist';

  @override
  String get incomeSourceBusiness => 'Afacere';

  @override
  String get incomeSourcePension => 'Pensie';

  @override
  String get incomeSourceOther => 'Altele';

  @override
  String homeGreeting(String name) {
    return 'Salut, $name';
  }

  @override
  String get homeCycleNet => 'Disponibil';

  @override
  String get homeVsLastMonth => 'față de luna trecută';

  @override
  String get homeNextPaydayLabel => 'Următorul salariu';

  @override
  String commonDaysShort(int days) {
    return '$days z';
  }

  @override
  String get homeQuickAddEvent => 'Eveniment';

  @override
  String get homeTodayAgenda => 'Programul de azi';

  @override
  String get homeNoEventsToday => 'Niciun eveniment programat azi.';

  @override
  String get homeRecentCategories => 'Ultimele categorii folosite';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de tranzacții',
      few: '$count tranzacții',
      one: '1 tranzacție',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Vezi tot';

  @override
  String get homeNoMovements =>
      'Adaugă primul venit sau prima cheltuială ca să începi.';

  @override
  String get financeTitle => 'Finanțe';

  @override
  String get financeViewTitle => 'Vizualizarea Finanțe';

  @override
  String get financeViewColumns => 'Coloane';

  @override
  String get financeViewColumnsSub => 'Venituri și cheltuieli comparate';

  @override
  String get financeViewTrend => 'Evoluție';

  @override
  String get financeViewTrendSub => 'Cât îți rămâne, zi de zi';

  @override
  String get financeViewDays => 'Zile';

  @override
  String get financeViewDaysSub => 'Zilele în care cheltuiești cel mai mult';

  @override
  String get financeViewCompact => 'Esențial';

  @override
  String get financeViewCompactSub => 'Fără grafic, direct la tranzacții';

  @override
  String get financeTrendLeft => 'Îți rămân';

  @override
  String get financeTrendToday => 'Azi';

  @override
  String get financeDaysTitle => 'Cheltuieli zi de zi';

  @override
  String get financeDaysLess => 'Mai puțin';

  @override
  String get financeDaysMore => 'Mai mult';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de zile până la următorul salariu',
      few: '$count zile până la următorul salariu',
      one: '1 zi până la următorul salariu',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Ciclu de salariu';

  @override
  String get financeChartTitle => 'Venituri și cheltuieli pe perioade';

  @override
  String get financeTransactionsTitle => 'Tranzacțiile ciclului';

  @override
  String get financeAddTransaction => 'Tranzacție nouă';

  @override
  String get financeEditTransaction => 'Modifică tranzacția';

  @override
  String get financeNoteHint => 'ex. cumpărături, chirie, salariu...';

  @override
  String get financeAllFilter => 'Toate';

  @override
  String get budgetTitle => 'Grafic';

  @override
  String get budgetTabBoth => 'Ambele';

  @override
  String get budgetTabExpenses => 'Cheltuieli';

  @override
  String get budgetTabIncome => 'Venituri';

  @override
  String get budgetDetailExpenses => 'Detalii cheltuieli';

  @override
  String get budgetDetailIncome => 'Detalii venituri';

  @override
  String get budgetTotalIncome => 'Total venituri';

  @override
  String get budgetTotalExpenses => 'Total cheltuieli';

  @override
  String get budgetSavingsRate => 'Economii';

  @override
  String get budgetManageCategories => 'Gestionează categoriile';

  @override
  String get budgetAddCategory => 'Categorie nouă';

  @override
  String get budgetEditCategory => 'Modifică categoria';

  @override
  String get budgetCategoryName => 'Numele categoriei';

  @override
  String get budgetCategoryColor => 'Culoare';

  @override
  String get budgetCategoryIcon => 'Pictogramă';

  @override
  String get budgetNoExpensesCycle =>
      'Nicio cheltuială înregistrată în acest ciclu.';

  @override
  String get budgetNoIncomeCycle => 'Niciun venit înregistrat în acest ciclu.';

  @override
  String get budgetPageTitle => 'Buget';

  @override
  String get budgetPeriodCycle => 'Ciclu de salariu';

  @override
  String get budgetPeriodMonth => 'Lună';

  @override
  String get budgetOverallTitle => 'Privire de ansamblu asupra bugetului';

  @override
  String get budgetEmptyHint =>
      'Atinge o categorie de mai jos ca să stabilești limita de cheltuieli pe care vrei să o respecți.';

  @override
  String budgetRemainingLabel(String amount) {
    return '$amount rămași';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Buget depășit cu $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Limite pe categorii';

  @override
  String get budgetLimitAmountLabel => 'Limită de cheltuieli';

  @override
  String get budgetRemoveLimit => 'Elimină limita';

  @override
  String get budgetNoLimitSet => 'Fără limită';

  @override
  String get budgetTapToSetLimit => 'Atinge ca să stabilești un buget';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarViewYear => 'An';

  @override
  String get calendarAddEvent => 'Eveniment nou';

  @override
  String get calendarEditEvent => 'Modifică evenimentul';

  @override
  String get calendarEventTitle => 'Titlu';

  @override
  String get calendarEventTitleHint => 'ex. plata chiriei, sală...';

  @override
  String get calendarEventTime => 'Oră';

  @override
  String get calendarPaydayMarker => 'Ziua de salariu';

  @override
  String get calendarEventsForDay => 'Evenimente în această zi';

  @override
  String get calendarMovementsForDay => 'Tranzacții în această zi';

  @override
  String get calendarNoEventsDay => 'Niciun eveniment la această dată.';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionFinance => 'Ciclu și finanțe';

  @override
  String get settingsSectionAppearance => 'Aspect';

  @override
  String get settingsSectionLanguage => 'Limbă';

  @override
  String get settingsSectionPermissions => 'Permisiuni';

  @override
  String get settingsSectionAdvanced => 'Avansat';

  @override
  String get settingsSectionInfo => 'Informații';

  @override
  String get settingsCameraRow => 'Cameră';

  @override
  String get settingsGalleryRow => 'Galerie';

  @override
  String get settingsAuthorRow => 'Autor';

  @override
  String get settingsLicenseRow => 'Licență';

  @override
  String get settingsSectionDebug => 'Instrumente de test (Debug)';

  @override
  String get settingsEditProfile => 'Modifică profilul';

  @override
  String get settingsPaydayRow => 'Ziua de salariu';

  @override
  String get financeChooseCategory => 'Alege o categorie';

  @override
  String get financeShowMore => 'Arată mai mult';

  @override
  String financeSavedInPeriod(String range) {
    return 'Salvat în perioada $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Pe $day ale fiecărei luni';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Venit lunar estimat';

  @override
  String get settingsCurrencyRow => 'Monedă';

  @override
  String get settingsCategoriesRow => 'Gestionează categoriile';

  @override
  String get settingsThemeMode => 'Luminozitate';

  @override
  String get settingsThemeAuto => 'Automat';

  @override
  String get settingsThemeLight => 'Luminos';

  @override
  String get settingsThemeDark => 'Întunecat';

  @override
  String get settingsLanguageRow => 'Limba aplicației';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String get settingsDebugEnabledToast => 'Mod Debug activat';

  @override
  String get settingsDebugDisabledToast => 'Mod Debug dezactivat';

  @override
  String get settingsDebugSeedData => 'Încarcă date de test';

  @override
  String get settingsDebugSeedDataSub =>
      'Adaugă venituri, cheltuieli și evenimente de exemplu în ciclul activ';

  @override
  String get settingsDebugSeedDone => 'Date de test adăugate în ciclul activ';

  @override
  String get settingsDebugClearData => 'Golește tranzacțiile și calendarul';

  @override
  String get settingsDebugClearDataSub =>
      'Elimină toate tranzacțiile și evenimentele salvate';

  @override
  String get settingsDebugClearDone => 'Tranzacții și evenimente șterse';

  @override
  String get settingsDebugResetCategories => 'Resetează categoriile';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Restabilește cele 12 categorii de venituri și 12 de cheltuieli';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Categoriile implicite au fost restabilite';

  @override
  String get settingsRestartWizard => 'Reia configurarea inițială';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigurează profilul, ziua de salariu și preferințele';

  @override
  String get settingsSectionDataSync => 'Sincronizarea datelor';

  @override
  String get settingsSearchHint => 'Caută în setări...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Nicio setare găsită pentru „$query”';
  }

  @override
  String get settingsProServerRow => 'Cont și server personal';

  @override
  String get settingsProServerRowSub =>
      'Conectează serverul tău pentru sincronizare și copii de rezervă';

  @override
  String get settingsProServerSubtitle =>
      'Conectează contul tău la un server personal pentru a sincroniza datele și copiile de rezervă între dispozitive.';

  @override
  String get settingsProServerUrlLabel => 'Adresa serverului';

  @override
  String get settingsProServerTokenLabel => 'Cont / Token';

  @override
  String get settingsProAiRow => 'Cititori de bonuri';

  @override
  String get settingsProAiRowSub =>
      'Cine îți citește bonurile: telefonul sau un AI';

  @override
  String get settingsProAiEyebrow => 'SCANAREA BONURILOR CU AI';

  @override
  String get settingsProAiSheetTitle => 'Cititori de bonuri';

  @override
  String get settingsProAiSubtitle =>
      'Fotografiezi bonul, iar aplicația scrie singură suma, data și magazinul. Alege cine îl citește: poți activa mai mulți.';

  @override
  String get settingsProUnavailableNotice =>
      'Această funcție PRO nu este încă activă: va veni într-o actualizare viitoare.';

  @override
  String get aiConfigureAction => 'Configurează';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Configurează $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Modifică $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Cum obții cheia API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Cheia API este un cod personal: permite aplicației să folosească Gemini cu contul tău. Deschide Google AI Studio, conectează-te cu Google, apasă „Create API key”, copiază codul și lipește-l aici.';

  @override
  String get aiKeyGuideClaude =>
      'Cheia API este un cod personal: permite aplicației să folosească Claude cu contul tău. Deschide Consola Claude, mergi la API Keys, creează o cheie și lipește-o aici. Este contra cost: ai nevoie de credit și fiecare bon costă ceva.';

  @override
  String get aiKeyGuideChatGpt =>
      'Cheia API este un cod personal: permite aplicației să folosească ChatGPT cu contul tău. Deschide OpenAI Platform, mergi la API Keys, creează o cheie și lipește-o aici. Este contra cost: ai nevoie de credit și fiecare bon costă ceva. Abonamentul ChatGPT nu include API-ul.';

  @override
  String get aiGeminiConsentTitle => 'Termeni și confidențialitate';

  @override
  String get aiGeminiConsentDataHeading => 'Datele părăsesc dispozitivul';

  @override
  String get aiGeminiConsentDataBody =>
      '• Când scanezi un bon, fotografia părăsește telefonul și este trimisă direct prin HTTPS la API-ul Google Gemini cu cheia ta API personală.\n• Aplicația nu folosește servere intermediare: datele extrase și cheia ta rămân salvate doar pe dispozitivul tău.\n• Înainte de fotografie, acoperă datele sensibile inutile (de ex. cifrele cardului).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Spațiul Economic European, Elveția și Regatul Unit: conform termenilor Google, fotografiile și datele trimise nu sunt folosite pentru îmbunătățirea produselor sale.\n• Alte țări: cu cota gratuită, Google poate folosi fotografiile și datele pentru a-și îmbunătăți produsele și modelele AI, iar oamenii le pot citi.\n• Limitele și eventualele costuri depind de contul tău Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Acceptă și continuă';

  @override
  String get aiRemoveKeyAction => 'Elimină cheia API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Cheia API $provider a fost salvată';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Cheia API $provider a fost eliminată';
  }

  @override
  String get receiptScanButton => 'Scanează bonul';

  @override
  String get receiptScanButtonSub =>
      'Citește suma, data și magazinul din cameră sau galerie';

  @override
  String get receiptScanAnalyzing => 'Se analizează bonul...';

  @override
  String get receiptScanAnalyzingSub =>
      'Dacă ieși din aplicație, te anunțăm printr-o notificare';

  @override
  String get receiptScanConfirmHint =>
      'Date citite de pe bon: verifică și apasă Salvează.';

  @override
  String get receiptScanMissingAmountHint =>
      'Totalul nu a putut fi citit sigur: introdu suma manual sau fă o fotografie mai clară.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider a refuzat cheia API. Verific-o în Setări → Avansat.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Limita de cereri $provider a fost atinsă. Încearcă mai târziu.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider nu răspunde: verifică conexiunea și încearcă din nou în curând.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Bonul nu poate fi citit. Încearcă o fotografie mai clară.';

  @override
  String get receiptScanNotifTitle => 'Scanarea bonului s-a încheiat';

  @override
  String get receiptScanNotifReadyFallback =>
      'Deschide aplicația ca să confirmi';

  @override
  String get receiptScanNotifError =>
      'Bonul nu a putut fi citit. Deschide aplicația ca să încerci din nou.';

  @override
  String get settingsOcrRowTitle => 'OCR pe dispozitiv';

  @override
  String get settingsOcrRowSubAndroid =>
      'Telefonul citește singur bonul. Este gratuit și poza rămâne aici.';

  @override
  String get settingsOcrRowSubIos =>
      'Telefonul citește singur bonul. Este gratuit și poza rămâne aici.';

  @override
  String get settingsOcrEnhanceTitle => 'Îmbunătățește lizibilitatea imaginii';

  @override
  String get settingsOcrEnhanceSub =>
      'Îndreaptă și luminează poza, ca să se citească mai bine';

  @override
  String get settingsReceiptEngineTitle => 'Cititor implicit';

  @override
  String get receiptScanButtonSubOcr =>
      'Fă o poză: telefonul scrie suma, data și magazinul';

  @override
  String get receiptScanAnalyzingOcr => 'Se citește bonul cu OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Se ocupă telefonul: poza rămâne aici';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Nu s-a găsit text lizibil. Încearcă o fotografie mai clară și bine luminată.';

  @override
  String get settingsSectionCalendar => 'Calendar';

  @override
  String get settingsCalendarSyncRow => 'Calendarele dispozitivului';

  @override
  String get settingsCalendarSyncRowSub =>
      'Vezi aici și evenimentele din Google, iCloud și Outlook';

  @override
  String get settingsCalendarSyncBadge => 'În curând';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Vezi în aplicație evenimentele pe care le ai deja în telefon. Cele create aici apar și în calendarul tău.';

  @override
  String get calendarSyncNativeExplain =>
      'Dai permisiunea o singură dată: nu trebuie să te conectezi din nou la conturi și merge și fără internet.';

  @override
  String get calendarSyncGrantButton => 'Conectează calendarele';

  @override
  String get calendarSyncConnectedToast =>
      'Calendarele dispozitivului sunt conectate';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Evenimente sincronizate de pe dispozitiv: $count';
  }

  @override
  String get calendarSyncToggleTitle => 'Sincronizează calendarele';

  @override
  String get calendarSyncToggleSub =>
      'Afișează evenimentele dispozitivului în Calendar și Acasă';

  @override
  String get calendarSyncVisibleHeading => 'CALENDARE VIZIBILE';

  @override
  String get calendarSyncRefreshAction => 'Reîmprospătează';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Niciun calendar găsit pe acest dispozitiv. Adaugă mai întâi un cont Google, iCloud sau Outlook în setările sistemului.';

  @override
  String get calendarSyncDefaultWriteHeading => 'SALVEAZĂ EVENIMENTELE NOI ÎN';

  @override
  String get settingsNotificationsRow => 'Notificări';

  @override
  String get settingsNotificationsOn => 'Activat';

  @override
  String get settingsNotificationsOff => 'Dezactivat';

  @override
  String get notificationsEyebrow => 'Notificări';

  @override
  String get notificationsTitle => 'Fii la curent cu ciclul tău';

  @override
  String get notificationsSubtitle =>
      'Un anunț în ziua de salariu și când un bon este gata. Nimic altceva.';

  @override
  String get notificationsBenefitPayday =>
      'Anunț în ziua de salariu, când începe un ciclu nou';

  @override
  String get notificationsAllowButton => 'Activează notificările';

  @override
  String get notificationsDisableButton => 'Dezactivează notificările';

  @override
  String get notificationsActiveBadge => 'Notificări activate';

  @override
  String get notificationsLaterButton => 'Nu acum';

  @override
  String get notificationsDontAskAgainButton => 'Nu mai întreba';

  @override
  String get permissionDisableInApp => 'Dezactivează permisiunea';

  @override
  String get permissionOpenSystemSettings => 'Deschide setările dispozitivului';

  @override
  String get settingsUpdatesSection => 'Actualizări';

  @override
  String get settingsUpdatesRow => 'Actualizările aplicației';

  @override
  String get settingsUpdatesRowSub => 'Caută versiuni noi pentru Android';

  @override
  String get settingsUpdatesChannel => 'Canal stabil';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Versiune nouă disponibilă: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Actualizările nu pot fi verificate acum';

  @override
  String get wizardStepPasscodeTitle => 'Protejează cu un cod';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Alege acum un cod de 4 sau 6 cifre sau sari peste și configurează-l mai târziu în Securitate.';

  @override
  String get wizardStepAiTitle => 'Scanează bonurile';

  @override
  String get wizardStepAiSubtitle =>
      'Fotografiază bonul și cheltuiala se completează singură.';

  @override
  String get wizardAiSlide1Title => 'Fotografiezi și gata';

  @override
  String get wizardAiSlide1Body =>
      'Fotografiază un bon sau alege unul din galerie: totalul, data, ora și magazinul se completează singure.';

  @override
  String get wizardAiSlide2Title =>
      'Vrei mai multă precizie? Folosește inteligența artificială';

  @override
  String get wizardAiSlide2Body =>
      'Un serviciu ca Gemini, Claude sau ChatGPT poate citi bonul în locul telefonului. Ai nevoie de o cheie API: un cod personal pe care îl creezi pe site-ul lor și îl lipești aici.';

  @override
  String get wizardAiSlide3Title => 'Control total și confirmare rapidă';

  @override
  String get wizardAiSlide3Body =>
      'Verifici mereu datele înainte de salvare. Poți schimba serviciul sau îl poți opri oricând din Setări → Avansat.';

  @override
  String get wizardReceiptsEyebrow => 'BONURI';

  @override
  String get wizardOcrSlideTitle => 'Totul pe telefon, fără chei';

  @override
  String get wizardOcrSlideBody =>
      'Telefonul recunoaște textul tipărit pe bon și găsește totalul, data și magazinul. Fotografia nu este trimisă nimănui.';

  @override
  String get ocrIntroTitle => 'Cum funcționează OCR';

  @override
  String get ocrIntroBody =>
      'OCR înseamnă recunoaștere optică a caracterelor: telefonul transformă textul dintr-o fotografie în cuvinte și numere pe care aplicația le poate folosi.';

  @override
  String get ocrIntroStep1 => 'Fotografiezi bonul sau alegi unul din galerie.';

  @override
  String get ocrIntroStep2 =>
      'Telefonul citește textul, iar aplicația caută totalul, data și magazinul.';

  @override
  String get ocrIntroStep3 => 'Verifici datele și salvezi cheltuiala.';

  @override
  String get ocrIntroNote =>
      'Este gratuit, iar fotografia este citită pe telefon. La bonurile șterse sau șifonate poate greși: în aceste cazuri AI este de obicei mai precis.';

  @override
  String get ocrIntroActivate => 'Activează OCR';

  @override
  String get ocrIntroEnabled => 'OCR activat';

  @override
  String get ocrIntroDeactivate => 'Dezactivează OCR';

  @override
  String get wizardProvidersActive => 'Cititori activi';

  @override
  String get wizardOcrRowSub => 'Se ocupă telefonul, gratuit';

  @override
  String get securityNotifDetailsRow => 'Arată conținutul notificărilor';

  @override
  String get securityNotifDetailsSub =>
      'Când este dezactivat, suma și magazinul nu apar în notificări';

  @override
  String get securitySectionTitle => 'Securitate';

  @override
  String get securityPasscodeRow => 'Blocare cu cod';

  @override
  String get securityPasscodeActive => 'Cod activat';

  @override
  String get securityPasscodeNotSet => 'Niciun cod setat';

  @override
  String get securitySetPasscode => 'Setează codul';

  @override
  String get securityChangePasscode => 'Schimbă codul';

  @override
  String get securityRemovePasscode => 'Elimină codul';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Creează un cod de $digits cifre';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits cifre';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Introdu codul actual';

  @override
  String get securityVerifyToRemoveTitle => 'Introdu codul ca să îl elimini';

  @override
  String get securityTimeoutRow => 'Cere codul';

  @override
  String get securityTimeoutImmediate => 'Imediat';

  @override
  String get securityTimeout1Min => 'După 1 minut';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'După $minutes minute';
  }

  @override
  String get securityConfirmPinTitle => 'Confirmă codul';

  @override
  String get securityEnterPinTitle => 'Introdu codul';

  @override
  String get securityPinWrong => 'Cod greșit, încearcă din nou';

  @override
  String get securityPinMismatch => 'Codurile nu se potrivesc';

  @override
  String get securityPasscodeSavedToast => 'Cod salvat';

  @override
  String get securityPasscodeRemovedToast => 'Cod eliminat';

  @override
  String get securityBiometricLabel => 'Deblocare biometrică';

  @override
  String get securityFingerprintLabel => 'Amprentă';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Înregistrează mai întâi o amprentă sau o față în setările dispozitivului';

  @override
  String get securityBiometricSub =>
      'Deblochează rapid aplicația cu fața sau amprenta';

  @override
  String get securityBiometricReason =>
      'Autentifică-te ca să deblochezi Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Scutură ca să ascunzi sumele';

  @override
  String get securityShakeToHideSub =>
      'Se uită cineva? Scutură telefonul și sumele dispar. Scutură din nou ca să le vezi.';

  @override
  String get securityHideAmountsRow => 'Ascunde sumele';

  @override
  String get securityHideAmountsSub => 'În locul cifrelor vezi puncte';

  @override
  String get exportRowTitle => 'Exportă datele';

  @override
  String get exportRowSub =>
      'Salvează o copie a tranzacțiilor, de deschis cu Excel';

  @override
  String get importRowTitle => 'Importă date';

  @override
  String get importRowSub =>
      'Adu tranzacțiile din altă aplicație, de la bancă sau din Excel';

  @override
  String get exportSheetTitle => 'Exportă tranzacțiile';

  @override
  String get exportFormatLabel => 'Formatul fișierului';

  @override
  String get exportPeriodLabel => 'Perioada de exportat';

  @override
  String get exportRange30 => 'Ultimele 30 de zile';

  @override
  String get exportRange60 => 'Ultimele 60 de zile';

  @override
  String get exportRange365 => 'Ultimele 365 de zile';

  @override
  String get exportRangeAll => 'Tot';

  @override
  String get exportRangeCustom => 'Personalizat';

  @override
  String get exportDateFrom => 'De la';

  @override
  String get exportDateTo => 'Până la';

  @override
  String exportCountPreview(int count) {
    return 'Tranzacții selectate pentru export: $count';
  }

  @override
  String get exportActionButton => 'Exportă fișierul';

  @override
  String get exportNoTransactions => 'Nicio tranzacție în perioada aleasă.';

  @override
  String exportSuccessMessage(int count) {
    return 'Tranzacții exportate: $count';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Tranzacții importate: $count';
  }

  @override
  String get avatarPickerTitle => 'Fotografie de profil';

  @override
  String get avatarChangePhoto => 'Schimbă fotografia de profil';

  @override
  String get avatarChooseGallery => 'Galerie';

  @override
  String get avatarTakePhoto => 'Fă o fotografie';

  @override
  String get avatarCameraErrorToast =>
      'Camera nu poate fi deschisă pe acest dispozitiv';

  @override
  String get debugLogsTitle => 'Jurnale de sistem';

  @override
  String get debugLogsSub => 'Vezi și exportă jurnalele salvate local';

  @override
  String get debugLogsExportAction => 'Exportă';

  @override
  String get debugLogsClearAction => 'Șterge jurnalele';

  @override
  String get debugLogsExportedToast => 'Fișierul jurnal a fost exportat';

  @override
  String get debugLogsClearedToast => 'Jurnale șterse';

  @override
  String get debugLogsEmpty => 'Niciun jurnal pentru filtrul ales';

  @override
  String get debugDistributionTitle => 'Canal Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simulează APK-ul independent sau versiunea Google Play';

  @override
  String get debugPlayIntro => 'Redă animația de deschidere';

  @override
  String get debugPlayIntroSub =>
      'Reia animația primei porniri fără să atingă datele tale';

  @override
  String get debugTestUpdatePrompt => 'Testează avizul de actualizare';

  @override
  String get debugTestUpdatePromptSub =>
      'Previzualizarea avizului pentru platforma și canalul active';

  @override
  String get updatePromptTitle => 'Actualizare disponibilă';

  @override
  String get updatePromptIosBody =>
      'O versiune nouă Diamond-Aevum este disponibilă. Actualizează aplicația ca să ai cele mai noi funcții și îmbunătățiri.';

  @override
  String get updatePromptPlayStoreBody =>
      'O versiune nouă Diamond-Aevum este disponibilă pe Google Play. Actualizează aplicația din magazin.';

  @override
  String get updatePromptStandaloneBody =>
      'O versiune nouă este disponibilă. O poți descărca și instala direct din aplicație.';

  @override
  String get updateStandaloneDownloadAction => 'Descarcă și actualizează';

  @override
  String get updateInstallNowAction => 'Instalează actualizarea';

  @override
  String get updateStandaloneReadyBody => 'APK descărcat: gata de instalare.';

  @override
  String get updateChangelogTitle => 'Noutăți';

  @override
  String get updateDownloadFailed =>
      'Descărcarea a eșuat. Încearcă mai târziu.';

  @override
  String get updateInstallPermissionToast =>
      'Permite instalarea din această sursă, apoi apasă din nou Instalează.';

  @override
  String get permissionCameraGrantedToast => 'Acces la cameră activat';

  @override
  String get permissionCameraDeniedToast => 'Acces la cameră refuzat';

  @override
  String get permissionGalleryGrantedToast => 'Acces la fotografii activat';

  @override
  String get permissionGalleryDeniedToast => 'Acces la fotografii refuzat';

  @override
  String get avatarResetDefault => 'Implicit';

  @override
  String get avatarTabMesh => 'Degradeuri';

  @override
  String get avatarTabPalettes => 'Palete de culori';

  @override
  String get avatarCropSquareTitle => 'Decupare pătrată 1:1';

  @override
  String get avatarCropSquareHint =>
      'Mărește sau trage în interiorul pătratului: pe profil fotografia va fi rotundă.';

  @override
  String get settingsThemesLightGroup => 'Teme luminoase';

  @override
  String get settingsThemesDarkGroup => 'Teme întunecate';

  @override
  String get settingsThemesShowMore => 'Arată mai mult';

  @override
  String get settingsThemesShowLess => 'Arată mai puțin';

  @override
  String get themeClassicWhite => 'Alb clasic';

  @override
  String get themeClassicDark => 'Întunecat clasic';

  @override
  String get themeLightPorcelain => 'Porțelan';

  @override
  String get themeLightGlacier => 'Ghețar';

  @override
  String get themeLightCashmere => 'Cașmir';

  @override
  String get themeLightRoseQuartz => 'Cuarț roz';

  @override
  String get themeLightBotanical => 'Botanic';

  @override
  String get themeLightBordeaux => 'Fildeș rubiniu';

  @override
  String get themeLightPeachAqua => 'Piersică și salvie';

  @override
  String get themeLightSkyCream => 'Cer crem';

  @override
  String get themeDarkObsidian => 'Ardezie chihlimbar';

  @override
  String get themeDarkNightfall => 'Miezul nopții';

  @override
  String get themeDarkPinewood => 'Pădure de pini';

  @override
  String get themeDarkVelvetPlum => 'Rubin de noapte';

  @override
  String get themeDarkTwilight => 'Lavandă';

  @override
  String get themeDarkMochaGold => 'Șampanie';

  @override
  String get themeDarkCobalt => 'Cobalt';

  @override
  String get themeDarkEmerald => 'Smarald';

  @override
  String get settingsUpdatesAutoCheck => 'Verificare automată';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Când deschizi aplicația, îți spune dacă există o versiune nouă';

  @override
  String get settingsUpdatesCheckNow => 'Caută actualizări';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum este la zi';

  @override
  String get catIncSalary => 'Salariu';

  @override
  String get catIncGifts => 'Cadouri';

  @override
  String get catIncOtherIncome => 'Alte venituri';

  @override
  String get catIncLoan => 'Împrumut';

  @override
  String get catIncParentalLeave => 'Concediu parental';

  @override
  String get catIncInsurance => 'Despăgubire din asigurare';

  @override
  String get catIncRefunds => 'Rambursări';

  @override
  String get catIncSales => 'Vânzări';

  @override
  String get catIncInvestments => 'Investiții';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Chirie încasată';

  @override
  String get catIncOther => 'Altele';

  @override
  String get catExpGroceries => 'Alimente';

  @override
  String get catExpHome => 'Casă';

  @override
  String get catExpLeisure => 'Timp liber';

  @override
  String get catExpHealth => 'Sănătate';

  @override
  String get catExpShopping => 'Cumpărături';

  @override
  String get catExpTransport => 'Transport';

  @override
  String get catExpStudy => 'Studii';

  @override
  String get catExpGifts => 'Cadouri';

  @override
  String get catExpBeauty => 'Frumusețe';

  @override
  String get catExpWork => 'Muncă';

  @override
  String get catExpOther => 'Altele';

  @override
  String get catExpFuel => 'Combustibil';

  @override
  String get settingsSectionPrivacy => 'Confidențialitate';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Politica de confidențialitate';

  @override
  String get privacyRowSub => 'Ce date folosește aplicația și unde ajung';

  @override
  String get legalNotesRowTitle => 'Note legale';

  @override
  String get legalNotesRowSub => 'Bani, bonuri și mărci: ce e bine să știi';

  @override
  String get legalUpdated => 'Ultima actualizare: 1 ianuarie 2027';

  @override
  String get legalStorageTitle => 'Datele tale rămân pe dispozitiv';

  @override
  String get legalStorageBody =>
      'Profilul, tranzacțiile, bugetele, categoriile, evenimentele și preferințele sunt salvate doar pe acest dispozitiv. Dezvoltatorul nu are servere care să le primească, nu le poate vedea și nu le colectează. Codul de acces (sub formă de hash) și cheile tale API sunt păstrate în spațiul securizat al sistemului.';

  @override
  String get legalNetworkTitle => 'Când aplicația se conectează la internet';

  @override
  String get legalNetworkBody =>
      '• Actualizări: aplicația citește un fișier de versiune de pe GitHub și, dacă alegi, descarcă de acolo actualizarea. GitHub primește date tehnice, cum ar fi adresa ta IP.\n• Scanare cu Gemini, Claude sau ChatGPT, doar dacă o activezi: fotografia bonului este trimisă la Google, Anthropic sau OpenAI cu cheia ta API.\n• Model local, doar dacă îl activezi: fotografia este trimisă la adresa introdusă de tine.\n• OCR pe dispozitiv Android: fotografia și textul sunt procesate pe telefon, dar componenta ML Kit de la Google îi trimite date tehnice de utilizare și performanță. Pe iPhone, recunoașterea folosește Apple Vision pe dispozitiv.\n• Utilizatori activi, doar dacă accepți: o dată pe zi, aplicația comunică site-ului dezvoltatorului că a fost deschisă și, prima dată, că este o instalare nouă. Nu trimite identificatori și nici conținutul tău: site-ul salvează doar numărul total de deschideri din fiecare zi. Ca la orice conexiune, Cloudflare, care găzduiește site-ul, primește adresa IP; dezvoltatorul nu o salvează.\n• Feedback, doar când apeși Trimite: același site primește mesajul, emailul dacă îl scrii, limba, versiunea aplicației și sistemul.';

  @override
  String get legalPermissionsTitle => 'Permisiuni';

  @override
  String get legalPermissionsBody =>
      'Camera, fotografiile, calendarul, notificările și biometria sunt opționale și folosite doar pentru funcțiile respective. Aplicația nu primește niciodată datele amprentei sau ale feței tale. Poți retrage permisiunile oricând din setările sistemului.';

  @override
  String get legalRightsTitle => 'Tu controlezi datele';

  @override
  String get legalRightsBody =>
      'Poți modifica datele în aplicație, poți exporta tranzacțiile în CSV sau Excel și poți șterge totul din Setări → Zonă periculoasă → Șterge toate datele. Pentru datele tratate de Google, Anthropic, OpenAI sau GitHub se aplică politicile lor.';

  @override
  String get legalFinanceTitle => 'Nu oferim consultanță financiară';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum este un instrument de evidență personală. Nu oferă consultanță financiară, fiscală, contabilă sau de investiții, nu se conectează la conturi bancare și nu mută bani.';

  @override
  String get legalReceiptsTitle => 'Bonuri și citire automată';

  @override
  String get legalReceiptsBody =>
      'Valorile citite de AI sau OCR pot fi greșite: verifică-le mereu înainte de salvare. Scanarea nu înlocuiește documentul original: păstrează-l când îți trebuie pentru garanții, deduceri sau obligații fiscale.';

  @override
  String get legalTrademarksTitle => 'Mărci';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple și celelalte nume și sigle aparțin proprietarilor lor. Diamond-Aevum este un proiect independent, neafiliat și neaprobat de aceștia.';

  @override
  String get legalContactTitle => 'Contact';

  @override
  String get legalContactBody =>
      'Pentru întrebări, folosește Trimite feedback din Setări → Feedback: mesajul ajunge în privat la dezvoltator. Poți deschide și o sesizare pe GitHub, dar acolo este publică: nu include date personale.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Deschide proiectul pe GitHub';

  @override
  String get licensesRowTitle => 'Licențe open source';

  @override
  String get licensesRowSub => 'Fontul Inter, Flutter și biblioteci';

  @override
  String get settingsSectionDanger => 'Zonă periculoasă';

  @override
  String get eraseRowTitle => 'Șterge toate datele';

  @override
  String get eraseRowSub => 'Șterge tot și ia-o de la capăt';

  @override
  String get eraseConfirmTitle => 'Ștergi toate datele?';

  @override
  String get eraseConfirmBody =>
      'Profilul, tranzacțiile, bugetele, categoriile, evenimentele aplicației, fotografia, codul, cheile API, preferințele și jurnalele vor fi șterse de pe acest dispozitiv.\n\nFișierele exportate și evenimentele din calendarele telefonului vor rămâne. Dacă vrei o copie, exportă mai întâi datele.';

  @override
  String get eraseVerifyTitle => 'Introdu codul ca să ștergi datele';

  @override
  String get eraseFinalTitle => 'Această acțiune este ireversibilă';

  @override
  String get eraseFinalBody =>
      'Datele nu vor putea fi recuperate. Vrei să le ștergi definitiv?';

  @override
  String get eraseFinalAction => 'Șterge tot';

  @override
  String get currencyCommonHeading => 'CELE MAI FOLOSITE';

  @override
  String get currencyAllHeading => 'TOATE MONEDELE';

  @override
  String get currencySearchHint => 'Caută moneda sau țara';

  @override
  String get currencySearchEmpty => 'Nicio monedă găsită.';

  @override
  String get currencyNoConversionNote =>
      'Sumele deja salvate nu sunt convertite.';

  @override
  String get calendarTypeEvent => 'Eveniment';

  @override
  String get calendarTypeChecklist => 'Listă';

  @override
  String get calendarTypeEventSub =>
      'Salvat în calendarul telefonului, cu alertă.';

  @override
  String get calendarTypeChecklistSub =>
      'Rămâne doar în această aplicație și se poate bifa. Nu trimite alerte.';

  @override
  String get calendarReminderRow => 'Alertă';

  @override
  String get calendarReminderNone => 'Niciuna';

  @override
  String get calendarReminderAtTime => 'La ora evenimentului';

  @override
  String calendarReminderMinutesBefore(int count) {
    return 'Cu $count min înainte';
  }

  @override
  String get calendarReminderHourBefore => 'Cu 1 oră înainte';

  @override
  String get calendarReminderDayBefore => 'Cu 1 zi înainte';

  @override
  String get calendarReminderDayBeforeAt9 => 'Cu o zi înainte, la 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Salvat în calendarul $name';
  }

  @override
  String get calendarErrorPermission =>
      'Pentru a salva evenimentul pe telefon e nevoie de acces la calendar. Permite-l sau alege Listă.';

  @override
  String get calendarErrorSave =>
      'Calendarul telefonului nu a acceptat modificarea. Încearcă din nou sau fă-o din aplicația de calendar.';

  @override
  String get betaDialogTitle => 'Versiune beta';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum este încă în dezvoltare: unele lucruri se pot schimba sau pot să nu funcționeze perfect. Pentru siguranță, exportă din când în când datele din Setări.';

  @override
  String get aiKeyCheckingTitle => 'Se testează cheia…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Trimit o mică cerere de test la $provider.';
  }

  @override
  String get aiKeyWorkingTitle => 'Cheia funcționează';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider a răspuns. Acum poți scana bonuri.';
  }

  @override
  String get aiKeyQuotaTitle => 'Cheie validă, limită atinsă';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company recunoaște cheia, dar cererile disponibile s-au terminat deocamdată. A fost salvată: încearcă mai târziu.';
  }

  @override
  String get aiKeyRejectedTitle => 'Cheia nu funcționează';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company a refuzat-o, deci nu a fost salvată. Verifică dacă ai copiat-o în întregime.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Cheia nu poate fi verificată';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider nu a răspuns. Verifică conexiunea și încearcă din nou.';
  }

  @override
  String get aiKeyFixAction => 'Corectează cheia';

  @override
  String get aiKeyRetryAction => 'Încearcă din nou';

  @override
  String get aiKeySaveAnywayAction => 'Salvează fără verificare';

  @override
  String get checklistNewTitle => 'Listă nouă';

  @override
  String get checklistEditTitle => 'Modifică lista';

  @override
  String get checklistTitleHint => 'Ex. cumpărături, facturi de plătit...';

  @override
  String get checklistItemsLabel => 'Elemente';

  @override
  String checklistItemHint(int number) {
    return 'Element $number';
  }

  @override
  String get checklistAddItem => 'Adaugă un element';

  @override
  String get paydayReminderRow => 'Alertă de salariu';

  @override
  String get paydayReminderRowSub => 'Pe la 9:00 în ziua de salariu';

  @override
  String get paydayReminderTitle => 'Azi este ziua de salariu';

  @override
  String get paydayReminderBody =>
      'Începe o perioadă nouă. Când vine salariul, înregistrează venitul.';

  @override
  String get notificationsBenefitReceipt => 'Alertă când un bon a fost citit';

  @override
  String get paydaySnoozeAction => 'Amintește-mi diseară';

  @override
  String get paydaySnoozedLabel => 'Îți amintesc diseară, pe la 20:00.';

  @override
  String get paydayCardAdd => 'Înregistrează venitul';

  @override
  String get paydayEveningTitle => 'A venit salariul?';

  @override
  String get paydayEveningBody => 'Dacă a venit, înregistrează venitul.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Când scanezi un bon, fotografia părăsește telefonul și este trimisă direct prin HTTPS la API-ul Anthropic cu cheia ta API personală.\n• Aplicația nu folosește servere intermediare: datele extrase și cheia ta rămân salvate doar pe dispozitivul tău.\n• Înainte de fotografie, acoperă datele sensibile inutile (de ex. cifrele cardului).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Cum folosește $company fotografiile';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Conform termenilor comerciali Anthropic, datele trimise prin API nu sunt folosite pentru antrenarea modelelor, decât cu acordul tău.\n• Anthropic le păstrează de obicei 30 de zile și mai mult doar în cazuri speciale, precum obligații legale sau abuzuri.\n• Serviciul este cu plată: costurile se percep din contul tău Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Când scanezi un bon, fotografia părăsește telefonul și este trimisă direct prin HTTPS la API-ul OpenAI cu cheia ta API personală.\n• Aplicația nu folosește servere intermediare: datele extrase și cheia ta rămân salvate doar pe dispozitivul tău.\n• Înainte de fotografie, acoperă datele sensibile inutile (de ex. cifrele cardului).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Conform termenilor comerciali OpenAI, datele trimise prin API nu sunt folosite pentru antrenarea modelelor, decât cu acordul tău.\n• OpenAI le păstrează de obicei 30 de zile și mai mult doar în cazuri speciale, precum obligații legale sau abuzuri.\n• Serviciul este cu plată: costurile se percep din contul tău OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Citește termenii $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Am cel puțin 18 ani, accept termenii $company și înțeleg că fotografiile bonurilor sunt trimise de pe dispozitivul meu la $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Activează $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Cheie validă, fără credit';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company recunoaște cheia, dar contul tău nu are credit. A fost salvată: adaugă credit ca să scanezi.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Creditul contului tău $company s-a terminat. Adaugă credit sau alege alt cititor.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Modelul nu mai este disponibil pe server sau nu citește imagini. Verifică-l în Setări → Avansat.';

  @override
  String get localModelName => 'Model local';

  @override
  String get localModelShort => 'Local';

  @override
  String get localModelRowSub =>
      'Pentru experți: un AI instalat pe calculatorul tău';

  @override
  String get localModelIntro =>
      'Folosește un model care rulează pe calculatorul, serverul sau telefonul tău. Fotografia ajunge doar la adresa introdusă aici.';

  @override
  String get localModelHelp =>
      'Funcționează cu Ollama, LM Studio, llama.cpp și alte programe compatibile cu API-ul OpenAI. Modelul trebuie să poată citi imagini. Telefonul și calculatorul trebuie să fie în aceeași rețea, iar programul trebuie să accepte conexiuni din rețea (în Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Adresa serverului';

  @override
  String get localModelKeyLabel => 'Cheie API (opțional)';

  @override
  String get localModelModelLabel => 'Model';

  @override
  String get localModelModelHint => 'Numele modelului';

  @override
  String get localModelFindAction => 'Caută modele';

  @override
  String get localModelNoneFound =>
      'Serverul răspunde, dar nu are modele. Descarcă unul sau scrie numele.';

  @override
  String get localModelAddressInvalid =>
      'Adresă nevalidă. Exemplu: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'În afara rețelei de acasă e nevoie de o adresă https, altfel fotografiile ar circula neprotejate.';

  @override
  String get localModelCheckingTitle => 'Se testează modelul…';

  @override
  String get localModelCheckingBody =>
      'Prima pornire poate dura câteva minute.';

  @override
  String get localModelWorkingTitle => 'Modelul funcționează';

  @override
  String get localModelFailedTitle => 'Modelul nu răspunde corect';

  @override
  String get localModelUnreachableTitle => 'Serverul nu poate fi accesat';

  @override
  String get localModelUnreachableBody =>
      'Verifică dacă programul e pornit, dacă adresa e corectă și dacă telefonul e în aceeași rețea.';

  @override
  String get localModelKeyRejected => 'Serverul a refuzat cheia API.';

  @override
  String get localModelMissing =>
      'Serverul nu cunoaște acest model. Verifică numele sau adresa.';

  @override
  String get localModelNoVision =>
      'Acest model nu citește imagini. Alege unul care poate.';

  @override
  String get localModelIncompatible =>
      'Serverul a răspuns într-un mod pe care aplicația nu îl înțelege.';

  @override
  String get localModelFixAction => 'Modifică datele';

  @override
  String get localModelRemoveAction => 'Elimină modelul';

  @override
  String get localModelSavedToast => 'Modelul local a fost salvat';

  @override
  String get localModelRemovedToast => 'Modelul local a fost eliminat';

  @override
  String get importTitle => 'Importă tranzacții';

  @override
  String get importReading => 'Se citește fișierul…';

  @override
  String get importSaving => 'Se salvează tranzacțiile…';

  @override
  String importFoundTitle(int count) {
    return 'Tranzacții de importat: $count';
  }

  @override
  String get importNothingTitle => 'Nimic nou de importat';

  @override
  String importPeriod(String start, String end) {
    return 'De la $start până la $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Venituri ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Cheltuieli ($count)';
  }

  @override
  String get importSkippedTitle => 'Rânduri omise';

  @override
  String get importSkippedDuplicates => 'Deja în aplicație';

  @override
  String get importSkippedTransfers => 'Transferuri între conturile tale';

  @override
  String get importSkippedUnfinished => 'În așteptare, anulate sau refuzate';

  @override
  String get importSkippedUnreadable => 'Fără dată sau sumă validă';

  @override
  String get importForeignTitle => 'Include sumele în alte monede';

  @override
  String importForeignSub(int count, String currencies) {
    return 'Tranzacții în $currencies: $count. Numărul rămâne același, fără conversie.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Creează categoriile lipsă ($count)';
  }

  @override
  String get importMonthFirst => 'Luna vine înaintea zilei';

  @override
  String get importMonthFirstSub =>
      'Datele din fișier se pot citi în două feluri: verifică perioada de mai sus.';

  @override
  String get importColumnsTitle => 'Coloanele fișierului';

  @override
  String get importColumnsHint =>
      'Dacă ceva nu e corect, atinge un rând și alege coloana potrivită.';

  @override
  String get importColumnsNeeded =>
      'Nu recunosc toate coloanele. Indică cel puțin data și suma.';

  @override
  String get importColumnNone => 'Niciuna';

  @override
  String importColumnNumber(int number) {
    return 'Coloana $number';
  }

  @override
  String get importFieldDate => 'Dată';

  @override
  String get importFieldAmount => 'Sumă';

  @override
  String get importFieldIncome => 'Suma veniturilor';

  @override
  String get importFieldExpense => 'Suma cheltuielilor';

  @override
  String get importFieldType => 'Venit sau cheltuială';

  @override
  String get importFieldCategory => 'Categorie';

  @override
  String get importFieldNote => 'Notă';

  @override
  String get importFieldCurrency => 'Monedă';

  @override
  String get importAction => 'Importă';

  @override
  String get importDoneTitle => 'Import finalizat';

  @override
  String get importErrorTitle => 'Fișierul nu poate fi citit';

  @override
  String get importErrorOldExcel =>
      'Este un fișier Excel vechi (.xls) sau este protejat cu parolă. Deschide-l cu Excel, Google Sheets sau LibreOffice, salvează-l ca .xlsx sau CSV și încearcă din nou.';

  @override
  String get importErrorEmpty => 'Fișierul este gol sau depășește 20 MB.';

  @override
  String get importErrorUnreadable =>
      'Conținutul nu este un tabel pe care aplicația îl cunoaște. E nevoie de un fișier CSV, Excel (.xlsx) sau OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Trimite feedback';

  @override
  String get feedbackRowSub => 'Raportează o problemă sau propune o funcție';

  @override
  String get languageSearchHint => 'Caută o limbă';

  @override
  String get languageSearchEmpty => 'Nicio limbă găsită.';

  @override
  String get amountsHiddenToast => 'Date ascunse';

  @override
  String get amountsShownToast => 'Date vizibile';

  @override
  String get helpRowTitle => 'Cum funcționează aplicația';

  @override
  String get helpRowSub => 'Lucrurile principale, în cuvinte simple';

  @override
  String get helpCycleTitle => 'De la un salariu la altul';

  @override
  String get helpCycleBody =>
      'Alege ziua în care ești plătit. Dacă e 27, pentru aplicație luna merge din 27 până în 26. Suma mare din Acasă este ce îți rămâne: veniturile minus cheltuielile.';

  @override
  String get helpMoneyTitle => 'Venituri și cheltuieli';

  @override
  String get helpMoneyBody =>
      'În Finanțe apasă Adaugă și scrie cât ai cheltuit sau ai primit. În Grafic vezi unde se duc banii și poți pune o limită de cheltuieli pentru fiecare categorie.';

  @override
  String get helpReceiptsTitle => 'Bonuri';

  @override
  String get helpReceiptsBody =>
      'Fotografiază un bon, iar aplicația încearcă să scrie singură suma, data și magazinul. Poate greși: verifică mereu înainte de salvare.';

  @override
  String get helpCalendarTitle => 'Evenimente și liste';

  @override
  String get helpCalendarBody =>
      'În Calendar vezi cât ai cheltuit în fiecare zi, îți notezi evenimentele și faci liste de bifat.';

  @override
  String get helpDataTitle => 'Unde sunt datele tale';

  @override
  String get helpDataBody =>
      'Doar pe acest telefon, fără cont. Dacă pierzi telefonul sau ștergi aplicația, pierzi și datele: salvează din când în când o copie cu Exportă datele.';

  @override
  String get usageRowTitle => 'Numărarea utilizatorilor activi';

  @override
  String get usageRowSub =>
      'Numără cine folosește aplicația, fără nume sau sume';

  @override
  String get usageStepTitle =>
      'Te putem număra printre cei care folosesc aplicația?';

  @override
  String get usageStepSubtitle =>
      'Ne ajută doar să știm câți oameni folosesc Diamond-Aevum. Nimic altceva.';

  @override
  String get usageSentTitle => 'Ce se trimite, o dată pe zi';

  @override
  String get usageSentBody =>
      'Doar că aplicația a fost deschisă și, prima dată, că este o instalare nouă.';

  @override
  String get usageNotSentTitle => 'Ce nu se trimite';

  @override
  String get usageNotSentBody =>
      'Numele, emailul, sumele, tranzacțiile, evenimentele și ce faci în aplicație.';

  @override
  String get usageChangeNote =>
      'Te poți răzgândi oricând din Setări → Confidențialitate.';

  @override
  String get usageAccept => 'Da, numărați-mă';

  @override
  String get usageDecline => 'Nu, mulțumesc';

  @override
  String get feedbackIntro => 'Mesajul ajunge în privat la dezvoltator.';

  @override
  String get feedbackMessageLabel => 'Mesaj';

  @override
  String get feedbackMessageHint => 'Ce nu merge sau ce ți-ai dori?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Doar dacă vrei un răspuns';

  @override
  String feedbackAttached(String details) {
    return 'Odată cu mesajul se trimit și limba, versiunea aplicației și sistemul: $details.';
  }

  @override
  String get feedbackSend => 'Trimite';

  @override
  String get feedbackSentTitle => 'Mulțumim!';

  @override
  String get feedbackSentBody => 'Mesajul a ajuns.';

  @override
  String get feedbackErrorEmail => 'Verifică emailul: pare scris greșit.';

  @override
  String get feedbackErrorTooMany =>
      'Prea multe mesaje în scurt timp. Încearcă din nou peste câteva minute.';

  @override
  String get feedbackErrorFailed =>
      'Nu s-a putut trimite. Textul este încă aici: verifică conexiunea și încearcă din nou.';

  @override
  String get recurringTitle => 'Plăți recurente';

  @override
  String get recurringIntro =>
      'Chirie, abonamente, facturi: scrie-le o singură dată și, în ziua potrivită, aplicația le adaugă singură la tranzacții. Nu se mută bani, doar conturile tale rămân la zi.';

  @override
  String get recurringNoteHint => 'De ex. Chirie';

  @override
  String get recurringEveryLabel => 'Se repetă';

  @override
  String get repeatWeek => 'În fiecare săptămână';

  @override
  String get repeatMonth => 'În fiecare lună';

  @override
  String get repeatTwoMonths => 'La 2 luni';

  @override
  String get repeatThreeMonths => 'La 3 luni';

  @override
  String get repeatYear => 'În fiecare an';

  @override
  String get recurringNextLabel => 'Data următoare';

  @override
  String get recurringDeleteNote => 'Tranzacțiile deja adăugate rămân.';

  @override
  String recurringUpcoming(String amount) {
    return 'De plătit înainte de salariu: $amount';
  }

  @override
  String get widgetDescription => 'Cât îți rămâne până la următorul salariu';

  @override
  String get widgetStale => 'Deschide aplicația pentru actualizare';

  @override
  String get securityWidgetRow => 'Arată sumele în widget';

  @override
  String get securityWidgetSub =>
      'Dacă este oprit, widgetul arată puncte: poate fi citit fără cod';

  @override
  String get helpRecurringTitle => 'Plăți recurente';

  @override
  String get helpRecurringBody =>
      'În Finanțe deschide Plăți recurente și scrie ce plătești mereu la fel, de exemplu chiria. În ziua potrivită aplicația o adaugă singură.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Ține apăsat pe ecranul principal al telefonului, alege Widgeturi și caută Diamond Aevum: vezi cât îți rămâne fără să deschizi aplicația.';

  @override
  String widgetPayday(String days) {
    return '$days până la salariu';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'De plătit $amount';
  }

  @override
  String get emailRowSub => 'Sau scrie un email';

  @override
  String get emailCopiedToast => 'Adresa de email a fost copiată';
}
