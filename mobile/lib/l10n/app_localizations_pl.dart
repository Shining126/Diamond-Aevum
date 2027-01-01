// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finanse';

  @override
  String get navBudget => 'Wykres';

  @override
  String get navHome => 'Start';

  @override
  String get navCalendar => 'Kalendarz';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get commonEdit => 'Edytuj';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get commonContinue => 'Dalej';

  @override
  String get commonBack => 'Wstecz';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Opcjonalnie';

  @override
  String get commonIncome => 'Przychody';

  @override
  String get commonExpense => 'Wydatki';

  @override
  String get commonIncomeSingle => 'Przychód';

  @override
  String get commonExpenseSingle => 'Wydatek';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Kategoria';

  @override
  String get commonCategories => 'Kategorie';

  @override
  String get commonNote => 'Notatka';

  @override
  String get commonDate => 'Data';

  @override
  String get commonNoData => 'Brak transakcji w tym cyklu';

  @override
  String get wizardWelcomeTitle => 'Witaj';

  @override
  String get wizardWelcomeSubtitle =>
      'Zapisuj, co wpływa i co wychodzi, i sprawdzaj, ile zostaje do następnej wypłaty.';

  @override
  String get wizardStart => 'Rozpocznij konfigurację';

  @override
  String get wizardStepIdentityTitle => 'Jak masz na imię?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Imię i nazwisko są zapisane tylko na Twoim urządzeniu.';

  @override
  String get wizardFirstName => 'Imię';

  @override
  String get wizardLastName => 'Nazwisko';

  @override
  String get wizardFirstNameHint => 'np. Alex';

  @override
  String get wizardLastNameHint => 'np. Nowak';

  @override
  String get wizardStepGenderTitle => 'Jaka jest Twoja płeć?';

  @override
  String get wizardStepGenderSubtitle =>
      'Drobny szczegół, który pomoże dopasować profil.';

  @override
  String get wizardStepBirthTitle => 'Kiedy masz urodziny?';

  @override
  String get wizardStepBirthSubtitle =>
      'Data urodzenia pozostaje prywatna i jest zapisana tylko na tym urządzeniu.';

  @override
  String get wizardStepPaydayTitle => 'Kiedy przychodzi wypłata?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Aplikacja liczy od wypłaty do wypłaty, a nie od 1. do 31. Dzięki temu widzisz, ile naprawdę możesz wydać.';

  @override
  String get wizardStepAppearanceTitle => 'Wybierz wygląd';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Przełączaj między jasnym, ciemnym i automatycznym w dowolnej chwili.';

  @override
  String get wizardGender => 'Płeć';

  @override
  String get wizardGenderMale => 'Mężczyzna';

  @override
  String get wizardGenderFemale => 'Kobieta';

  @override
  String get wizardGenderPreferNot => 'Wolę nie podawać';

  @override
  String get wizardBirthDate => 'Data urodzenia';

  @override
  String get wizardBirthDateSelect => 'Wybierz datę';

  @override
  String get wizardEmail => 'E-mail';

  @override
  String get wizardEmailHint => 'imie@przyklad.pl';

  @override
  String get wizardStepIncomeTitle => 'Przychody i wypłata';

  @override
  String get wizardStepIncomeSubtitle =>
      'Wybierz dzień, w którym dostajesz wypłatę: od niego aplikacja zaczyna liczyć każdy miesiąc.';

  @override
  String get wizardMainIncomeSource => 'Główne źródło dochodu';

  @override
  String get wizardEstimatedIncome => 'Szacowany dochód miesięczny';

  @override
  String wizardPaydayHelper(int day) {
    return 'Twój cykl finansowy zaczyna się $day. dnia każdego miesiąca.';
  }

  @override
  String get wizardCurrency => 'Waluta';

  @override
  String get wizardStepSpendingTitle => 'Na co wydajesz najwięcej?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Wybierz najczęstsze kategorie wydatków: możesz je zmienić w każdej chwili.';

  @override
  String get wizardFinish => 'Wejdź do Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Wypłata';

  @override
  String get incomeSourceFreelance => 'Freelance';

  @override
  String get incomeSourceBusiness => 'Firma';

  @override
  String get incomeSourcePension => 'Emerytura';

  @override
  String get incomeSourceOther => 'Inne';

  @override
  String homeGreeting(String name) {
    return 'Cześć, $name';
  }

  @override
  String get homeCycleNet => 'Dostępne';

  @override
  String get homeVsLastMonth => 'w porównaniu z zeszłym miesiącem';

  @override
  String get homeNextPaydayLabel => 'Następna wypłata';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddEvent => 'Wydarzenie';

  @override
  String get homeTodayAgenda => 'Plan na dziś';

  @override
  String get homeNoEventsToday => 'Brak wydarzeń na dziś.';

  @override
  String get homeRecentCategories => 'Ostatnio używane kategorie';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcji',
      many: '$count transakcji',
      few: '$count transakcje',
      one: '1 transakcja',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Zobacz wszystko';

  @override
  String get homeNoMovements =>
      'Dodaj pierwszy przychód lub wydatek, aby zacząć.';

  @override
  String get financeTitle => 'Finanse';

  @override
  String get financeViewTitle => 'Widok Finansów';

  @override
  String get financeViewColumns => 'Kolumny';

  @override
  String get financeViewColumnsSub => 'Porównanie przychodów i wydatków';

  @override
  String get financeViewTrend => 'Przebieg';

  @override
  String get financeViewTrendSub => 'Ile Ci zostaje, dzień po dniu';

  @override
  String get financeViewDays => 'Dni';

  @override
  String get financeViewDaysSub => 'W które dni wydajesz najwięcej';

  @override
  String get financeViewCompact => 'Kompaktowy';

  @override
  String get financeViewCompactSub => 'Bez wykresu, od razu transakcje';

  @override
  String get financeTrendLeft => 'Zostało Ci';

  @override
  String get financeTrendToday => 'Dziś';

  @override
  String get financeDaysTitle => 'Wydatki dzień po dniu';

  @override
  String get financeDaysLess => 'Mniej';

  @override
  String get financeDaysMore => 'Więcej';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia do następnej wypłaty',
      many: '$count dni do następnej wypłaty',
      few: '$count dni do następnej wypłaty',
      one: '1 dzień do następnej wypłaty',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Cykl wypłaty';

  @override
  String get financeChartTitle => 'Przychody i wydatki według okresów';

  @override
  String get financeTransactionsTitle => 'Transakcje cyklu';

  @override
  String get financeAddTransaction => 'Nowa transakcja';

  @override
  String get financeEditTransaction => 'Edytuj transakcję';

  @override
  String get financeNoteHint => 'np. zakupy, czynsz, wypłata...';

  @override
  String get financeAllFilter => 'Wszystkie';

  @override
  String get budgetTitle => 'Wykres';

  @override
  String get budgetTabBoth => 'Oba';

  @override
  String get budgetTabExpenses => 'Wydatki';

  @override
  String get budgetTabIncome => 'Przychody';

  @override
  String get budgetDetailExpenses => 'Szczegóły wydatków';

  @override
  String get budgetDetailIncome => 'Szczegóły przychodów';

  @override
  String get budgetTotalIncome => 'Suma przychodów';

  @override
  String get budgetTotalExpenses => 'Suma wydatków';

  @override
  String get budgetSavingsRate => 'Oszczędności';

  @override
  String get budgetManageCategories => 'Zarządzaj kategoriami';

  @override
  String get budgetAddCategory => 'Nowa kategoria';

  @override
  String get budgetEditCategory => 'Edytuj kategorię';

  @override
  String get budgetCategoryName => 'Nazwa kategorii';

  @override
  String get budgetCategoryColor => 'Kolor';

  @override
  String get budgetCategoryIcon => 'Ikona';

  @override
  String get budgetNoExpensesCycle => 'Brak wydatków w tym cyklu.';

  @override
  String get budgetNoIncomeCycle => 'Brak przychodów w tym cyklu.';

  @override
  String get budgetPageTitle => 'Budżet';

  @override
  String get budgetPeriodCycle => 'Cykl wypłaty';

  @override
  String get budgetPeriodMonth => 'Miesiąc';

  @override
  String get budgetOverallTitle => 'Przegląd budżetu';

  @override
  String get budgetEmptyHint =>
      'Dotknij kategorii poniżej, aby ustawić limit wydatków, którego chcesz się trzymać.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Pozostało $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Budżet przekroczony o $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Limity kategorii';

  @override
  String get budgetLimitAmountLabel => 'Limit wydatków';

  @override
  String get budgetRemoveLimit => 'Usuń limit';

  @override
  String get budgetNoLimitSet => 'Bez limitu';

  @override
  String get budgetTapToSetLimit => 'Dotknij, aby ustawić budżet';

  @override
  String get calendarTitle => 'Kalendarz';

  @override
  String get calendarViewYear => 'Rok';

  @override
  String get calendarAddEvent => 'Nowe wydarzenie';

  @override
  String get calendarEditEvent => 'Edytuj wydarzenie';

  @override
  String get calendarEventTitle => 'Tytuł';

  @override
  String get calendarEventTitleHint => 'np. opłata czynszu, siłownia...';

  @override
  String get calendarEventTime => 'Godzina';

  @override
  String get calendarPaydayMarker => 'Dzień wypłaty';

  @override
  String get calendarEventsForDay => 'Wydarzenia tego dnia';

  @override
  String get calendarMovementsForDay => 'Transakcje tego dnia';

  @override
  String get calendarNoEventsDay => 'Brak wydarzeń w tym dniu.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionFinance => 'Cykl i finanse';

  @override
  String get settingsSectionAppearance => 'Wygląd';

  @override
  String get settingsSectionLanguage => 'Język';

  @override
  String get settingsSectionPermissions => 'Uprawnienia';

  @override
  String get settingsSectionAdvanced => 'Zaawansowane';

  @override
  String get settingsSectionInfo => 'Informacje';

  @override
  String get settingsCameraRow => 'Aparat';

  @override
  String get settingsGalleryRow => 'Galeria';

  @override
  String get settingsAuthorRow => 'Autor';

  @override
  String get settingsLicenseRow => 'Licencja';

  @override
  String get settingsSectionDebug => 'Narzędzia testowe (Debug)';

  @override
  String get settingsEditProfile => 'Edytuj profil';

  @override
  String get settingsPaydayRow => 'Dzień wypłaty';

  @override
  String get financeChooseCategory => 'Wybierz kategorię';

  @override
  String get financeShowMore => 'Pokaż więcej';

  @override
  String financeSavedInPeriod(String range) {
    return 'Zapisano w okresie $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return '$day. dnia każdego miesiąca';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Szacowany dochód miesięczny';

  @override
  String get settingsCurrencyRow => 'Waluta';

  @override
  String get settingsCategoriesRow => 'Zarządzaj kategoriami';

  @override
  String get settingsThemeMode => 'Jasność';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsLanguageRow => 'Język aplikacji';

  @override
  String get settingsLanguageSystem => 'Systemowy';

  @override
  String get settingsDebugEnabledToast => 'Tryb Debug włączony';

  @override
  String get settingsDebugDisabledToast => 'Tryb Debug wyłączony';

  @override
  String get settingsDebugSeedData => 'Wczytaj dane testowe';

  @override
  String get settingsDebugSeedDataSub =>
      'Dodaje przykładowe przychody, wydatki i wydarzenia do bieżącego cyklu';

  @override
  String get settingsDebugSeedDone => 'Dane testowe dodane do bieżącego cyklu';

  @override
  String get settingsDebugClearData => 'Wyczyść transakcje i kalendarz';

  @override
  String get settingsDebugClearDataSub =>
      'Usuwa wszystkie zapisane transakcje i wydarzenia';

  @override
  String get settingsDebugClearDone => 'Transakcje i wydarzenia usunięte';

  @override
  String get settingsDebugResetCategories => 'Przywróć domyślne kategorie';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Przywraca 12 kategorii przychodów i 12 wydatków';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Domyślne kategorie przywrócone';

  @override
  String get settingsRestartWizard => 'Powtórz konfigurację początkową';

  @override
  String get settingsRestartWizardSub =>
      'Ustaw ponownie profil, dzień wypłaty i preferencje';

  @override
  String get settingsSectionDataSync => 'Synchronizacja danych';

  @override
  String get settingsSearchHint => 'Szukaj w ustawieniach...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Nie znaleziono ustawień dla „$query”';
  }

  @override
  String get settingsProServerRow => 'Konto i własny serwer';

  @override
  String get settingsProServerRowSub =>
      'Połącz swój serwer do synchronizacji i kopii zapasowych';

  @override
  String get settingsProServerSubtitle =>
      'Połącz konto z własnym serwerem, aby synchronizować dane i kopie zapasowe między urządzeniami.';

  @override
  String get settingsProServerUrlLabel => 'Adres serwera';

  @override
  String get settingsProServerTokenLabel => 'Konto / Token';

  @override
  String get settingsProAiRow => 'Odczyt paragonów';

  @override
  String get settingsProAiRowSub => 'Kto czyta Twoje paragony: telefon czy AI';

  @override
  String get settingsProAiEyebrow => 'SKANOWANIE PARAGONÓW Z AI';

  @override
  String get settingsProAiSheetTitle => 'Odczyt paragonów';

  @override
  String get settingsProAiSubtitle =>
      'Robisz zdjęcie paragonu, a aplikacja sama wpisuje kwotę, datę i sklep. Wybierz, kto go czyta: możesz włączyć więcej niż jedną opcję.';

  @override
  String get settingsProUnavailableNotice =>
      'Ta funkcja PRO nie jest jeszcze aktywna: pojawi się w przyszłej aktualizacji.';

  @override
  String get aiConfigureAction => 'Skonfiguruj';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Konfiguracja: $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Edycja: $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Jak uzyskać klucz API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Klucz API to osobisty kod: dzięki niemu aplikacja korzysta z Gemini na Twoim koncie. Otwórz Google AI Studio, zaloguj się przez Google, naciśnij „Create API key”, skopiuj kod i wklej go tutaj.';

  @override
  String get aiKeyGuideClaude =>
      'Klucz API to osobisty kod: dzięki niemu aplikacja korzysta z Claude na Twoim koncie. Otwórz Claude Console, przejdź do API Keys, utwórz klucz i wklej go tutaj. To usługa płatna: potrzebujesz środków na koncie, a każdy paragon coś kosztuje.';

  @override
  String get aiKeyGuideChatGpt =>
      'Klucz API to osobisty kod: dzięki niemu aplikacja korzysta z ChatGPT na Twoim koncie. Otwórz OpenAI Platform, przejdź do API Keys, utwórz klucz i wklej go tutaj. To usługa płatna: potrzebujesz środków na koncie, a każdy paragon coś kosztuje. Abonament ChatGPT nie obejmuje API.';

  @override
  String get aiGeminiConsentTitle => 'Warunki i prywatność';

  @override
  String get aiGeminiConsentDataHeading => 'Dane opuszczają urządzenie';

  @override
  String get aiGeminiConsentDataBody =>
      '• Gdy skanujesz paragon, zdjęcie opuszcza telefon i jest wysyłane bezpośrednio przez HTTPS do API Google Gemini z Twoim osobistym kluczem API.\n• Aplikacja nie używa serwerów pośredniczących: odczytane dane i klucz są zapisane tylko na Twoim urządzeniu.\n• Przed zrobieniem zdjęcia zakryj zbędne wrażliwe dane (np. numer karty).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Europejski Obszar Gospodarczy, Szwajcaria i Wielka Brytania: zgodnie z warunkami Google wysłane zdjęcia i dane nie są używane do ulepszania jego produktów.\n• Inne kraje: przy darmowym limicie Google może używać zdjęć i danych do ulepszania swoich produktów i modeli AI, a ludzie mogą je czytać.\n• Limity i ewentualne koszty zależą od Twojego konta Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Akceptuj i kontynuuj';

  @override
  String get aiRemoveKeyAction => 'Usuń klucz API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Klucz API $provider zapisany';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Klucz API $provider usunięty';
  }

  @override
  String get receiptScanButton => 'Skanuj paragon';

  @override
  String get receiptScanButtonSub =>
      'Odczytuje kwotę, datę i sklep z aparatu lub galerii';

  @override
  String get receiptScanAnalyzing => 'Analizuję paragon...';

  @override
  String get receiptScanAnalyzingSub =>
      'Jeśli wyjdziesz z aplikacji, wyślemy powiadomienie';

  @override
  String get receiptScanConfirmHint =>
      'Dane z paragonu odczytane: sprawdź pola i dotknij Zapisz.';

  @override
  String get receiptScanMissingAmountHint =>
      'Nie udało się pewnie odczytać sumy: wpisz kwotę ręcznie lub zrób wyraźniejsze zdjęcie.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider odrzuca klucz API. Sprawdź go w Ustawienia → Zaawansowane.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Limit zapytań $provider został osiągnięty. Spróbuj później.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider nie odpowiada: sprawdź połączenie i spróbuj za chwilę.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Nie udało się odczytać paragonu. Spróbuj z wyraźniejszym zdjęciem.';

  @override
  String get receiptScanNotifTitle => 'Skanowanie paragonu zakończone';

  @override
  String get receiptScanNotifReadyFallback =>
      'Otwórz aplikację, aby potwierdzić';

  @override
  String get receiptScanNotifError =>
      'Nie udało się odczytać paragonu. Otwórz aplikację, aby spróbować ponownie.';

  @override
  String get settingsOcrRowTitle => 'OCR na urządzeniu';

  @override
  String get settingsOcrRowSubAndroid =>
      'Telefon sam czyta paragon. To nic nie kosztuje, a zdjęcie zostaje tutaj.';

  @override
  String get settingsOcrRowSubIos =>
      'Telefon sam czyta paragon. To nic nie kosztuje, a zdjęcie zostaje tutaj.';

  @override
  String get settingsOcrEnhanceTitle => 'Popraw czytelność obrazu';

  @override
  String get settingsOcrEnhanceSub =>
      'Prostuje i rozjaśnia zdjęcie, żeby łatwiej je było odczytać';

  @override
  String get settingsReceiptEngineTitle => 'Domyślna opcja';

  @override
  String get receiptScanButtonSubOcr =>
      'Zrób zdjęcie: telefon wpisze kwotę, datę i sklep';

  @override
  String get receiptScanAnalyzingOcr => 'Odczytuję paragon przez OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Robi to telefon: zdjęcie zostaje tutaj';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Nie znaleziono czytelnego tekstu. Spróbuj z wyraźnym, dobrze oświetlonym zdjęciem.';

  @override
  String get settingsSectionCalendar => 'Kalendarz';

  @override
  String get settingsCalendarSyncRow => 'Kalendarze urządzenia';

  @override
  String get settingsCalendarSyncRowSub =>
      'Zobacz tu też wydarzenia z Google, iCloud i Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Wkrótce';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Zobacz w aplikacji wydarzenia, które masz już w telefonie. Te utworzone tutaj pojawią się też w Twoim kalendarzu.';

  @override
  String get calendarSyncNativeExplain =>
      'Zgodę dajesz tylko raz: nie musisz ponownie logować się na konta i działa to także bez Internetu.';

  @override
  String get calendarSyncGrantButton => 'Połącz kalendarze';

  @override
  String get calendarSyncConnectedToast => 'Kalendarze urządzenia połączone';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Zsynchronizowane wydarzenia: $count';
  }

  @override
  String get calendarSyncToggleTitle => 'Synchronizuj kalendarze';

  @override
  String get calendarSyncToggleSub =>
      'Pokazuje wydarzenia urządzenia w Kalendarzu i na Starcie';

  @override
  String get calendarSyncVisibleHeading => 'WIDOCZNE KALENDARZE';

  @override
  String get calendarSyncRefreshAction => 'Odśwież';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Na tym urządzeniu nie ma kalendarzy. Najpierw dodaj konto Google, iCloud lub Outlook w ustawieniach systemu.';

  @override
  String get calendarSyncDefaultWriteHeading => 'ZAPISUJ NOWE WYDARZENIA W';

  @override
  String get settingsNotificationsRow => 'Powiadomienia';

  @override
  String get settingsNotificationsOn => 'Włączone';

  @override
  String get settingsNotificationsOff => 'Wyłączone';

  @override
  String get notificationsEyebrow => 'Powiadomienia';

  @override
  String get notificationsTitle => 'Miej swój cykl na oku';

  @override
  String get notificationsSubtitle =>
      'Powiadomienie w dniu wypłaty i gdy paragon jest gotowy. Nic więcej.';

  @override
  String get notificationsBenefitPayday =>
      'Powiadomienie w dniu wypłaty, gdy zaczyna się nowy cykl';

  @override
  String get notificationsAllowButton => 'Włącz powiadomienia';

  @override
  String get notificationsDisableButton => 'Wyłącz powiadomienia';

  @override
  String get notificationsActiveBadge => 'Powiadomienia włączone';

  @override
  String get notificationsLaterButton => 'Nie teraz';

  @override
  String get notificationsDontAskAgainButton => 'Nie pytaj ponownie';

  @override
  String get permissionDisableInApp => 'Wyłącz uprawnienie';

  @override
  String get permissionOpenSystemSettings => 'Otwórz ustawienia urządzenia';

  @override
  String get settingsUpdatesSection => 'Aktualizacje';

  @override
  String get settingsUpdatesRow => 'Aktualizacje aplikacji';

  @override
  String get settingsUpdatesRowSub => 'Sprawdza nowe wersje na Androida';

  @override
  String get settingsUpdatesChannel => 'Kanał stabilny';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Dostępna nowa wersja: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Teraz nie można sprawdzić aktualizacji';

  @override
  String get wizardStepPasscodeTitle => 'Zabezpiecz kodem';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Ustaw teraz kod z 4 lub 6 cyfr albo pomiń i skonfiguruj go później w sekcji Bezpieczeństwo.';

  @override
  String get wizardStepAiTitle => 'Skanuj paragony';

  @override
  String get wizardStepAiSubtitle =>
      'Zrób zdjęcie paragonu, a wydatek wypełni się sam.';

  @override
  String get wizardAiSlide1Title => 'Zdjęcie i gotowe';

  @override
  String get wizardAiSlide1Body =>
      'Zrób zdjęcie paragonu lub wybierz je z galerii: suma, data, godzina i sklep wypełnią się same.';

  @override
  String get wizardAiSlide2Title =>
      'Chcesz większej dokładności? Użyj sztucznej inteligencji';

  @override
  String get wizardAiSlide2Body =>
      'Usługa taka jak Gemini, Claude lub ChatGPT może odczytać paragon zamiast telefonu. Potrzebujesz klucza API: osobistego kodu, który tworzysz na ich stronie i wklejasz tutaj.';

  @override
  String get wizardAiSlide3Title => 'Pełna kontrola i szybkie potwierdzenie';

  @override
  String get wizardAiSlide3Body =>
      'Zawsze sprawdzasz dane przed zapisaniem. Usługę możesz zmienić lub wyłączyć w dowolnej chwili: Ustawienia → Zaawansowane.';

  @override
  String get wizardReceiptsEyebrow => 'PARAGONY';

  @override
  String get wizardOcrSlideTitle => 'Wszystko na telefonie, bez kluczy';

  @override
  String get wizardOcrSlideBody =>
      'Telefon rozpoznaje tekst wydrukowany na paragonie i znajduje sumę, datę i sklep. Zdjęcie nie jest nikomu wysyłane.';

  @override
  String get ocrIntroTitle => 'Jak działa OCR';

  @override
  String get ocrIntroBody =>
      'OCR to optyczne rozpoznawanie znaków: telefon zamienia tekst ze zdjęcia w słowa i liczby, których może użyć aplikacja.';

  @override
  String get ocrIntroStep1 =>
      'Robisz zdjęcie paragonu lub wybierasz je z galerii.';

  @override
  String get ocrIntroStep2 =>
      'Telefon odczytuje tekst, a aplikacja szuka sumy, daty i sklepu.';

  @override
  String get ocrIntroStep3 => 'Sprawdzasz dane i zapisujesz wydatek.';

  @override
  String get ocrIntroNote =>
      'To nic nie kosztuje, a zdjęcie jest odczytywane na telefonie. Przy wyblakłych lub pogniecionych paragonach mogą zdarzyć się błędy: wtedy AI jest zwykle dokładniejsza.';

  @override
  String get ocrIntroActivate => 'Włącz OCR';

  @override
  String get ocrIntroEnabled => 'OCR włączone';

  @override
  String get ocrIntroDeactivate => 'Wyłącz OCR';

  @override
  String get wizardProvidersActive => 'Włączone opcje';

  @override
  String get wizardOcrRowSub => 'Robi to telefon, za darmo';

  @override
  String get securityNotifDetailsRow => 'Pokazuj treść powiadomień';

  @override
  String get securityNotifDetailsSub =>
      'Gdy wyłączone, w powiadomieniach nie ma kwoty ani sklepu';

  @override
  String get securitySectionTitle => 'Bezpieczeństwo';

  @override
  String get securityPasscodeRow => 'Blokada kodem';

  @override
  String get securityPasscodeActive => 'Kod włączony';

  @override
  String get securityPasscodeNotSet => 'Brak kodu';

  @override
  String get securitySetPasscode => 'Ustaw kod';

  @override
  String get securityChangePasscode => 'Zmień kod';

  @override
  String get securityRemovePasscode => 'Usuń kod';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Utwórz kod z $digits cyfr';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return 'Liczba cyfr: $digits';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Wpisz obecny kod';

  @override
  String get securityVerifyToRemoveTitle => 'Wpisz kod, aby go usunąć';

  @override
  String get securityTimeoutRow => 'Wymagaj kodu';

  @override
  String get securityTimeoutImmediate => 'Od razu';

  @override
  String get securityTimeout1Min => 'Po 1 minucie';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Po $minutes min';
  }

  @override
  String get securityConfirmPinTitle => 'Potwierdź kod';

  @override
  String get securityEnterPinTitle => 'Wpisz kod';

  @override
  String get securityPinWrong => 'Błędny kod, spróbuj ponownie';

  @override
  String get securityPinMismatch => 'Kody nie są takie same';

  @override
  String get securityPasscodeSavedToast => 'Kod zapisany';

  @override
  String get securityPasscodeRemovedToast => 'Kod usunięty';

  @override
  String get securityBiometricLabel => 'Odblokowanie biometryczne';

  @override
  String get securityFingerprintLabel => 'Odcisk palca';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Najpierw dodaj odcisk palca lub twarz w ustawieniach urządzenia';

  @override
  String get securityBiometricSub =>
      'Szybko odblokuj aplikację twarzą lub odciskiem palca';

  @override
  String get securityBiometricReason =>
      'Potwierdź tożsamość, aby odblokować Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Potrząśnij, aby ukryć kwoty';

  @override
  String get securityShakeToHideSub =>
      'Ktoś patrzy? Potrząśnij telefonem, a kwoty znikną. Potrząśnij jeszcze raz, aby je zobaczyć.';

  @override
  String get securityHideAmountsRow => 'Ukryj kwoty';

  @override
  String get securityHideAmountsSub => 'Zamiast liczb widzisz kropki';

  @override
  String get exportRowTitle => 'Eksportuj dane';

  @override
  String get exportRowSub => 'Zapisz kopię transakcji do otwarcia w Excelu';

  @override
  String get importRowTitle => 'Importuj dane';

  @override
  String get importRowSub =>
      'Przenieś transakcje z innej aplikacji, z banku lub z Excela';

  @override
  String get exportSheetTitle => 'Eksportuj transakcje';

  @override
  String get exportFormatLabel => 'Format pliku';

  @override
  String get exportPeriodLabel => 'Okres';

  @override
  String get exportRange30 => 'Ostatnie 30 dni';

  @override
  String get exportRange60 => 'Ostatnie 60 dni';

  @override
  String get exportRange365 => 'Ostatnie 365 dni';

  @override
  String get exportRangeAll => 'Wszystko';

  @override
  String get exportRangeCustom => 'Własny';

  @override
  String get exportDateFrom => 'Od';

  @override
  String get exportDateTo => 'Do';

  @override
  String exportCountPreview(int count) {
    return 'Transakcje wybrane do eksportu: $count';
  }

  @override
  String get exportActionButton => 'Eksportuj plik';

  @override
  String get exportNoTransactions => 'Brak transakcji w wybranym okresie.';

  @override
  String exportSuccessMessage(int count) {
    return 'Wyeksportowane transakcje: $count';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Zaimportowane transakcje: $count';
  }

  @override
  String get avatarPickerTitle => 'Zdjęcie profilowe';

  @override
  String get avatarChangePhoto => 'Zmień zdjęcie profilowe';

  @override
  String get avatarChooseGallery => 'Galeria';

  @override
  String get avatarTakePhoto => 'Zrób zdjęcie';

  @override
  String get avatarCameraErrorToast =>
      'Nie można otworzyć aparatu na tym urządzeniu';

  @override
  String get debugLogsTitle => 'Dzienniki systemowe';

  @override
  String get debugLogsSub =>
      'Przeglądaj i eksportuj dzienniki zapisane lokalnie';

  @override
  String get debugLogsExportAction => 'Eksportuj';

  @override
  String get debugLogsClearAction => 'Wyczyść dzienniki';

  @override
  String get debugLogsExportedToast => 'Plik dziennika wyeksportowany';

  @override
  String get debugLogsClearedToast => 'Dzienniki wyczyszczone';

  @override
  String get debugLogsEmpty => 'Brak wpisów dla wybranego filtra';

  @override
  String get debugDistributionTitle => 'Kanał Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Symuluje samodzielny APK lub wersję z Google Play';

  @override
  String get debugPlayIntro => 'Odtwórz animację startową';

  @override
  String get debugPlayIntroSub =>
      'Powtarza animację pierwszego uruchomienia bez naruszania danych';

  @override
  String get debugTestUpdatePrompt => 'Przetestuj okno aktualizacji';

  @override
  String get debugTestUpdatePromptSub =>
      'Podgląd okna dla bieżącej platformy i kanału';

  @override
  String get updatePromptTitle => 'Dostępna aktualizacja';

  @override
  String get updatePromptIosBody =>
      'Dostępna jest nowa wersja Diamond-Aevum. Zaktualizuj aplikację, aby otrzymać najnowsze funkcje i ulepszenia.';

  @override
  String get updatePromptPlayStoreBody =>
      'Nowa wersja Diamond-Aevum jest dostępna w Google Play. Zaktualizuj aplikację w sklepie.';

  @override
  String get updatePromptStandaloneBody =>
      'Dostępna jest nowa wersja. Możesz ją pobrać i zainstalować prosto w aplikacji.';

  @override
  String get updateStandaloneDownloadAction => 'Pobierz i zaktualizuj';

  @override
  String get updateInstallNowAction => 'Zainstaluj aktualizację';

  @override
  String get updateStandaloneReadyBody => 'APK pobrany: gotowy do instalacji.';

  @override
  String get updateChangelogTitle => 'Co nowego';

  @override
  String get updateDownloadFailed =>
      'Pobieranie nie powiodło się. Spróbuj później.';

  @override
  String get updateInstallPermissionToast =>
      'Zezwól na instalację z tego źródła, a potem ponownie dotknij Zainstaluj.';

  @override
  String get permissionCameraGrantedToast => 'Dostęp do aparatu włączony';

  @override
  String get permissionCameraDeniedToast => 'Brak dostępu do aparatu';

  @override
  String get permissionGalleryGrantedToast => 'Dostęp do zdjęć włączony';

  @override
  String get permissionGalleryDeniedToast => 'Brak dostępu do zdjęć';

  @override
  String get avatarResetDefault => 'Domyślne';

  @override
  String get avatarTabMesh => 'Gradienty';

  @override
  String get avatarTabPalettes => 'Palety kolorów';

  @override
  String get avatarCropSquareTitle => 'Kadr kwadratowy 1:1';

  @override
  String get avatarCropSquareHint =>
      'Powiększ lub przesuń zdjęcie w kwadracie: w profilu będzie okrągłe.';

  @override
  String get settingsThemesLightGroup => 'Jasne motywy';

  @override
  String get settingsThemesDarkGroup => 'Ciemne motywy';

  @override
  String get settingsThemesShowMore => 'Pokaż więcej';

  @override
  String get settingsThemesShowLess => 'Pokaż mniej';

  @override
  String get themeClassicWhite => 'Klasyczna biel';

  @override
  String get themeClassicDark => 'Klasyczny ciemny';

  @override
  String get themeLightPorcelain => 'Porcelana';

  @override
  String get themeLightGlacier => 'Lodowiec';

  @override
  String get themeLightCashmere => 'Kaszmir';

  @override
  String get themeLightRoseQuartz => 'Kwarc różowy';

  @override
  String get themeLightBotanical => 'Botaniczny';

  @override
  String get themeLightBordeaux => 'Kość słoniowa i rubin';

  @override
  String get themeLightPeachAqua => 'Brzoskwinia i szałwia';

  @override
  String get themeLightSkyCream => 'Kremowe niebo';

  @override
  String get themeDarkObsidian => 'Bursztynowy łupek';

  @override
  String get themeDarkNightfall => 'Północ';

  @override
  String get themeDarkPinewood => 'Sosnowy las';

  @override
  String get themeDarkVelvetPlum => 'Nocny rubin';

  @override
  String get themeDarkTwilight => 'Lawenda';

  @override
  String get themeDarkMochaGold => 'Szampan';

  @override
  String get themeDarkCobalt => 'Kobalt';

  @override
  String get themeDarkEmerald => 'Szmaragd';

  @override
  String get settingsUpdatesAutoCheck => 'Automatyczne sprawdzanie';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Po otwarciu aplikacja powie Ci, czy jest nowa wersja';

  @override
  String get settingsUpdatesCheckNow => 'Sprawdź aktualizacje';

  @override
  String get settingsUpdatesUpToDate => 'Masz najnowszą wersję Diamond-Aevum';

  @override
  String get catIncSalary => 'Wypłata';

  @override
  String get catIncGifts => 'Prezenty';

  @override
  String get catIncOtherIncome => 'Inne przychody';

  @override
  String get catIncLoan => 'Pożyczka';

  @override
  String get catIncParentalLeave => 'Urlop rodzicielski';

  @override
  String get catIncInsurance => 'Odszkodowanie z ubezpieczenia';

  @override
  String get catIncRefunds => 'Zwroty';

  @override
  String get catIncSales => 'Sprzedaż';

  @override
  String get catIncInvestments => 'Inwestycje';

  @override
  String get catIncBonus => 'Premia';

  @override
  String get catIncRent => 'Przychód z najmu';

  @override
  String get catIncOther => 'Inne';

  @override
  String get catExpGroceries => 'Zakupy spożywcze';

  @override
  String get catExpHome => 'Dom';

  @override
  String get catExpLeisure => 'Rozrywka';

  @override
  String get catExpHealth => 'Zdrowie';

  @override
  String get catExpShopping => 'Zakupy';

  @override
  String get catExpTransport => 'Transport';

  @override
  String get catExpStudy => 'Nauka';

  @override
  String get catExpGifts => 'Prezenty';

  @override
  String get catExpBeauty => 'Uroda';

  @override
  String get catExpWork => 'Praca';

  @override
  String get catExpOther => 'Inne';

  @override
  String get catExpFuel => 'Paliwo';

  @override
  String get settingsSectionPrivacy => 'Prywatność';

  @override
  String get settingsSectionFeedback => 'Opinie';

  @override
  String get privacyRowTitle => 'Polityka prywatności';

  @override
  String get privacyRowSub => 'Jakich danych używa aplikacja i dokąd trafiają';

  @override
  String get legalNotesRowTitle => 'Informacje prawne';

  @override
  String get legalNotesRowSub =>
      'Pieniądze, paragony i znaki towarowe: co warto wiedzieć';

  @override
  String get legalUpdated => 'Ostatnia aktualizacja: 1 stycznia 2027';

  @override
  String get legalStorageTitle => 'Twoje dane zostają na urządzeniu';

  @override
  String get legalStorageBody =>
      'Profil, transakcje, budżety, kategorie, wydarzenia i preferencje są zapisane tylko na tym urządzeniu. Twórca nie ma serwerów, które je otrzymują, nie widzi ich i ich nie zbiera. Kod dostępu (w postaci skrótu) i Twoje klucze API są w bezpiecznym magazynie systemu.';

  @override
  String get legalNetworkTitle => 'Kiedy aplikacja łączy się z internetem';

  @override
  String get legalNetworkBody =>
      '• Aktualizacje: aplikacja czyta plik wersji z GitHuba i, jeśli chcesz, pobiera stamtąd aktualizację. GitHub otrzymuje dane techniczne, na przykład Twój adres IP.\n• Skanowanie przez Gemini, Claude lub ChatGPT, tylko jeśli je włączysz: zdjęcie paragonu jest wysyłane do Google, Anthropic lub OpenAI z Twoim kluczem API.\n• Model lokalny, tylko jeśli go włączysz: zdjęcie jest wysyłane na podany przez Ciebie adres.\n• OCR na urządzeniach z Androidem: zdjęcie i tekst są przetwarzane na telefonie, ale komponent ML Kit wysyła do Google techniczne dane o użyciu i wydajności. Na iPhonie rozpoznawanie działa przez Apple Vision na urządzeniu.\n• Aktywni użytkownicy, tylko jeśli się zgodzisz: raz dziennie aplikacja informuje stronę twórcy, że została otwarta, a za pierwszym razem, że to nowa instalacja. Nie wysyła identyfikatorów ani Twoich treści: strona zapisuje tylko łączną liczbę otwarć każdego dnia. Jak przy każdym połączeniu, Cloudflare, gdzie działa strona, otrzymuje adres IP; twórca go nie zapisuje.\n• Opinie, tylko gdy naciśniesz Wyślij: ta sama strona otrzymuje wiadomość, adres e-mail, jeśli go wpiszesz, język, wersję aplikacji i system.';

  @override
  String get legalPermissionsTitle => 'Uprawnienia';

  @override
  String get legalPermissionsBody =>
      'Aparat, zdjęcia, kalendarz, powiadomienia i biometria są opcjonalne i służą tylko swoim funkcjom. Aplikacja nigdy nie otrzymuje danych odcisku palca ani twarzy. Uprawnienia można cofnąć w każdej chwili w ustawieniach systemu.';

  @override
  String get legalRightsTitle => 'Masz kontrolę nad danymi';

  @override
  String get legalRightsBody =>
      'Możesz edytować dane w aplikacji, eksportować transakcje do CSV lub Excela i usunąć wszystko w Ustawienia → Strefa zagrożenia → Usuń wszystkie dane. Dane przetwarzane przez Google, Anthropic, OpenAI lub GitHub podlegają ich własnym zasadom.';

  @override
  String get legalFinanceTitle => 'To nie jest porada finansowa';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum to narzędzie do prywatnych zapisków. Nie udziela porad finansowych, podatkowych, księgowych ani inwestycyjnych, nie łączy się z kontami bankowymi i nie przelewa pieniędzy.';

  @override
  String get legalReceiptsTitle => 'Paragony i automatyczny odczyt';

  @override
  String get legalReceiptsBody =>
      'Wartości odczytane przez AI lub OCR mogą być błędne: zawsze sprawdzaj je przed zapisaniem. Skan nie zastępuje oryginału: zachowaj go, gdy jest potrzebny do gwarancji, odliczeń lub podatków.';

  @override
  String get legalTrademarksTitle => 'Znaki towarowe';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple oraz inne nazwy i logo należą do ich właścicieli. Diamond-Aevum to niezależny projekt, niezwiązany z nimi i przez nich niezatwierdzony.';

  @override
  String get legalContactTitle => 'Kontakt';

  @override
  String get legalContactBody =>
      'W razie pytań użyj opcji „Wyślij opinię” w Ustawienia → Opinie: wiadomość trafia prywatnie do twórcy. Możesz też utworzyć zgłoszenie w GitHubie, ale tam jest ono publiczne: nie podawaj danych osobowych.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Otwórz projekt na GitHubie';

  @override
  String get licensesRowTitle => 'Licencje open source';

  @override
  String get licensesRowSub => 'Czcionka Inter, Flutter i biblioteki';

  @override
  String get settingsSectionDanger => 'Strefa zagrożenia';

  @override
  String get eraseRowTitle => 'Usuń wszystkie dane';

  @override
  String get eraseRowSub => 'Usuń wszystko i zacznij od nowa';

  @override
  String get eraseConfirmTitle => 'Usunąć wszystkie dane?';

  @override
  String get eraseConfirmBody =>
      'Profil, transakcje, budżety, kategorie, wydarzenia aplikacji, zdjęcie, kod, klucze API, preferencje i dzienniki zostaną usunięte z tego urządzenia.\n\nWyeksportowane pliki i wydarzenia w kalendarzach telefonu pozostaną. Jeśli chcesz mieć kopię, najpierw wyeksportuj dane.';

  @override
  String get eraseVerifyTitle => 'Wpisz kod, aby usunąć dane';

  @override
  String get eraseFinalTitle => 'Tej operacji nie można cofnąć';

  @override
  String get eraseFinalBody =>
      'Danych nie da się odzyskać. Usunąć je na stałe?';

  @override
  String get eraseFinalAction => 'Usuń wszystko';

  @override
  String get currencyCommonHeading => 'NAJCZĘSTSZE';

  @override
  String get currencyAllHeading => 'WSZYSTKIE WALUTY';

  @override
  String get currencySearchHint => 'Szukaj waluty lub kraju';

  @override
  String get currencySearchEmpty => 'Nie znaleziono waluty.';

  @override
  String get currencyNoConversionNote =>
      'Zapisane już kwoty nie są przeliczane.';

  @override
  String get calendarTypeEvent => 'Wydarzenie';

  @override
  String get calendarTypeChecklist => 'Lista';

  @override
  String get calendarTypeEventSub =>
      'Zapisane w kalendarzu telefonu, z przypomnieniem.';

  @override
  String get calendarTypeChecklistSub =>
      'Zostaje tylko w tej aplikacji i można ją odhaczać. Nie wysyła przypomnień.';

  @override
  String get calendarReminderRow => 'Przypomnienie';

  @override
  String get calendarReminderNone => 'Brak';

  @override
  String get calendarReminderAtTime => 'O godzinie wydarzenia';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min wcześniej';
  }

  @override
  String get calendarReminderHourBefore => '1 godzinę wcześniej';

  @override
  String get calendarReminderDayBefore => '1 dzień wcześniej';

  @override
  String get calendarReminderDayBeforeAt9 => 'Dzień wcześniej, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Zapisano w kalendarzu $name';
  }

  @override
  String get calendarErrorPermission =>
      'Aby zapisać wydarzenie na telefonie, potrzebny jest dostęp do kalendarza. Zezwól na niego lub wybierz Lista.';

  @override
  String get calendarErrorSave =>
      'Kalendarz telefonu nie przyjął zmiany. Spróbuj ponownie lub zrób to w aplikacji kalendarza.';

  @override
  String get betaDialogTitle => 'Wersja beta';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum jest jeszcze w budowie: niektóre rzeczy mogą się zmienić lub działać nieidealnie. Na wszelki wypadek co jakiś czas eksportuj dane w Ustawieniach.';

  @override
  String get aiKeyCheckingTitle => 'Sprawdzam klucz…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Wysyłam do $provider małe zapytanie testowe.';
  }

  @override
  String get aiKeyWorkingTitle => 'Klucz działa';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider odpowiada. Możesz już skanować paragony.';
  }

  @override
  String get aiKeyQuotaTitle => 'Klucz poprawny, limit osiągnięty';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company rozpoznaje klucz, ale dostępne zapytania na razie się skończyły. Klucz zapisano: spróbuj później.';
  }

  @override
  String get aiKeyRejectedTitle => 'Klucz nie działa';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company odrzuca ten klucz, więc nie został zapisany. Sprawdź, czy jest skopiowany w całości.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Nie można sprawdzić klucza';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider nie odpowiada. Sprawdź połączenie i spróbuj ponownie.';
  }

  @override
  String get aiKeyFixAction => 'Popraw klucz';

  @override
  String get aiKeyRetryAction => 'Spróbuj ponownie';

  @override
  String get aiKeySaveAnywayAction => 'Zapisz bez sprawdzania';

  @override
  String get checklistNewTitle => 'Nowa lista';

  @override
  String get checklistEditTitle => 'Edytuj listę';

  @override
  String get checklistTitleHint => 'Np. zakupy, rachunki do zapłaty...';

  @override
  String get checklistItemsLabel => 'Pozycje';

  @override
  String checklistItemHint(int number) {
    return 'Pozycja $number';
  }

  @override
  String get checklistAddItem => 'Dodaj pozycję';

  @override
  String get paydayReminderRow => 'Powiadomienie o wypłacie';

  @override
  String get paydayReminderRowSub => 'Około 9:00 w dniu wypłaty';

  @override
  String get paydayReminderTitle => 'Dziś dzień wypłaty';

  @override
  String get paydayReminderBody =>
      'Zaczyna się nowy okres. Gdy wypłata przyjdzie, zapisz przychód.';

  @override
  String get notificationsBenefitReceipt =>
      'Powiadomienie, gdy paragon został odczytany';

  @override
  String get paydaySnoozeAction => 'Przypomnij wieczorem';

  @override
  String get paydaySnoozedLabel => 'Przypomnę dziś wieczorem, około 20:00.';

  @override
  String get paydayCardAdd => 'Zapisz przychód';

  @override
  String get paydayEveningTitle => 'Czy przyszła wypłata?';

  @override
  String get paydayEveningBody => 'Jeśli tak, zapisz przychód.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Gdy skanujesz paragon, zdjęcie opuszcza telefon i jest wysyłane bezpośrednio przez HTTPS do API Anthropic z Twoim osobistym kluczem API.\n• Aplikacja nie używa serwerów pośredniczących: odczytane dane i klucz są zapisane tylko na Twoim urządzeniu.\n• Przed zrobieniem zdjęcia zakryj zbędne wrażliwe dane (np. numer karty).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Jak $company używa zdjęć';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Zgodnie z warunkami handlowymi Anthropic dane wysłane przez API nie są używane do trenowania modeli, chyba że wyrazisz zgodę.\n• Anthropic zwykle przechowuje je 30 dni, a dłużej tylko w szczególnych przypadkach, takich jak obowiązki prawne lub nadużycia.\n• Usługa jest płatna: koszty obciążają Twoje konto Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Gdy skanujesz paragon, zdjęcie opuszcza telefon i jest wysyłane bezpośrednio przez HTTPS do API OpenAI z Twoim osobistym kluczem API.\n• Aplikacja nie używa serwerów pośredniczących: odczytane dane i klucz są zapisane tylko na Twoim urządzeniu.\n• Przed zrobieniem zdjęcia zakryj zbędne wrażliwe dane (np. numer karty).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Zgodnie z warunkami handlowymi OpenAI dane wysłane przez API nie są używane do trenowania modeli, chyba że wyrazisz zgodę.\n• OpenAI zwykle przechowuje je 30 dni, a dłużej tylko w szczególnych przypadkach, takich jak obowiązki prawne lub nadużycia.\n• Usługa jest płatna: koszty obciążają Twoje konto OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Przeczytaj warunki $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Mam co najmniej 18 lat, akceptuję warunki $company i rozumiem, że zdjęcia paragonów są wysyłane z mojego urządzenia do $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Włącz: $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Klucz poprawny, brak środków';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company rozpoznaje klucz, ale na koncie nie ma środków. Klucz zapisano: doładuj konto, aby skanować.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Na koncie $company skończyły się środki. Doładuj je lub wybierz inną opcję.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Model nie jest już dostępny na serwerze lub nie odczytuje obrazów. Sprawdź go w Ustawienia → Zaawansowane.';

  @override
  String get localModelName => 'Model lokalny';

  @override
  String get localModelShort => 'Lokalny';

  @override
  String get localModelRowSub => 'Dla zaawansowanych: AI na Twoim komputerze';

  @override
  String get localModelIntro =>
      'Użyj modelu działającego na Twoim komputerze, serwerze lub telefonie. Zdjęcie trafia tylko na podany tu adres.';

  @override
  String get localModelHelp =>
      'Działa z Ollama, LM Studio, llama.cpp i innymi programami zgodnymi z API OpenAI. Model musi umieć odczytywać obrazy. Telefon i komputer muszą być w tej samej sieci, a program musi przyjmować połączenia z sieci (w Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Adres serwera';

  @override
  String get localModelKeyLabel => 'Klucz API (opcjonalnie)';

  @override
  String get localModelModelLabel => 'Model';

  @override
  String get localModelModelHint => 'Nazwa modelu';

  @override
  String get localModelFindAction => 'Znajdź modele';

  @override
  String get localModelNoneFound =>
      'Serwer odpowiada, ale nie ma modeli. Pobierz jakiś lub wpisz nazwę.';

  @override
  String get localModelAddressInvalid =>
      'Nieprawidłowy adres. Przykład: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Poza siecią domową potrzebny jest adres https, inaczej zdjęcia byłyby przesyłane bez ochrony.';

  @override
  String get localModelCheckingTitle => 'Sprawdzam model…';

  @override
  String get localModelCheckingBody =>
      'Pierwsze uruchomienie może potrwać kilka minut.';

  @override
  String get localModelWorkingTitle => 'Model działa';

  @override
  String get localModelFailedTitle => 'Model nie odpowiada poprawnie';

  @override
  String get localModelUnreachableTitle => 'Serwer jest niedostępny';

  @override
  String get localModelUnreachableBody =>
      'Sprawdź, czy program działa, adres jest poprawny, a telefon jest w tej samej sieci.';

  @override
  String get localModelKeyRejected => 'Serwer odrzucił klucz API.';

  @override
  String get localModelMissing =>
      'Serwer nie zna tego modelu. Sprawdź nazwę lub adres.';

  @override
  String get localModelNoVision =>
      'Ten model nie odczytuje obrazów. Wybierz taki, który to potrafi.';

  @override
  String get localModelIncompatible =>
      'Aplikacja nie rozumie odpowiedzi serwera.';

  @override
  String get localModelFixAction => 'Edytuj dane';

  @override
  String get localModelRemoveAction => 'Usuń model';

  @override
  String get localModelSavedToast => 'Model lokalny zapisany';

  @override
  String get localModelRemovedToast => 'Model lokalny usunięty';

  @override
  String get importTitle => 'Importuj transakcje';

  @override
  String get importReading => 'Odczytuję plik…';

  @override
  String get importSaving => 'Zapisuję transakcje…';

  @override
  String importFoundTitle(int count) {
    return 'Transakcje do importu: $count';
  }

  @override
  String get importNothingTitle => 'Nic nowego do importu';

  @override
  String importPeriod(String start, String end) {
    return 'Od $start do $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Przychody ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Wydatki ($count)';
  }

  @override
  String get importSkippedTitle => 'Pominięte wiersze';

  @override
  String get importSkippedDuplicates => 'Są już w aplikacji';

  @override
  String get importSkippedTransfers => 'Przelewy między Twoimi kontami';

  @override
  String get importSkippedUnfinished => 'Oczekujące, anulowane lub odrzucone';

  @override
  String get importSkippedUnreadable => 'Bez poprawnej daty lub kwoty';

  @override
  String get importForeignTitle => 'Uwzględnij kwoty w innych walutach';

  @override
  String importForeignSub(int count, String currencies) {
    return 'Transakcje w $currencies: $count. Liczba pozostaje bez zmian, bez przeliczania.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Utwórz brakujące kategorie ($count)';
  }

  @override
  String get importMonthFirst => 'Miesiąc jest przed dniem';

  @override
  String get importMonthFirstSub =>
      'Daty w tym pliku można odczytać na dwa sposoby: sprawdź okres powyżej.';

  @override
  String get importColumnsTitle => 'Kolumny pliku';

  @override
  String get importColumnsHint =>
      'Jeśli coś się nie zgadza, dotknij wiersza i wybierz właściwą kolumnę.';

  @override
  String get importColumnsNeeded =>
      'Nie rozpoznaję wszystkich kolumn. Wskaż co najmniej datę i kwotę.';

  @override
  String get importColumnNone => 'Brak';

  @override
  String importColumnNumber(int number) {
    return 'Kolumna $number';
  }

  @override
  String get importFieldDate => 'Data';

  @override
  String get importFieldAmount => 'Kwota';

  @override
  String get importFieldIncome => 'Kwota przychodów';

  @override
  String get importFieldExpense => 'Kwota wydatków';

  @override
  String get importFieldType => 'Przychód lub wydatek';

  @override
  String get importFieldCategory => 'Kategoria';

  @override
  String get importFieldNote => 'Notatka';

  @override
  String get importFieldCurrency => 'Waluta';

  @override
  String get importAction => 'Importuj';

  @override
  String get importDoneTitle => 'Import zakończony';

  @override
  String get importErrorTitle => 'Nie można odczytać pliku';

  @override
  String get importErrorOldExcel =>
      'To stary plik Excela (.xls) albo jest chroniony hasłem. Otwórz go w Excelu, Arkuszach Google lub LibreOffice, zapisz jako .xlsx lub CSV i spróbuj ponownie.';

  @override
  String get importErrorEmpty => 'Plik jest pusty lub większy niż 20 MB.';

  @override
  String get importErrorUnreadable =>
      'Zawartość nie jest tabelą znaną aplikacji. Potrzebny jest plik CSV, Excel (.xlsx) lub OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Wyślij opinię';

  @override
  String get feedbackRowSub => 'Zgłoś problem lub zaproponuj funkcję';

  @override
  String get languageSearchHint => 'Szukaj języka';

  @override
  String get languageSearchEmpty => 'Nie znaleziono języka.';

  @override
  String get amountsHiddenToast => 'Dane ukryte';

  @override
  String get amountsShownToast => 'Dane widoczne';

  @override
  String get helpRowTitle => 'Jak działa aplikacja';

  @override
  String get helpRowSub => 'Najważniejsze rzeczy prostymi słowami';

  @override
  String get helpCycleTitle => 'Od wypłaty do wypłaty';

  @override
  String get helpCycleBody =>
      'Wybierz dzień, w którym dostajesz wypłatę. Jeśli to 27., dla aplikacji miesiąc trwa od 27. do 26. Duża kwota w zakładce „Start” to to, co Ci zostaje: przychody minus wydatki.';

  @override
  String get helpMoneyTitle => 'Przychody i wydatki';

  @override
  String get helpMoneyBody =>
      'W zakładce „Finanse” naciśnij „Dodaj” i wpisz, ile wydano lub otrzymano. W zakładce „Wykres” widzisz, na co idą pieniądze, i możesz ustawić limit dla każdej kategorii.';

  @override
  String get helpReceiptsTitle => 'Paragony';

  @override
  String get helpReceiptsBody =>
      'Zrób zdjęcie paragonu, a aplikacja spróbuje sama wpisać kwotę, datę i sklep. Może się pomylić: zawsze sprawdź przed zapisaniem.';

  @override
  String get helpCalendarTitle => 'Wydarzenia i listy';

  @override
  String get helpCalendarBody =>
      'W zakładce „Kalendarz” widzisz, ile wydano każdego dnia, zapisujesz wydarzenia i tworzysz listy do odhaczania.';

  @override
  String get helpDataTitle => 'Gdzie są Twoje dane';

  @override
  String get helpDataBody =>
      'Tylko na tym telefonie, bez konta. Jeśli zgubisz telefon lub usuniesz aplikację, stracisz też dane: co jakiś czas zapisz kopię przez „Eksportuj dane”.';

  @override
  String get usageRowTitle => 'Liczenie aktywnych użytkowników';

  @override
  String get usageRowSub => 'Liczy, kto używa aplikacji, bez imion i kwot';

  @override
  String get usageStepTitle =>
      'Czy możemy Cię policzyć wśród osób używających aplikacji?';

  @override
  String get usageStepSubtitle =>
      'Dzięki temu wiemy tylko, ile osób używa Diamond-Aevum. Nic więcej.';

  @override
  String get usageSentTitle => 'Co jest wysyłane raz dziennie';

  @override
  String get usageSentBody =>
      'Tylko to, że aplikacja została otwarta, a za pierwszym razem, że to nowa instalacja.';

  @override
  String get usageNotSentTitle => 'Co nie jest wysyłane';

  @override
  String get usageNotSentBody =>
      'Imię, e-mail, kwoty, transakcje, wydarzenia i to, co robisz w aplikacji.';

  @override
  String get usageChangeNote =>
      'Możesz to zmienić w każdej chwili: Ustawienia → Prywatność.';

  @override
  String get usageAccept => 'Tak, policzcie mnie';

  @override
  String get usageDecline => 'Nie, dziękuję';

  @override
  String get feedbackIntro => 'Wiadomość trafia prywatnie do twórcy.';

  @override
  String get feedbackMessageLabel => 'Wiadomość';

  @override
  String get feedbackMessageHint => 'Co nie działa albo czego Ci brakuje?';

  @override
  String get feedbackEmailLabel => 'E-mail';

  @override
  String get feedbackEmailHint => 'Tylko jeśli chcesz odpowiedzi';

  @override
  String feedbackAttached(String details) {
    return 'Z wiadomością wysyłane są też język, wersja aplikacji i system: $details.';
  }

  @override
  String get feedbackSend => 'Wyślij';

  @override
  String get feedbackSentTitle => 'Dziękujemy!';

  @override
  String get feedbackSentBody => 'Wiadomość dotarła.';

  @override
  String get feedbackErrorEmail => 'Sprawdź adres e-mail: wygląda na błędny.';

  @override
  String get feedbackErrorTooMany =>
      'Za dużo wiadomości w krótkim czasie. Spróbuj ponownie za kilka minut.';

  @override
  String get feedbackErrorFailed =>
      'Nie udało się wysłać. Tekst nadal tu jest: sprawdź połączenie i spróbuj ponownie.';

  @override
  String get recurringTitle => 'Płatności cykliczne';

  @override
  String get recurringIntro =>
      'Czynsz, subskrypcje, rachunki: wpisz je raz, a we właściwym dniu aplikacja sama doda je do transakcji. Pieniądze nie są przelewane, to tylko porządek w Twoich zapiskach.';

  @override
  String get recurringNoteHint => 'Np. Czynsz';

  @override
  String get recurringEveryLabel => 'Powtarza się';

  @override
  String get repeatWeek => 'Co tydzień';

  @override
  String get repeatMonth => 'Co miesiąc';

  @override
  String get repeatTwoMonths => 'Co 2 miesiące';

  @override
  String get repeatThreeMonths => 'Co 3 miesiące';

  @override
  String get repeatYear => 'Co rok';

  @override
  String get recurringNextLabel => 'Następnym razem';

  @override
  String get recurringDeleteNote => 'Dodane już transakcje zostają.';

  @override
  String recurringUpcoming(String amount) {
    return 'Do zapłaty przed wypłatą: $amount';
  }

  @override
  String get widgetDescription => 'Ile Ci zostaje do następnej wypłaty';

  @override
  String get widgetStale => 'Otwórz aplikację, aby odświeżyć';

  @override
  String get securityWidgetRow => 'Pokazuj kwoty w widżecie';

  @override
  String get securityWidgetSub =>
      'Gdy wyłączone, widżet pokazuje kropki: można go odczytać bez kodu';

  @override
  String get helpRecurringTitle => 'Płatności cykliczne';

  @override
  String get helpRecurringBody =>
      'W Finansach otwórz Płatności cykliczne i wpisz to, co płacisz zawsze tak samo, na przykład czynsz. We właściwym dniu aplikacja doda to sama.';

  @override
  String get helpWidgetTitle => 'Widżet';

  @override
  String get helpWidgetBody =>
      'Przytrzymaj ekran główny telefonu, wybierz Widżety i znajdź Diamond Aevum: widzisz, ile Ci zostaje, bez otwierania aplikacji.';

  @override
  String widgetPayday(String days) {
    return '$days do wypłaty';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Do zapłaty $amount';
  }

  @override
  String get emailRowSub => 'Albo napisz e-mail';

  @override
  String get emailCopiedToast => 'Skopiowano adres e-mail';
}
