// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finanzen';

  @override
  String get navBudget => 'Diagramm';

  @override
  String get navHome => 'Start';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonIncome => 'Einnahmen';

  @override
  String get commonExpense => 'Ausgaben';

  @override
  String get commonIncomeSingle => 'Einnahme';

  @override
  String get commonExpenseSingle => 'Ausgabe';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Kategorie';

  @override
  String get commonCategories => 'Kategorien';

  @override
  String get commonNote => 'Notiz';

  @override
  String get commonDate => 'Datum';

  @override
  String get commonNoData => 'Keine Buchungen in diesem Zyklus';

  @override
  String get wizardWelcomeTitle => 'Willkommen';

  @override
  String get wizardWelcomeSubtitle =>
      'Notiere, was reinkommt und was rausgeht, und sieh, was dir bis zum nächsten Gehalt bleibt.';

  @override
  String get wizardStart => 'Einrichtung starten';

  @override
  String get wizardStepIdentityTitle => 'Wie heißt du?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Vor- und Nachname bleiben nur auf deinem Gerät gespeichert.';

  @override
  String get wizardFirstName => 'Vorname';

  @override
  String get wizardLastName => 'Nachname';

  @override
  String get wizardFirstNameHint => 'z. B. Alex';

  @override
  String get wizardLastNameHint => 'z. B. Schmidt';

  @override
  String get wizardStepGenderTitle => 'Wie identifizierst du dich?';

  @override
  String get wizardStepGenderSubtitle =>
      'Eine kurze Angabe, um dein Profil anzupassen.';

  @override
  String get wizardStepBirthTitle => 'Wann hast du Geburtstag?';

  @override
  String get wizardStepBirthSubtitle =>
      'Dein Geburtsdatum bleibt privat und nur auf diesem Gerät gespeichert.';

  @override
  String get wizardStepPaydayTitle => 'Wann kommt dein Gehalt?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Die App zählt von Gehalt zu Gehalt, nicht vom 1. bis zum 31. So siehst du, was du wirklich ausgeben kannst.';

  @override
  String get wizardStepAppearanceTitle => 'Wähle das Aussehen';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Wechsle jederzeit zwischen hell, dunkel und automatisch.';

  @override
  String get wizardGender => 'Geschlecht';

  @override
  String get wizardGenderMale => 'Männlich';

  @override
  String get wizardGenderFemale => 'Weiblich';

  @override
  String get wizardGenderPreferNot => 'Keine Angabe';

  @override
  String get wizardBirthDate => 'Geburtsdatum';

  @override
  String get wizardBirthDateSelect => 'Datum wählen';

  @override
  String get wizardEmail => 'E-Mail';

  @override
  String get wizardEmailHint => 'name@beispiel.de';

  @override
  String get wizardStepIncomeTitle => 'Einkommen und Gehalt';

  @override
  String get wizardStepIncomeSubtitle =>
      'Wähle den Tag, an dem du bezahlt wirst: Ab dann zählt die App jeden Monat.';

  @override
  String get wizardMainIncomeSource => 'Haupteinnahmequelle';

  @override
  String get wizardEstimatedIncome => 'Geschätztes Monatseinkommen';

  @override
  String wizardPaydayHelper(int day) {
    return 'Dein Finanzzyklus beginnt am $day. jedes Monats.';
  }

  @override
  String get wizardCurrency => 'Währung';

  @override
  String get wizardStepSpendingTitle => 'Wofür gibst du am meisten aus?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Wähle deine häufigsten Ausgabenkategorien – du kannst sie jederzeit ändern.';

  @override
  String get wizardFinish => 'Diamond-Aevum öffnen';

  @override
  String get incomeSourceSalary => 'Gehalt';

  @override
  String get incomeSourceFreelance => 'Freiberuflich';

  @override
  String get incomeSourceBusiness => 'Unternehmen';

  @override
  String get incomeSourcePension => 'Rente';

  @override
  String get incomeSourceOther => 'Sonstiges';

  @override
  String homeGreeting(String name) {
    return 'Hallo, $name';
  }

  @override
  String get homeCycleNet => 'Verfügbar';

  @override
  String get homeVsLastMonth => 'im Vergleich zum Vormonat';

  @override
  String get homeNextPaydayLabel => 'Nächstes Gehalt';

  @override
  String commonDaysShort(int days) {
    return '$days T.';
  }

  @override
  String get homeQuickAddEvent => 'Termin';

  @override
  String get homeTodayAgenda => 'Heute geplant';

  @override
  String get homeNoEventsToday => 'Für heute sind keine Termine geplant.';

  @override
  String get homeRecentCategories => 'Zuletzt verwendete Kategorien';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen',
      one: '1 Buchung',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Alle anzeigen';

  @override
  String get homeNoMovements =>
      'Füge deine erste Einnahme oder Ausgabe hinzu, um loszulegen.';

  @override
  String get financeTitle => 'Finanzen';

  @override
  String get financeViewTitle => 'Ansicht der Finanzen';

  @override
  String get financeViewColumns => 'Säulen';

  @override
  String get financeViewColumnsSub => 'Einnahmen und Ausgaben im Vergleich';

  @override
  String get financeViewTrend => 'Verlauf';

  @override
  String get financeViewTrendSub => 'Was dir bleibt, Tag für Tag';

  @override
  String get financeViewDays => 'Tage';

  @override
  String get financeViewDaysSub => 'An welchen Tagen du am meisten ausgibst';

  @override
  String get financeViewCompact => 'Kompakt';

  @override
  String get financeViewCompactSub => 'Ohne Diagramm, direkt zu den Buchungen';

  @override
  String get financeTrendLeft => 'Dir bleiben';

  @override
  String get financeTrendToday => 'Heute';

  @override
  String get financeDaysTitle => 'Ausgaben Tag für Tag';

  @override
  String get financeDaysLess => 'Weniger';

  @override
  String get financeDaysMore => 'Mehr Ausgaben';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage bis zum nächsten Gehalt',
      one: '1 Tag bis zum nächsten Gehalt',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Gehaltszyklus';

  @override
  String get financeChartTitle => 'Einnahmen und Ausgaben nach Zeitraum';

  @override
  String get financeTransactionsTitle => 'Buchungen im Zyklus';

  @override
  String get financeAddTransaction => 'Neue Buchung';

  @override
  String get financeEditTransaction => 'Buchung bearbeiten';

  @override
  String get financeNoteHint => 'z. B. Einkauf, Miete, Gehalt...';

  @override
  String get financeAllFilter => 'Alle';

  @override
  String get budgetTitle => 'Diagramm';

  @override
  String get budgetTabBoth => 'Beides';

  @override
  String get budgetTabExpenses => 'Ausgaben';

  @override
  String get budgetTabIncome => 'Einnahmen';

  @override
  String get budgetDetailExpenses => 'Ausgaben im Detail';

  @override
  String get budgetDetailIncome => 'Einnahmen im Detail';

  @override
  String get budgetTotalIncome => 'Einnahmen gesamt';

  @override
  String get budgetTotalExpenses => 'Ausgaben gesamt';

  @override
  String get budgetSavingsRate => 'Erspartes';

  @override
  String get budgetManageCategories => 'Kategorien verwalten';

  @override
  String get budgetAddCategory => 'Neue Kategorie';

  @override
  String get budgetEditCategory => 'Kategorie bearbeiten';

  @override
  String get budgetCategoryName => 'Name der Kategorie';

  @override
  String get budgetCategoryColor => 'Farbe';

  @override
  String get budgetCategoryIcon => 'Symbol';

  @override
  String get budgetNoExpensesCycle => 'Keine Ausgaben in diesem Zyklus.';

  @override
  String get budgetNoIncomeCycle => 'Keine Einnahmen in diesem Zyklus.';

  @override
  String get budgetPageTitle => 'Budget';

  @override
  String get budgetPeriodCycle => 'Gehaltszyklus';

  @override
  String get budgetPeriodMonth => 'Monat';

  @override
  String get budgetOverallTitle => 'Budgetübersicht';

  @override
  String get budgetEmptyHint =>
      'Tippe unten auf eine Kategorie, um das Ausgabenlimit festzulegen, das du einhalten möchtest.';

  @override
  String budgetRemainingLabel(String amount) {
    return '$amount übrig';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Budget um $amount überschritten';
  }

  @override
  String get budgetCategoriesHeader => 'Limits nach Kategorie';

  @override
  String get budgetLimitAmountLabel => 'Ausgabenlimit';

  @override
  String get budgetRemoveLimit => 'Limit entfernen';

  @override
  String get budgetNoLimitSet => 'Kein Limit';

  @override
  String get budgetTapToSetLimit => 'Tippen, um ein Budget festzulegen';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarViewYear => 'Jahr';

  @override
  String get calendarAddEvent => 'Neuer Termin';

  @override
  String get calendarEditEvent => 'Termin bearbeiten';

  @override
  String get calendarEventTitle => 'Titel';

  @override
  String get calendarEventTitleHint => 'z. B. Miete zahlen, Training...';

  @override
  String get calendarEventTime => 'Uhrzeit';

  @override
  String get calendarPaydayMarker => 'Gehaltstag';

  @override
  String get calendarEventsForDay => 'Termine an diesem Tag';

  @override
  String get calendarMovementsForDay => 'Buchungen an diesem Tag';

  @override
  String get calendarNoEventsDay => 'Keine Termine an diesem Datum.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionFinance => 'Zyklus und Finanzen';

  @override
  String get settingsSectionAppearance => 'Aussehen';

  @override
  String get settingsSectionLanguage => 'Sprache';

  @override
  String get settingsSectionPermissions => 'Berechtigungen';

  @override
  String get settingsSectionAdvanced => 'Erweitert';

  @override
  String get settingsSectionInfo => 'Info';

  @override
  String get settingsCameraRow => 'Kamera';

  @override
  String get settingsGalleryRow => 'Galerie';

  @override
  String get settingsAuthorRow => 'Autor';

  @override
  String get settingsLicenseRow => 'Lizenz';

  @override
  String get settingsSectionDebug => 'Testwerkzeuge (Debug)';

  @override
  String get settingsEditProfile => 'Profil bearbeiten';

  @override
  String get settingsPaydayRow => 'Gehaltstag';

  @override
  String get financeChooseCategory => 'Wähle eine Kategorie';

  @override
  String get financeShowMore => 'Mehr anzeigen';

  @override
  String financeSavedInPeriod(String range) {
    return 'Gespeichert im Zeitraum $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Am $day. jedes Monats';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Geschätztes Monatseinkommen';

  @override
  String get settingsCurrencyRow => 'Währung';

  @override
  String get settingsCategoriesRow => 'Kategorien verwalten';

  @override
  String get settingsThemeMode => 'Helligkeit';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsLanguageRow => 'App-Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsDebugEnabledToast => 'Debug-Modus aktiviert';

  @override
  String get settingsDebugDisabledToast => 'Debug-Modus deaktiviert';

  @override
  String get settingsDebugSeedData => 'Testdaten laden';

  @override
  String get settingsDebugSeedDataSub =>
      'Fügt dem aktiven Zyklus Beispieleinnahmen, -ausgaben und -termine hinzu';

  @override
  String get settingsDebugSeedDone =>
      'Testdaten zum aktiven Zyklus hinzugefügt';

  @override
  String get settingsDebugClearData => 'Buchungen und Kalender leeren';

  @override
  String get settingsDebugClearDataSub =>
      'Entfernt alle gespeicherten Buchungen und Termine';

  @override
  String get settingsDebugClearDone => 'Buchungen und Termine gelöscht';

  @override
  String get settingsDebugResetCategories => 'Standardkategorien zurücksetzen';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Stellt die 12 Einnahmen- und 12 Ausgabenkategorien wieder her';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Standardkategorien wiederhergestellt';

  @override
  String get settingsRestartWizard => 'Ersteinrichtung wiederholen';

  @override
  String get settingsRestartWizardSub =>
      'Profil, Gehaltstag und Vorlieben neu festlegen';

  @override
  String get settingsSectionDataSync => 'Datenabgleich';

  @override
  String get settingsSearchHint => 'Einstellungen durchsuchen...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Keine Einstellung gefunden für „$query“';
  }

  @override
  String get settingsProServerRow => 'Konto und eigener Server';

  @override
  String get settingsProServerRowSub =>
      'Verbinde deinen Server für Abgleich und Sicherungen';

  @override
  String get settingsProServerSubtitle =>
      'Verbinde dein Konto mit einem selbst gehosteten Server, um Daten und Sicherungen zwischen deinen Geräten abzugleichen.';

  @override
  String get settingsProServerUrlLabel => 'Serveradresse';

  @override
  String get settingsProServerTokenLabel => 'Konto / Token';

  @override
  String get settingsProAiRow => 'Anbieter für Kassenbons';

  @override
  String get settingsProAiRowSub =>
      'Wer deine Bons liest: das Handy oder eine KI';

  @override
  String get settingsProAiEyebrow => 'KASSENBONS MIT KI SCANNEN';

  @override
  String get settingsProAiSheetTitle => 'Anbieter für Kassenbons';

  @override
  String get settingsProAiSubtitle =>
      'Du fotografierst den Bon, und die App trägt Betrag, Datum und Geschäft ein. Wähle, wer ihn liest: Du kannst mehrere aktivieren.';

  @override
  String get settingsProUnavailableNotice =>
      'Diese PRO-Funktion ist noch nicht aktiv und kommt mit einem späteren Update.';

  @override
  String get aiConfigureAction => 'Einrichten';

  @override
  String aiConfigureProviderTitle(String provider) {
    return '$provider einrichten';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return '$provider bearbeiten';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'So bekommst du deinen $provider-API-Schlüssel';
  }

  @override
  String get aiKeyGuideGemini =>
      'Der API-Schlüssel ist ein persönlicher Code: Damit nutzt die App Gemini mit deinem Konto. Öffne Google AI Studio, melde dich mit Google an, tippe auf „Create API key“, kopiere den Code und füge ihn hier ein.';

  @override
  String get aiKeyGuideClaude =>
      'Der API-Schlüssel ist ein persönlicher Code: Damit nutzt die App Claude mit deinem Konto. Öffne die Claude Console, geh zu API Keys, erstelle einen Schlüssel und füge ihn hier ein. Der Dienst kostet Geld: Du brauchst Guthaben, und jeder Bon kostet etwas.';

  @override
  String get aiKeyGuideChatGpt =>
      'Der API-Schlüssel ist ein persönlicher Code: Damit nutzt die App ChatGPT mit deinem Konto. Öffne OpenAI Platform, geh zu API Keys, erstelle einen Schlüssel und füge ihn hier ein. Der Dienst kostet Geld: Du brauchst Guthaben, und jeder Bon kostet etwas. Ein ChatGPT-Abo enthält die API nicht.';

  @override
  String get aiGeminiConsentTitle => 'Bedingungen und Datenschutz';

  @override
  String get aiGeminiConsentDataHeading => 'Daten verlassen dein Gerät';

  @override
  String get aiGeminiConsentDataBody =>
      '• Wenn du einen Kassenbon scannst, verlässt das Foto dein Telefon und wird mit deinem persönlichen API-Schlüssel direkt per HTTPS an die Google-Gemini-API gesendet.\n• Die App nutzt keine Zwischenserver: Die ausgelesenen Daten und dein Schlüssel bleiben nur auf deinem Gerät gespeichert.\n• Verdecke vor dem Foto unnötige sensible Angaben (z. B. Kartennummern).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Europäischer Wirtschaftsraum, Schweiz und Vereinigtes Königreich: Laut Googles Bedingungen werden gesendete Fotos und Daten nicht zur Verbesserung seiner Produkte verwendet.\n• Andere Länder: Beim kostenlosen Kontingent kann Google Fotos und Daten zur Verbesserung seiner Produkte und KI-Modelle nutzen, und Menschen können sie lesen.\n• Limits und mögliche Kosten hängen von deinem Google-Konto ab.';

  @override
  String get aiGeminiConsentAcceptButton => 'Akzeptieren und weiter';

  @override
  String get aiRemoveKeyAction => 'API-Schlüssel entfernen';

  @override
  String aiKeySavedToast(String provider) {
    return '$provider-API-Schlüssel gespeichert';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return '$provider-API-Schlüssel entfernt';
  }

  @override
  String get receiptScanButton => 'Kassenbon scannen';

  @override
  String get receiptScanButtonSub =>
      'Liest Betrag, Datum und Geschäft aus Foto oder Galerie';

  @override
  String get receiptScanAnalyzing => 'Kassenbon wird analysiert...';

  @override
  String get receiptScanAnalyzingSub =>
      'Wenn du die App verlässt, bekommst du eine Mitteilung';

  @override
  String get receiptScanConfirmHint =>
      'Daten vom Kassenbon gelesen: Prüfe die Felder und tippe auf Speichern.';

  @override
  String get receiptScanMissingAmountHint =>
      'Die Summe war nicht sicher lesbar: Gib den Betrag ein oder mach ein schärferes Foto.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider hat den API-Schlüssel abgelehnt. Prüfe ihn unter Einstellungen → Erweitert.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Das Anfragelimit von $provider ist erreicht. Versuche es später erneut.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider antwortet nicht: Prüfe die Verbindung und versuche es gleich noch einmal.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Der Kassenbon ist nicht lesbar. Versuche es mit einem schärferen Foto.';

  @override
  String get receiptScanNotifTitle => 'Kassenbon fertig gescannt';

  @override
  String get receiptScanNotifReadyFallback => 'Öffne die App zum Bestätigen';

  @override
  String get receiptScanNotifError =>
      'Der Kassenbon ist nicht lesbar. Öffne die App, um es erneut zu versuchen.';

  @override
  String get settingsOcrRowTitle => 'OCR auf dem Gerät';

  @override
  String get settingsOcrRowSubAndroid =>
      'Das Handy liest den Bon allein. Kostenlos, und das Foto bleibt hier.';

  @override
  String get settingsOcrRowSubIos =>
      'Das Handy liest den Bon allein. Kostenlos, und das Foto bleibt hier.';

  @override
  String get settingsOcrEnhanceTitle => 'Lesbarkeit des Bildes verbessern';

  @override
  String get settingsOcrEnhanceSub =>
      'Richtet das Foto gerade und hellt es auf, damit es besser lesbar ist';

  @override
  String get settingsReceiptEngineTitle => 'Standardanbieter';

  @override
  String get receiptScanButtonSubOcr =>
      'Mach ein Foto: Das Handy trägt Betrag, Datum und Geschäft ein';

  @override
  String get receiptScanAnalyzingOcr => 'Kassenbon wird mit OCR gelesen...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Das macht dein Handy: Das Foto bleibt hier';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Kein lesbarer Text gefunden. Versuche ein schärferes, gut beleuchtetes Foto.';

  @override
  String get settingsSectionCalendar => 'Kalender';

  @override
  String get settingsCalendarSyncRow => 'Gerätekalender';

  @override
  String get settingsCalendarSyncRowSub =>
      'Sieh hier auch deine Termine von Google, iCloud und Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Bald';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Sieh in der App die Termine, die schon auf deinem Handy sind. Neue Termine von hier erscheinen auch in deinem Kalender.';

  @override
  String get calendarSyncNativeExplain =>
      'Einmal erlauben genügt: Du musst dich nicht neu bei deinen Konten anmelden, und es geht auch ohne Internet.';

  @override
  String get calendarSyncGrantButton => 'Gerätekalender verbinden';

  @override
  String get calendarSyncConnectedToast => 'Gerätekalender verbunden';

  @override
  String calendarSyncRefreshedToast(int count) {
    return '$count Termine vom Gerät abgeglichen';
  }

  @override
  String get calendarSyncToggleTitle => 'Gerätekalender abgleichen';

  @override
  String get calendarSyncToggleSub =>
      'Zeigt Termine des Geräts in Kalender und Start';

  @override
  String get calendarSyncVisibleHeading => 'SICHTBARE KALENDER';

  @override
  String get calendarSyncRefreshAction => 'Aktualisieren';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Keine Kalender auf diesem Gerät gefunden. Füge zuerst in den Systemeinstellungen ein Google-, iCloud- oder Outlook-Konto hinzu.';

  @override
  String get calendarSyncDefaultWriteHeading => 'NEUE TERMINE SPEICHERN IN';

  @override
  String get settingsNotificationsRow => 'Mitteilungen';

  @override
  String get settingsNotificationsOn => 'Aktiviert';

  @override
  String get settingsNotificationsOff => 'Aus';

  @override
  String get notificationsEyebrow => 'Mitteilungen';

  @override
  String get notificationsTitle => 'Behalte deinen Zyklus im Blick';

  @override
  String get notificationsSubtitle =>
      'Ein Hinweis am Gehaltstag und wenn ein Kassenbon fertig ist. Sonst nichts.';

  @override
  String get notificationsBenefitPayday =>
      'Hinweis am Gehaltstag, wenn ein neuer Zyklus beginnt';

  @override
  String get notificationsAllowButton => 'Mitteilungen aktivieren';

  @override
  String get notificationsDisableButton => 'Mitteilungen deaktivieren';

  @override
  String get notificationsActiveBadge => 'Mitteilungen aktiviert';

  @override
  String get notificationsLaterButton => 'Nicht jetzt';

  @override
  String get notificationsDontAskAgainButton => 'Nicht mehr fragen';

  @override
  String get permissionDisableInApp => 'Berechtigung deaktivieren';

  @override
  String get permissionOpenSystemSettings => 'Geräteeinstellungen öffnen';

  @override
  String get settingsUpdatesSection => 'Updates';

  @override
  String get settingsUpdatesRow => 'App-Updates';

  @override
  String get settingsUpdatesRowSub => 'Nach neuen Android-Versionen suchen';

  @override
  String get settingsUpdatesChannel => 'Stabiler Kanal';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Neue Version verfügbar: v$version (Build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Die Suche nach Updates ist gerade nicht möglich';

  @override
  String get wizardStepPasscodeTitle => 'Mit einem Code schützen';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Lege jetzt einen 4- oder 6-stelligen Code fest oder überspringe das und richte ihn später unter Sicherheit ein.';

  @override
  String get wizardStepAiTitle => 'Scanne deine Kassenbons';

  @override
  String get wizardStepAiSubtitle =>
      'Fotografiere den Kassenbon und die Ausgabe füllt sich von selbst aus.';

  @override
  String get wizardAiSlide1Title => 'Fotografieren und fertig';

  @override
  String get wizardAiSlide1Body =>
      'Fotografiere einen Kassenbon oder wähle einen aus der Galerie: Summe, Datum, Uhrzeit und Geschäft füllen sich von selbst aus.';

  @override
  String get wizardAiSlide2Title =>
      'Genauer gewünscht? Nutze künstliche Intelligenz';

  @override
  String get wizardAiSlide2Body =>
      'Ein Dienst wie Gemini, Claude oder ChatGPT kann den Bon statt des Handys lesen. Du brauchst einen API-Schlüssel: einen persönlichen Code, den du auf deren Website erstellst und hier einfügst.';

  @override
  String get wizardAiSlide3Title => 'Volle Kontrolle, schnelle Bestätigung';

  @override
  String get wizardAiSlide3Body =>
      'Vor dem Speichern prüfst du die Daten immer selbst. Unter Einstellungen → Erweitert kannst du den Dienst jederzeit wechseln oder ausschalten.';

  @override
  String get wizardReceiptsEyebrow => 'KASSENBONS';

  @override
  String get wizardOcrSlideTitle => 'Alles auf dem Telefon, ohne Schlüssel';

  @override
  String get wizardOcrSlideBody =>
      'Das Telefon erkennt den gedruckten Text auf dem Kassenbon und findet Summe, Datum und Geschäft. Das Foto wird an niemanden gesendet.';

  @override
  String get ocrIntroTitle => 'So funktioniert OCR';

  @override
  String get ocrIntroBody =>
      'OCR bedeutet optische Zeichenerkennung: Das Telefon verwandelt den Text eines Fotos in Wörter und Zahlen, die die App nutzen kann.';

  @override
  String get ocrIntroStep1 =>
      'Du fotografierst den Kassenbon oder wählst einen aus der Galerie.';

  @override
  String get ocrIntroStep2 =>
      'Das Telefon liest den Text und die App sucht Summe, Datum und Geschäft.';

  @override
  String get ocrIntroStep3 => 'Du prüfst die Daten und speicherst die Ausgabe.';

  @override
  String get ocrIntroNote =>
      'Es ist kostenlos und das Foto wird auf dem Telefon gelesen. Bei verblassten oder zerknitterten Kassenbons kann es Fehler geben: KI ist dann meist genauer.';

  @override
  String get ocrIntroActivate => 'OCR aktivieren';

  @override
  String get ocrIntroEnabled => 'OCR ist aktiv';

  @override
  String get ocrIntroDeactivate => 'OCR deaktivieren';

  @override
  String get wizardProvidersActive => 'Aktive Anbieter';

  @override
  String get wizardOcrRowSub => 'Das macht dein Handy, kostenlos';

  @override
  String get securityNotifDetailsRow => 'Inhalt der Mitteilungen anzeigen';

  @override
  String get securityNotifDetailsSub =>
      'Wenn aus, fehlen Betrag und Geschäft in den Mitteilungen';

  @override
  String get securitySectionTitle => 'Sicherheit';

  @override
  String get securityPasscodeRow => 'Codesperre';

  @override
  String get securityPasscodeActive => 'Code aktiviert';

  @override
  String get securityPasscodeNotSet => 'Kein Code festgelegt';

  @override
  String get securitySetPasscode => 'Code festlegen';

  @override
  String get securityChangePasscode => 'Code ändern';

  @override
  String get securityRemovePasscode => 'Code entfernen';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Lege einen $digits-stelligen Code fest';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits Stellen';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Aktuellen Code eingeben';

  @override
  String get securityVerifyToRemoveTitle =>
      'Code eingeben, um ihn zu entfernen';

  @override
  String get securityTimeoutRow => 'Code anfordern';

  @override
  String get securityTimeoutImmediate => 'Sofort';

  @override
  String get securityTimeout1Min => 'Nach 1 Minute';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Nach $minutes Minuten';
  }

  @override
  String get securityConfirmPinTitle => 'Code bestätigen';

  @override
  String get securityEnterPinTitle => 'Code eingeben';

  @override
  String get securityPinWrong => 'Falscher Code, versuche es erneut';

  @override
  String get securityPinMismatch => 'Die Codes stimmen nicht überein';

  @override
  String get securityPasscodeSavedToast => 'Code gespeichert';

  @override
  String get securityPasscodeRemovedToast => 'Code entfernt';

  @override
  String get securityBiometricLabel => 'Biometrisch entsperren';

  @override
  String get securityFingerprintLabel => 'Fingerabdruck';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Richte zuerst in den Geräteeinstellungen einen Fingerabdruck oder ein Gesicht ein';

  @override
  String get securityBiometricSub =>
      'Entsperre die App schnell mit Gesicht oder Fingerabdruck';

  @override
  String get securityBiometricReason =>
      'Bestätige deine Identität, um Diamond-Aevum zu entsperren';

  @override
  String get securityShakeToHideRow => 'Schütteln, um Beträge auszublenden';

  @override
  String get securityShakeToHideSub =>
      'Schaut jemand zu? Schüttle das Handy, und die Beträge verschwinden. Schüttle noch einmal, um sie zu sehen.';

  @override
  String get securityHideAmountsRow => 'Beträge ausblenden';

  @override
  String get securityHideAmountsSub => 'Statt der Zahlen siehst du Punkte';

  @override
  String get exportRowTitle => 'Daten exportieren';

  @override
  String get exportRowSub =>
      'Speichere eine Kopie deiner Buchungen, zu öffnen mit Excel';

  @override
  String get importRowTitle => 'Daten importieren';

  @override
  String get importRowSub =>
      'Hol Buchungen aus einer anderen App, von der Bank oder aus Excel';

  @override
  String get exportSheetTitle => 'Buchungen exportieren';

  @override
  String get exportFormatLabel => 'Dateiformat';

  @override
  String get exportPeriodLabel => 'Zeitraum';

  @override
  String get exportRange30 => 'Letzte 30 Tage';

  @override
  String get exportRange60 => 'Letzte 60 Tage';

  @override
  String get exportRange365 => 'Letzte 365 Tage';

  @override
  String get exportRangeAll => 'Alles';

  @override
  String get exportRangeCustom => 'Benutzerdefiniert';

  @override
  String get exportDateFrom => 'Von';

  @override
  String get exportDateTo => 'Bis';

  @override
  String exportCountPreview(int count) {
    return '$count Buchungen für den Export ausgewählt';
  }

  @override
  String get exportActionButton => 'Datei exportieren';

  @override
  String get exportNoTransactions => 'Keine Buchungen im gewählten Zeitraum.';

  @override
  String exportSuccessMessage(int count) {
    return '$count Buchungen exportiert';
  }

  @override
  String importSuccessMessage(int count) {
    return '$count Buchungen importiert';
  }

  @override
  String get avatarPickerTitle => 'Profilfoto';

  @override
  String get avatarChangePhoto => 'Profilfoto ändern';

  @override
  String get avatarChooseGallery => 'Galerie';

  @override
  String get avatarTakePhoto => 'Foto aufnehmen';

  @override
  String get avatarCameraErrorToast =>
      'Die Kamera lässt sich auf diesem Gerät nicht öffnen';

  @override
  String get debugLogsTitle => 'Systemprotokolle';

  @override
  String get debugLogsSub =>
      'Lokal gespeicherte Protokolle ansehen und exportieren';

  @override
  String get debugLogsExportAction => 'Exportieren';

  @override
  String get debugLogsClearAction => 'Protokolle löschen';

  @override
  String get debugLogsExportedToast => 'Protokolldatei exportiert';

  @override
  String get debugLogsClearedToast => 'Protokolle gelöscht';

  @override
  String get debugLogsEmpty => 'Keine Protokolle für den gewählten Filter';

  @override
  String get debugDistributionTitle => 'Android-Kanal (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simuliert die eigenständige APK oder die Google-Play-Version';

  @override
  String get debugPlayIntro => 'Startanimation abspielen';

  @override
  String get debugPlayIntroSub =>
      'Zeigt die Animation des ersten Starts, ohne deine Daten zu ändern';

  @override
  String get debugTestUpdatePrompt => 'Update-Hinweis testen';

  @override
  String get debugTestUpdatePromptSub =>
      'Vorschau des Hinweises für die aktive Plattform und den Kanal';

  @override
  String get updatePromptTitle => 'Update verfügbar';

  @override
  String get updatePromptIosBody =>
      'Eine neue Version von Diamond-Aevum ist verfügbar. Aktualisiere die App, um die neuesten Funktionen und Verbesserungen zu erhalten.';

  @override
  String get updatePromptPlayStoreBody =>
      'Eine neue Version von Diamond-Aevum ist bei Google Play verfügbar. Aktualisiere die App über den Store.';

  @override
  String get updatePromptStandaloneBody =>
      'Eine neue Version ist verfügbar. Du kannst sie direkt in der App herunterladen und installieren.';

  @override
  String get updateStandaloneDownloadAction => 'Laden und aktualisieren';

  @override
  String get updateInstallNowAction => 'Update installieren';

  @override
  String get updateStandaloneReadyBody =>
      'APK geladen: bereit zur Installation.';

  @override
  String get updateChangelogTitle => 'Neuigkeiten';

  @override
  String get updateDownloadFailed =>
      'Download fehlgeschlagen. Versuche es später erneut.';

  @override
  String get updateInstallPermissionToast =>
      'Erlaube Installationen aus dieser Quelle und tippe dann erneut auf Installieren.';

  @override
  String get permissionCameraGrantedToast => 'Kamerazugriff aktiviert';

  @override
  String get permissionCameraDeniedToast => 'Kamerazugriff verweigert';

  @override
  String get permissionGalleryGrantedToast => 'Fotozugriff aktiviert';

  @override
  String get permissionGalleryDeniedToast => 'Fotozugriff verweigert';

  @override
  String get avatarResetDefault => 'Standard';

  @override
  String get avatarTabMesh => 'Farbverläufe';

  @override
  String get avatarTabPalettes => 'Farbpaletten';

  @override
  String get avatarCropSquareTitle => 'Quadratischer Zuschnitt 1:1';

  @override
  String get avatarCropSquareHint =>
      'Zoome oder ziehe im Quadrat: Im Profil erscheint das Foto rund.';

  @override
  String get settingsThemesLightGroup => 'Helle Designs';

  @override
  String get settingsThemesDarkGroup => 'Dunkle Designs';

  @override
  String get settingsThemesShowMore => 'Mehr anzeigen';

  @override
  String get settingsThemesShowLess => 'Weniger anzeigen';

  @override
  String get themeClassicWhite => 'Klassisch Weiß';

  @override
  String get themeClassicDark => 'Klassisch Dunkel';

  @override
  String get themeLightPorcelain => 'Porzellan';

  @override
  String get themeLightGlacier => 'Gletscher';

  @override
  String get themeLightCashmere => 'Kaschmir';

  @override
  String get themeLightRoseQuartz => 'Rosenquarz';

  @override
  String get themeLightBotanical => 'Botanisch';

  @override
  String get themeLightBordeaux => 'Elfenbein-Rubin';

  @override
  String get themeLightPeachAqua => 'Pfirsich-Salbei';

  @override
  String get themeLightSkyCream => 'Himmelscreme';

  @override
  String get themeDarkObsidian => 'Bernsteinschiefer';

  @override
  String get themeDarkNightfall => 'Mitternacht';

  @override
  String get themeDarkPinewood => 'Kiefernwald';

  @override
  String get themeDarkVelvetPlum => 'Nachtrubin';

  @override
  String get themeDarkTwilight => 'Lavendel';

  @override
  String get themeDarkMochaGold => 'Champagner';

  @override
  String get themeDarkCobalt => 'Kobalt';

  @override
  String get themeDarkEmerald => 'Smaragd';

  @override
  String get settingsUpdatesAutoCheck => 'Automatische Prüfung';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Beim Öffnen sagt dir die App, ob es eine neue Version gibt';

  @override
  String get settingsUpdatesCheckNow => 'Nach Updates suchen';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum ist aktuell';

  @override
  String get catIncSalary => 'Gehalt';

  @override
  String get catIncGifts => 'Geschenke';

  @override
  String get catIncOtherIncome => 'Andere Einnahmen';

  @override
  String get catIncLoan => 'Darlehen';

  @override
  String get catIncParentalLeave => 'Elternzeit';

  @override
  String get catIncInsurance => 'Versicherungsleistung';

  @override
  String get catIncRefunds => 'Erstattungen';

  @override
  String get catIncSales => 'Verkäufe';

  @override
  String get catIncInvestments => 'Investitionen';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Mieteinnahmen';

  @override
  String get catIncOther => 'Sonstiges';

  @override
  String get catExpGroceries => 'Lebensmittel';

  @override
  String get catExpHome => 'Zuhause';

  @override
  String get catExpLeisure => 'Freizeit';

  @override
  String get catExpHealth => 'Gesundheit';

  @override
  String get catExpShopping => 'Shopping';

  @override
  String get catExpTransport => 'Verkehr';

  @override
  String get catExpStudy => 'Bildung';

  @override
  String get catExpGifts => 'Geschenke';

  @override
  String get catExpBeauty => 'Schönheit';

  @override
  String get catExpWork => 'Arbeit';

  @override
  String get catExpOther => 'Sonstiges';

  @override
  String get catExpFuel => 'Kraftstoff';

  @override
  String get settingsSectionPrivacy => 'Datenschutz';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Datenschutzerklärung';

  @override
  String get privacyRowSub => 'Welche Daten die App nutzt und wohin sie gehen';

  @override
  String get legalNotesRowTitle => 'Rechtliche Hinweise';

  @override
  String get legalNotesRowSub =>
      'Geld, Kassenbons und Marken: was du wissen solltest';

  @override
  String get legalUpdated => 'Letzte Aktualisierung: 1. Januar 2027';

  @override
  String get legalStorageTitle => 'Deine Daten bleiben auf dem Gerät';

  @override
  String get legalStorageBody =>
      'Profil, Buchungen, Budgets, Kategorien, Termine und Vorlieben werden nur auf diesem Gerät gespeichert. Der Entwickler hat keine Server, die sie empfangen, kann sie nicht sehen und sammelt sie nicht. Dein Code (als Hash) und deine API-Schlüssel liegen im sicheren Speicher des Systems.';

  @override
  String get legalNetworkTitle =>
      'Wann die App sich mit dem Internet verbindet';

  @override
  String get legalNetworkBody =>
      '• Updates: Die App liest eine Versionsdatei von GitHub und lädt von dort, wenn du es möchtest, das Update. GitHub erhält technische Daten wie deine IP-Adresse.\n• Scannen mit Gemini, Claude oder ChatGPT, nur wenn du es aktivierst: Das Foto des Kassenbons wird mit deinem API-Schlüssel an Google, Anthropic oder OpenAI gesendet.\n• Lokales Modell, nur wenn du es aktivierst: Das Foto wird an die von dir eingegebene Adresse gesendet.\n• OCR auf Android-Geräten: Foto und Text werden auf dem Telefon verarbeitet, aber Googles Komponente ML Kit sendet technische Nutzungs- und Leistungsdaten an Google. Auf dem iPhone nutzt die Erkennung Apple Vision auf dem Gerät.\n• Aktive Nutzer, nur wenn du zustimmst: Einmal am Tag meldet die App der Website des Entwicklers, dass sie geöffnet wurde, und beim ersten Mal, dass es eine neue Installation ist. Sie sendet keine Kennungen und keine deiner Inhalte: Die Website speichert nur die Gesamtzahl der Öffnungen pro Tag. Wie bei jeder Verbindung erhält Cloudflare, wo die Website liegt, die IP-Adresse; der Entwickler speichert sie nicht.\n• Feedback, nur wenn du auf Senden tippst: Dieselbe Website erhält deine Nachricht, deine E-Mail-Adresse, falls du sie angibst, die Sprache, die App-Version und das System.';

  @override
  String get legalPermissionsTitle => 'Berechtigungen';

  @override
  String get legalPermissionsBody =>
      'Kamera, Fotos, Kalender, Mitteilungen und Biometrie sind freiwillig und werden nur für die jeweiligen Funktionen genutzt. Die App erhält nie Daten deines Fingerabdrucks oder Gesichts. Du kannst Berechtigungen jederzeit in den Systemeinstellungen widerrufen.';

  @override
  String get legalRightsTitle => 'Du bestimmst über deine Daten';

  @override
  String get legalRightsBody =>
      'Du kannst deine Daten in der App ändern, Buchungen als CSV oder Excel exportieren und alles löschen unter Einstellungen → Gefahrenbereich → Alle Daten löschen. Für Daten bei Google, Anthropic, OpenAI oder GitHub gelten deren eigene Richtlinien.';

  @override
  String get legalFinanceTitle => 'Keine Finanzberatung';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum ist ein Werkzeug für persönliche Aufzeichnungen. Es bietet keine Finanz-, Steuer-, Buchhaltungs- oder Anlageberatung, verbindet sich nicht mit Bankkonten und bewegt kein Geld.';

  @override
  String get legalReceiptsTitle => 'Kassenbons und automatisches Lesen';

  @override
  String get legalReceiptsBody =>
      'Von KI oder OCR gelesene Werte können falsch sein: Prüfe sie immer vor dem Speichern. Der Scan ersetzt nicht das Original: Bewahre es auf, wenn du es für Garantie, Abzüge oder steuerliche Pflichten brauchst.';

  @override
  String get legalTrademarksTitle => 'Marken';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple und die anderen Namen und Logos gehören ihren jeweiligen Inhabern. Diamond-Aevum ist ein unabhängiges Projekt und weder mit ihnen verbunden noch von ihnen anerkannt.';

  @override
  String get legalContactTitle => 'Kontakt';

  @override
  String get legalContactBody =>
      'Bei Fragen nutze „Feedback senden“ unter Einstellungen → Feedback: Die Nachricht geht privat an den Entwickler. Du kannst auch ein Issue auf GitHub eröffnen, dort ist es aber öffentlich: Gib keine persönlichen Daten an.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Projekt auf GitHub öffnen';

  @override
  String get licensesRowTitle => 'Open-Source-Lizenzen';

  @override
  String get licensesRowSub => 'Schrift Inter, Flutter und Bibliotheken';

  @override
  String get settingsSectionDanger => 'Gefahrenbereich';

  @override
  String get eraseRowTitle => 'Alle Daten löschen';

  @override
  String get eraseRowSub => 'Alles löschen und neu beginnen';

  @override
  String get eraseConfirmTitle => 'Alle Daten löschen?';

  @override
  String get eraseConfirmBody =>
      'Profil, Buchungen, Budgets, Kategorien, App-Termine, Foto, Code, API-Schlüssel, Vorlieben und Protokolle werden von diesem Gerät gelöscht.\n\nExportierte Dateien und Termine in den Kalendern des Telefons bleiben erhalten. Wenn du eine Kopie möchtest, exportiere zuerst deine Daten.';

  @override
  String get eraseVerifyTitle => 'Code eingeben, um die Daten zu löschen';

  @override
  String get eraseFinalTitle => 'Das kann nicht rückgängig gemacht werden';

  @override
  String get eraseFinalBody =>
      'Deine Daten lassen sich nicht wiederherstellen. Möchtest du sie endgültig löschen?';

  @override
  String get eraseFinalAction => 'Alles löschen';

  @override
  String get currencyCommonHeading => 'AM HÄUFIGSTEN';

  @override
  String get currencyAllHeading => 'ALLE WÄHRUNGEN';

  @override
  String get currencySearchHint => 'Währung oder Land suchen';

  @override
  String get currencySearchEmpty => 'Keine Währung gefunden.';

  @override
  String get currencyNoConversionNote =>
      'Bereits gespeicherte Beträge werden nicht umgerechnet.';

  @override
  String get calendarTypeEvent => 'Termin';

  @override
  String get calendarTypeChecklist => 'Checkliste';

  @override
  String get calendarTypeEventSub =>
      'Wird im Kalender des Telefons gespeichert, mit Hinweis.';

  @override
  String get calendarTypeChecklistSub =>
      'Bleibt nur in dieser App und lässt sich abhaken. Sendet keine Hinweise.';

  @override
  String get calendarReminderRow => 'Hinweis';

  @override
  String get calendarReminderNone => 'Keiner';

  @override
  String get calendarReminderAtTime => 'Zur Uhrzeit des Termins';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count Min. vorher';
  }

  @override
  String get calendarReminderHourBefore => '1 Stunde vorher';

  @override
  String get calendarReminderDayBefore => '1 Tag vorher';

  @override
  String get calendarReminderDayBeforeAt9 => 'Am Vortag, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Im Kalender $name gespeichert';
  }

  @override
  String get calendarErrorPermission =>
      'Um den Termin auf dem Telefon zu speichern, braucht die App Zugriff auf den Kalender. Erlaube ihn oder wähle Checkliste.';

  @override
  String get calendarErrorSave =>
      'Der Kalender des Telefons hat die Änderung nicht angenommen. Versuche es erneut oder ändere sie in der Kalender-App.';

  @override
  String get betaDialogTitle => 'Beta-Version';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum ist noch in Entwicklung: Manches kann sich ändern oder nicht perfekt funktionieren. Exportiere zur Sicherheit ab und zu deine Daten in den Einstellungen.';

  @override
  String get aiKeyCheckingTitle => 'Schlüssel wird geprüft…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Eine kleine Testanfrage geht an $provider.';
  }

  @override
  String get aiKeyWorkingTitle => 'Der Schlüssel funktioniert';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider hat geantwortet. Du kannst jetzt Kassenbons scannen.';
  }

  @override
  String get aiKeyQuotaTitle => 'Gültiger Schlüssel, Limit erreicht';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company erkennt den Schlüssel, aber die verfügbaren Anfragen sind vorerst aufgebraucht. Er wurde gespeichert: Versuche es später erneut.';
  }

  @override
  String get aiKeyRejectedTitle => 'Der Schlüssel funktioniert nicht';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company hat ihn abgelehnt, deshalb wurde er nicht gespeichert. Prüfe, ob du ihn vollständig kopiert hast.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Prüfung nicht möglich';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider hat nicht geantwortet. Prüfe die Verbindung und versuche es erneut.';
  }

  @override
  String get aiKeyFixAction => 'Schlüssel korrigieren';

  @override
  String get aiKeyRetryAction => 'Erneut versuchen';

  @override
  String get aiKeySaveAnywayAction => 'Ohne Prüfung speichern';

  @override
  String get checklistNewTitle => 'Neue Checkliste';

  @override
  String get checklistEditTitle => 'Checkliste bearbeiten';

  @override
  String get checklistTitleHint => 'Z. B. Einkauf, offene Rechnungen...';

  @override
  String get checklistItemsLabel => 'Punkte';

  @override
  String checklistItemHint(int number) {
    return 'Punkt $number';
  }

  @override
  String get checklistAddItem => 'Punkt hinzufügen';

  @override
  String get paydayReminderRow => 'Gehaltshinweis';

  @override
  String get paydayReminderRowSub => 'Gegen 9:00 an deinem Gehaltstag';

  @override
  String get paydayReminderTitle => 'Heute ist Gehaltstag';

  @override
  String get paydayReminderBody =>
      'Ein neuer Zeitraum beginnt. Trag dein Gehalt ein, sobald es da ist.';

  @override
  String get notificationsBenefitReceipt =>
      'Hinweis, wenn ein Kassenbon gelesen wurde';

  @override
  String get paydaySnoozeAction => 'Heute Abend erinnern';

  @override
  String get paydaySnoozedLabel => 'Ich erinnere dich heute Abend gegen 20:00.';

  @override
  String get paydayCardAdd => 'Einnahme eintragen';

  @override
  String get paydayEveningTitle => 'Ist dein Gehalt da?';

  @override
  String get paydayEveningBody => 'Wenn ja, trag die Einnahme ein.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Wenn du einen Kassenbon scannst, verlässt das Foto dein Telefon und wird mit deinem persönlichen API-Schlüssel direkt per HTTPS an die API von Anthropic gesendet.\n• Die App nutzt keine Zwischenserver: Die ausgelesenen Daten und dein Schlüssel bleiben nur auf deinem Gerät gespeichert.\n• Verdecke vor dem Foto unnötige sensible Angaben (z. B. Kartennummern).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'So verwendet $company deine Fotos';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Laut den Geschäftsbedingungen von Anthropic werden über die API gesendete Daten nicht zum Training der Modelle verwendet, außer du stimmst zu.\n• Anthropic bewahrt sie normalerweise 30 Tage auf, länger nur in besonderen Fällen wie gesetzlichen Pflichten oder Missbrauch.\n• Der Dienst ist kostenpflichtig: Die Kosten werden deinem Anthropic-Konto berechnet.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Wenn du einen Kassenbon scannst, verlässt das Foto dein Telefon und wird mit deinem persönlichen API-Schlüssel direkt per HTTPS an die API von OpenAI gesendet.\n• Die App nutzt keine Zwischenserver: Die ausgelesenen Daten und dein Schlüssel bleiben nur auf deinem Gerät gespeichert.\n• Verdecke vor dem Foto unnötige sensible Angaben (z. B. Kartennummern).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Laut den Geschäftsbedingungen von OpenAI werden über die API gesendete Daten nicht zum Training der Modelle verwendet, außer du stimmst zu.\n• OpenAI bewahrt sie normalerweise 30 Tage auf, länger nur in besonderen Fällen wie gesetzlichen Pflichten oder Missbrauch.\n• Der Dienst ist kostenpflichtig: Die Kosten werden deinem OpenAI-Konto berechnet.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Bedingungen von $company lesen';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Ich bin mindestens 18 Jahre alt, akzeptiere die Bedingungen von $company und verstehe, dass Fotos der Kassenbons von meinem Gerät an $company gesendet werden.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return '$provider aktivieren';
  }

  @override
  String get aiKeyNoCreditTitle => 'Gültiger Schlüssel, kein Guthaben';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company erkennt den Schlüssel, aber dein Konto hat kein Guthaben. Er wurde gespeichert: Lade Guthaben auf, um zu scannen.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Das Guthaben deines $company-Kontos ist aufgebraucht. Lade es auf oder wähle einen anderen Anbieter.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Das Modell ist auf dem Server nicht mehr verfügbar oder kann keine Bilder lesen. Prüfe es unter Einstellungen → Erweitert.';

  @override
  String get localModelName => 'Lokales Modell';

  @override
  String get localModelShort => 'Lokal';

  @override
  String get localModelRowSub => 'Für Profis: eine KI auf deinem Computer';

  @override
  String get localModelIntro =>
      'Nutze ein Modell, das auf deinem Computer, Server oder Telefon läuft. Das Foto geht nur an die Adresse, die du hier eingibst.';

  @override
  String get localModelHelp =>
      'Funktioniert mit Ollama, LM Studio, llama.cpp und anderen Programmen, die mit der OpenAI-API kompatibel sind. Das Modell muss Bilder lesen können. Telefon und Computer müssen im selben Netzwerk sein, und das Programm muss Verbindungen aus dem Netzwerk annehmen (in Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Serveradresse';

  @override
  String get localModelKeyLabel => 'API-Schlüssel (optional)';

  @override
  String get localModelModelLabel => 'Modell';

  @override
  String get localModelModelHint => 'Name des Modells';

  @override
  String get localModelFindAction => 'Modelle suchen';

  @override
  String get localModelNoneFound =>
      'Der Server antwortet, hat aber keine Modelle. Lade eines herunter oder gib den Namen ein.';

  @override
  String get localModelAddressInvalid =>
      'Ungültige Adresse. Beispiel: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Außerhalb deines Heimnetzes ist eine https-Adresse nötig, sonst würden die Fotos ungeschützt übertragen.';

  @override
  String get localModelCheckingTitle => 'Modell wird getestet…';

  @override
  String get localModelCheckingBody =>
      'Der erste Start kann ein paar Minuten dauern.';

  @override
  String get localModelWorkingTitle => 'Das Modell funktioniert';

  @override
  String get localModelFailedTitle => 'Das Modell antwortet nicht richtig';

  @override
  String get localModelUnreachableTitle => 'Server nicht erreichbar';

  @override
  String get localModelUnreachableBody =>
      'Prüfe, ob das Programm läuft, die Adresse stimmt und das Telefon im selben Netzwerk ist.';

  @override
  String get localModelKeyRejected =>
      'Der Server hat den API-Schlüssel abgelehnt.';

  @override
  String get localModelMissing =>
      'Der Server kennt dieses Modell nicht. Prüfe den Namen oder die Adresse.';

  @override
  String get localModelNoVision =>
      'Dieses Modell kann keine Bilder lesen. Wähle eines, das es kann.';

  @override
  String get localModelIncompatible =>
      'Der Server hat auf eine Weise geantwortet, die die App nicht versteht.';

  @override
  String get localModelFixAction => 'Angaben bearbeiten';

  @override
  String get localModelRemoveAction => 'Modell entfernen';

  @override
  String get localModelSavedToast => 'Lokales Modell gespeichert';

  @override
  String get localModelRemovedToast => 'Lokales Modell entfernt';

  @override
  String get importTitle => 'Buchungen importieren';

  @override
  String get importReading => 'Datei wird gelesen…';

  @override
  String get importSaving => 'Buchungen werden gespeichert…';

  @override
  String importFoundTitle(int count) {
    return '$count Buchungen zum Importieren';
  }

  @override
  String get importNothingTitle => 'Nichts Neues zu importieren';

  @override
  String importPeriod(String start, String end) {
    return 'Vom $start bis $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Einnahmen ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Ausgaben ($count)';
  }

  @override
  String get importSkippedTitle => 'Ausgelassene Zeilen';

  @override
  String get importSkippedDuplicates => 'Bereits in der App';

  @override
  String get importSkippedTransfers => 'Umbuchungen zwischen deinen Konten';

  @override
  String get importSkippedUnfinished => 'Ausstehend, storniert oder abgelehnt';

  @override
  String get importSkippedUnreadable =>
      'Ohne gültiges Datum oder gültigen Betrag';

  @override
  String get importForeignTitle => 'Beträge in anderen Währungen einbeziehen';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count Buchungen in $currencies. Die Zahl bleibt gleich, ohne Umrechnung.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Fehlende Kategorien anlegen ($count)';
  }

  @override
  String get importMonthFirst => 'Der Monat steht vor dem Tag';

  @override
  String get importMonthFirstSub =>
      'Die Daten in dieser Datei lassen sich auf zwei Arten lesen: Prüfe den Zeitraum oben.';

  @override
  String get importColumnsTitle => 'Spalten der Datei';

  @override
  String get importColumnsHint =>
      'Wenn etwas nicht stimmt, tippe auf einen Eintrag und wähle die richtige Spalte.';

  @override
  String get importColumnsNeeded =>
      'Nicht alle Spalten wurden erkannt. Wähle mindestens Datum und Betrag.';

  @override
  String get importColumnNone => 'Keine';

  @override
  String importColumnNumber(int number) {
    return 'Spalte $number';
  }

  @override
  String get importFieldDate => 'Datum';

  @override
  String get importFieldAmount => 'Betrag';

  @override
  String get importFieldIncome => 'Betrag der Einnahmen';

  @override
  String get importFieldExpense => 'Betrag der Ausgaben';

  @override
  String get importFieldType => 'Einnahme oder Ausgabe';

  @override
  String get importFieldCategory => 'Kategorie';

  @override
  String get importFieldNote => 'Notiz';

  @override
  String get importFieldCurrency => 'Währung';

  @override
  String get importAction => 'Importieren';

  @override
  String get importDoneTitle => 'Import abgeschlossen';

  @override
  String get importErrorTitle => 'Die Datei ist nicht lesbar';

  @override
  String get importErrorOldExcel =>
      'Das ist eine alte Excel-Datei (.xls) oder sie ist mit einem Passwort geschützt. Öffne sie mit Excel, Google Tabellen oder LibreOffice, speichere sie als .xlsx oder CSV und versuche es erneut.';

  @override
  String get importErrorEmpty => 'Die Datei ist leer oder größer als 20 MB.';

  @override
  String get importErrorUnreadable =>
      'Der Inhalt ist keine Tabelle, die die App kennt. Nötig ist eine CSV-, Excel- (.xlsx) oder OpenDocument-Datei (.ods).';

  @override
  String get feedbackRowTitle => 'Feedback senden';

  @override
  String get feedbackRowSub =>
      'Melde ein Problem oder schlage eine Funktion vor';

  @override
  String get languageSearchHint => 'Sprache suchen';

  @override
  String get languageSearchEmpty => 'Keine Sprache gefunden.';

  @override
  String get amountsHiddenToast => 'Daten ausgeblendet';

  @override
  String get amountsShownToast => 'Daten sichtbar';

  @override
  String get helpRowTitle => 'So funktioniert die App';

  @override
  String get helpRowSub => 'Das Wichtigste, einfach erklärt';

  @override
  String get helpCycleTitle => 'Von Gehalt zu Gehalt';

  @override
  String get helpCycleBody =>
      'Wähle den Tag, an dem du bezahlt wirst. Ist es der 27., geht der Monat für die App vom 27. bis zum 26. Der große Betrag unter Start ist das, was dir bleibt: Einnahmen minus Ausgaben.';

  @override
  String get helpMoneyTitle => 'Einnahmen und Ausgaben';

  @override
  String get helpMoneyBody =>
      'Tippe unter Finanzen auf Hinzufügen und schreib, was du ausgegeben oder bekommen hast. Unter Diagramm siehst du, wohin das Geld geht, und kannst für jede Kategorie ein Limit setzen.';

  @override
  String get helpReceiptsTitle => 'Kassenbons';

  @override
  String get helpReceiptsBody =>
      'Fotografiere einen Bon, und die App versucht, Betrag, Datum und Geschäft einzutragen. Sie kann sich irren: Prüfe immer vor dem Speichern.';

  @override
  String get helpCalendarTitle => 'Termine und Listen';

  @override
  String get helpCalendarBody =>
      'Unter Kalender siehst du, was du jeden Tag ausgegeben hast, notierst Termine und machst Listen zum Abhaken.';

  @override
  String get helpDataTitle => 'Wo deine Daten sind';

  @override
  String get helpDataBody =>
      'Nur auf diesem Handy, ohne Konto. Verlierst du das Handy oder löschst die App, sind auch die Daten weg: Sichere ab und zu eine Kopie mit „Daten exportieren“.';

  @override
  String get usageRowTitle => 'Zählung aktiver Nutzer';

  @override
  String get usageRowSub => 'Zählt, wer die App nutzt, ohne Namen und Beträge';

  @override
  String get usageStepTitle => 'Dürfen wir dich als Nutzer der App mitzählen?';

  @override
  String get usageStepSubtitle =>
      'So wissen wir, wie viele Menschen Diamond-Aevum nutzen. Mehr nicht.';

  @override
  String get usageSentTitle => 'Was einmal am Tag gesendet wird';

  @override
  String get usageSentBody =>
      'Nur, dass die App geöffnet wurde, und beim ersten Mal, dass es eine neue Installation ist.';

  @override
  String get usageNotSentTitle => 'Was nicht gesendet wird';

  @override
  String get usageNotSentBody =>
      'Name, E-Mail, Beträge, Buchungen, Termine und was du in der App machst.';

  @override
  String get usageChangeNote =>
      'Du kannst es jederzeit unter Einstellungen → Datenschutz ändern.';

  @override
  String get usageAccept => 'Ja, zählt mich mit';

  @override
  String get usageDecline => 'Nein, danke';

  @override
  String get feedbackIntro => 'Deine Nachricht geht privat an den Entwickler.';

  @override
  String get feedbackMessageLabel => 'Nachricht';

  @override
  String get feedbackMessageHint =>
      'Was funktioniert nicht oder was wünschst du dir?';

  @override
  String get feedbackEmailLabel => 'E-Mail';

  @override
  String get feedbackEmailHint => 'Nur, wenn du eine Antwort möchtest';

  @override
  String feedbackAttached(String details) {
    return 'Mit der Nachricht werden auch Sprache, App-Version und System gesendet: $details.';
  }

  @override
  String get feedbackSend => 'Senden';

  @override
  String get feedbackSentTitle => 'Danke!';

  @override
  String get feedbackSentBody => 'Deine Nachricht ist angekommen.';

  @override
  String get feedbackErrorEmail =>
      'Prüfe die E-Mail-Adresse: Sie sieht nicht richtig aus.';

  @override
  String get feedbackErrorTooMany =>
      'Zu viele Nachrichten in kurzer Zeit. Versuche es in ein paar Minuten erneut.';

  @override
  String get feedbackErrorFailed =>
      'Nicht gesendet. Dein Text ist noch da: Prüfe die Verbindung und versuche es erneut.';

  @override
  String get recurringTitle => 'Wiederkehrende Zahlungen';

  @override
  String get recurringIntro =>
      'Miete, Abos, Rechnungen: einmal eintragen, und die App fügt sie am richtigen Tag selbst zu den Buchungen hinzu. Es wird kein Geld bewegt, nur deine Übersicht bleibt aktuell.';

  @override
  String get recurringNoteHint => 'Z. B. Miete';

  @override
  String get recurringEveryLabel => 'Wiederholung';

  @override
  String get repeatWeek => 'Jede Woche';

  @override
  String get repeatMonth => 'Jeden Monat';

  @override
  String get repeatTwoMonths => 'Alle 2 Monate';

  @override
  String get repeatThreeMonths => 'Alle 3 Monate';

  @override
  String get repeatYear => 'Jedes Jahr';

  @override
  String get recurringNextLabel => 'Nächstes Mal';

  @override
  String get recurringDeleteNote => 'Bereits eingetragene Buchungen bleiben.';

  @override
  String recurringUpcoming(String amount) {
    return 'Noch fällig vor dem Gehalt: $amount';
  }

  @override
  String get widgetDescription => 'Was dir bis zum nächsten Gehalt bleibt';

  @override
  String get widgetStale => 'App öffnen, um zu aktualisieren';

  @override
  String get securityWidgetRow => 'Beträge im Widget zeigen';

  @override
  String get securityWidgetSub =>
      'Wenn aus, zeigt das Widget Punkte: Es ist auch ohne Code lesbar';

  @override
  String get helpRecurringTitle => 'Wiederkehrende Zahlungen';

  @override
  String get helpRecurringBody =>
      'Öffne unter Finanzen die wiederkehrenden Zahlungen und trage ein, was immer gleich bleibt, zum Beispiel die Miete. Am richtigen Tag fügt die App es selbst hinzu.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Halte den Startbildschirm deines Handys gedrückt, wähle Widgets und suche Diamond Aevum: So siehst du, was dir bleibt, ohne die App zu öffnen.';

  @override
  String widgetPayday(String days) {
    return '$days bis zum Gehalt';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Noch fällig $amount';
  }

  @override
  String get emailRowSub => 'Oder schreib eine E-Mail';

  @override
  String get emailCopiedToast => 'E-Mail-Adresse kopiert';
}
