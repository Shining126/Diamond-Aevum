// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finances';

  @override
  String get navBudget => 'Graphique';

  @override
  String get navHome => 'Accueil';

  @override
  String get navCalendar => 'Calendrier';

  @override
  String get navSettings => 'Réglages';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Facultatif';

  @override
  String get commonIncome => 'Revenus';

  @override
  String get commonExpense => 'Dépenses';

  @override
  String get commonIncomeSingle => 'Revenu';

  @override
  String get commonExpenseSingle => 'Dépense';

  @override
  String get commonBalance => 'Solde';

  @override
  String get commonCategory => 'Catégorie';

  @override
  String get commonCategories => 'Catégories';

  @override
  String get commonNote => 'Note';

  @override
  String get commonDate => 'Date';

  @override
  String get commonNoData => 'Aucune opération dans ce cycle';

  @override
  String get wizardWelcomeTitle => 'Bienvenue';

  @override
  String get wizardWelcomeSubtitle =>
      'Note ce qui entre et ce qui sort, et vois ce qu\'il te reste jusqu\'au prochain salaire.';

  @override
  String get wizardStart => 'Commencer la configuration';

  @override
  String get wizardStepIdentityTitle => 'Comment t\'appelles-tu ?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Ton prénom et ton nom restent enregistrés uniquement sur ton appareil.';

  @override
  String get wizardFirstName => 'Prénom';

  @override
  String get wizardLastName => 'Nom';

  @override
  String get wizardFirstNameHint => 'ex. Camille';

  @override
  String get wizardLastNameHint => 'ex. Martin';

  @override
  String get wizardStepGenderTitle => 'Comment t\'identifies-tu ?';

  @override
  String get wizardStepGenderSubtitle =>
      'Un détail rapide pour personnaliser ton profil.';

  @override
  String get wizardStepBirthTitle => 'Quelle est ta date de naissance ?';

  @override
  String get wizardStepBirthSubtitle =>
      'Ta date de naissance reste privée et enregistrée uniquement sur cet appareil.';

  @override
  String get wizardStepPaydayTitle => 'Quand arrive ton salaire ?';

  @override
  String get wizardStepPaydaySubtitle =>
      'L\'app compte d\'un salaire à l\'autre, pas du 1er au 31. Tu vois ainsi ce que tu peux vraiment dépenser.';

  @override
  String get wizardStepAppearanceTitle => 'Choisis l\'apparence';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Passe du clair au sombre ou à l\'automatique quand tu veux.';

  @override
  String get wizardGender => 'Genre';

  @override
  String get wizardGenderMale => 'Homme';

  @override
  String get wizardGenderFemale => 'Femme';

  @override
  String get wizardGenderPreferNot => 'Je préfère ne pas le dire';

  @override
  String get wizardBirthDate => 'Date de naissance';

  @override
  String get wizardBirthDateSelect => 'Choisir une date';

  @override
  String get wizardEmail => 'E-mail';

  @override
  String get wizardEmailHint => 'nom@exemple.fr';

  @override
  String get wizardStepIncomeTitle => 'Revenus et salaire';

  @override
  String get wizardStepIncomeSubtitle =>
      'Choisis le jour où tu es payé : l\'app commence à compter chaque mois à partir de là.';

  @override
  String get wizardMainIncomeSource => 'Principale source de revenus';

  @override
  String get wizardEstimatedIncome => 'Revenu mensuel estimé';

  @override
  String wizardPaydayHelper(int day) {
    return 'Ton cycle financier commence le $day de chaque mois.';
  }

  @override
  String get wizardCurrency => 'Devise';

  @override
  String get wizardStepSpendingTitle => 'Dans quoi dépenses-tu le plus ?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Choisis tes catégories de dépenses les plus fréquentes : tu pourras les modifier à tout moment.';

  @override
  String get wizardFinish => 'Entrer dans Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Salaire';

  @override
  String get incomeSourceFreelance => 'Indépendant';

  @override
  String get incomeSourceBusiness => 'Entreprise';

  @override
  String get incomeSourcePension => 'Retraite';

  @override
  String get incomeSourceOther => 'Autre';

  @override
  String homeGreeting(String name) {
    return 'Salut, $name';
  }

  @override
  String get homeCycleNet => 'Disponible';

  @override
  String get homeVsLastMonth => 'par rapport au mois dernier';

  @override
  String get homeNextPaydayLabel => 'Prochain salaire';

  @override
  String commonDaysShort(int days) {
    return '$days j';
  }

  @override
  String get homeQuickAddEvent => 'Événement';

  @override
  String get homeTodayAgenda => 'Programme du jour';

  @override
  String get homeNoEventsToday => 'Aucun événement prévu aujourd\'hui.';

  @override
  String get homeRecentCategories => 'Dernières catégories utilisées';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opérations',
      one: '1 opération',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeNoMovements =>
      'Ajoute ton premier revenu ou ta première dépense pour commencer.';

  @override
  String get financeTitle => 'Finances';

  @override
  String get financeViewTitle => 'Vue de Finances';

  @override
  String get financeViewColumns => 'Colonnes';

  @override
  String get financeViewColumnsSub => 'Revenus et dépenses comparés';

  @override
  String get financeViewTrend => 'Évolution';

  @override
  String get financeViewTrendSub => 'Ce qu\'il te reste, jour après jour';

  @override
  String get financeViewDays => 'Jours';

  @override
  String get financeViewDaysSub => 'Les jours où tu dépenses le plus';

  @override
  String get financeViewCompact => 'Essentiel';

  @override
  String get financeViewCompactSub =>
      'Sans graphique, directement les opérations';

  @override
  String get financeTrendLeft => 'Il te reste';

  @override
  String get financeTrendToday => 'Aujourd\'hui';

  @override
  String get financeDaysTitle => 'Dépenses jour par jour';

  @override
  String get financeDaysLess => 'Moins';

  @override
  String get financeDaysMore => 'Plus de dépenses';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours avant le prochain salaire',
      one: '1 jour avant le prochain salaire',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Cycle de paie';

  @override
  String get financeChartTitle => 'Revenus et dépenses par période';

  @override
  String get financeTransactionsTitle => 'Opérations du cycle';

  @override
  String get financeAddTransaction => 'Nouvelle opération';

  @override
  String get financeEditTransaction => 'Modifier l\'opération';

  @override
  String get financeNoteHint => 'ex. courses, loyer, salaire...';

  @override
  String get financeAllFilter => 'Toutes';

  @override
  String get budgetTitle => 'Graphique';

  @override
  String get budgetTabBoth => 'Les deux';

  @override
  String get budgetTabExpenses => 'Dépenses';

  @override
  String get budgetTabIncome => 'Revenus';

  @override
  String get budgetDetailExpenses => 'Détail des dépenses';

  @override
  String get budgetDetailIncome => 'Détail des revenus';

  @override
  String get budgetTotalIncome => 'Total des revenus';

  @override
  String get budgetTotalExpenses => 'Total des dépenses';

  @override
  String get budgetSavingsRate => 'Épargne';

  @override
  String get budgetManageCategories => 'Gérer les catégories';

  @override
  String get budgetAddCategory => 'Nouvelle catégorie';

  @override
  String get budgetEditCategory => 'Modifier la catégorie';

  @override
  String get budgetCategoryName => 'Nom de la catégorie';

  @override
  String get budgetCategoryColor => 'Couleur';

  @override
  String get budgetCategoryIcon => 'Icône';

  @override
  String get budgetNoExpensesCycle =>
      'Aucune dépense enregistrée dans ce cycle.';

  @override
  String get budgetNoIncomeCycle => 'Aucun revenu enregistré dans ce cycle.';

  @override
  String get budgetPageTitle => 'Budget';

  @override
  String get budgetPeriodCycle => 'Cycle de paie';

  @override
  String get budgetPeriodMonth => 'Mois';

  @override
  String get budgetOverallTitle => 'Vue d\'ensemble du budget';

  @override
  String get budgetEmptyHint =>
      'Touche une catégorie ci-dessous pour fixer la limite de dépenses à ne pas dépasser.';

  @override
  String budgetRemainingLabel(String amount) {
    return '$amount restants';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Budget dépassé de $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Limites par catégorie';

  @override
  String get budgetLimitAmountLabel => 'Limite de dépenses';

  @override
  String get budgetRemoveLimit => 'Supprimer la limite';

  @override
  String get budgetNoLimitSet => 'Aucune limite';

  @override
  String get budgetTapToSetLimit => 'Touche pour fixer un budget';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get calendarViewYear => 'Année';

  @override
  String get calendarAddEvent => 'Nouvel événement';

  @override
  String get calendarEditEvent => 'Modifier l\'événement';

  @override
  String get calendarEventTitle => 'Titre';

  @override
  String get calendarEventTitleHint => 'ex. paiement du loyer, sport...';

  @override
  String get calendarEventTime => 'Heure';

  @override
  String get calendarPaydayMarker => 'Jour de paie';

  @override
  String get calendarEventsForDay => 'Événements de ce jour';

  @override
  String get calendarMovementsForDay => 'Opérations de ce jour';

  @override
  String get calendarNoEventsDay => 'Aucun événement à cette date.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionFinance => 'Cycle et finances';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsSectionLanguage => 'Langue';

  @override
  String get settingsSectionPermissions => 'Autorisations';

  @override
  String get settingsSectionAdvanced => 'Avancé';

  @override
  String get settingsSectionInfo => 'Infos';

  @override
  String get settingsCameraRow => 'Appareil photo';

  @override
  String get settingsGalleryRow => 'Galerie';

  @override
  String get settingsAuthorRow => 'Auteur';

  @override
  String get settingsLicenseRow => 'Licence';

  @override
  String get settingsSectionDebug => 'Outils de test (Debug)';

  @override
  String get settingsEditProfile => 'Modifier le profil';

  @override
  String get settingsPaydayRow => 'Jour de paie';

  @override
  String get financeChooseCategory => 'Choisis une catégorie';

  @override
  String get financeShowMore => 'Afficher plus';

  @override
  String financeSavedInPeriod(String range) {
    return 'Enregistré dans la période $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Le $day de chaque mois';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Revenu mensuel estimé';

  @override
  String get settingsCurrencyRow => 'Devise';

  @override
  String get settingsCategoriesRow => 'Gérer les catégories';

  @override
  String get settingsThemeMode => 'Luminosité';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsLanguageRow => 'Langue de l\'app';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get settingsDebugEnabledToast => 'Mode Debug activé';

  @override
  String get settingsDebugDisabledToast => 'Mode Debug désactivé';

  @override
  String get settingsDebugSeedData => 'Charger des données de test';

  @override
  String get settingsDebugSeedDataSub =>
      'Ajoute des revenus, dépenses et événements d\'exemple au cycle actif';

  @override
  String get settingsDebugSeedDone => 'Données de test ajoutées au cycle actif';

  @override
  String get settingsDebugClearData => 'Effacer opérations et calendrier';

  @override
  String get settingsDebugClearDataSub =>
      'Supprime toutes les opérations et tous les événements enregistrés';

  @override
  String get settingsDebugClearDone => 'Opérations et événements effacés';

  @override
  String get settingsDebugResetCategories => 'Réinitialiser les catégories';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Rétablit les 12 catégories de revenus et les 12 de dépenses';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Catégories par défaut rétablies';

  @override
  String get settingsRestartWizard => 'Refaire la configuration initiale';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigure le profil, le jour de paie et les préférences';

  @override
  String get settingsSectionDataSync => 'Synchronisation des données';

  @override
  String get settingsSearchHint => 'Rechercher un réglage...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Aucun réglage trouvé pour « $query »';
  }

  @override
  String get settingsProServerRow => 'Compte et serveur personnel';

  @override
  String get settingsProServerRowSub =>
      'Connecte ton serveur pour la synchronisation et les sauvegardes';

  @override
  String get settingsProServerSubtitle =>
      'Connecte ton compte à un serveur personnel auto-hébergé pour synchroniser données et sauvegardes entre tes appareils.';

  @override
  String get settingsProServerUrlLabel => 'Adresse du serveur';

  @override
  String get settingsProServerTokenLabel => 'Compte / Jeton';

  @override
  String get settingsProAiRow => 'Lecture des tickets';

  @override
  String get settingsProAiRowSub =>
      'Qui lit tes tickets : le téléphone ou une IA';

  @override
  String get settingsProAiEyebrow => 'NUMÉRISATION DES TICKETS PAR IA';

  @override
  String get settingsProAiSheetTitle => 'Lecture des tickets';

  @override
  String get settingsProAiSubtitle =>
      'Tu photographies le ticket et l\'app écrit seule le montant, la date et le magasin. Choisis qui le lit : tu peux en activer plusieurs.';

  @override
  String get settingsProUnavailableNotice =>
      'Cette fonction PRO n\'est pas encore active : elle arrivera dans une prochaine mise à jour.';

  @override
  String get aiConfigureAction => 'Configurer';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Configurer $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Modifier $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Comment obtenir ta clé API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'La clé API est un code personnel : elle permet à l\'app d\'utiliser Gemini avec ton compte. Ouvre Google AI Studio, connecte-toi avec Google, appuie sur « Create API key », copie le code et colle-le ici.';

  @override
  String get aiKeyGuideClaude =>
      'La clé API est un code personnel : elle permet à l\'app d\'utiliser Claude avec ton compte. Ouvre la Console Claude, va dans API Keys, crée une clé et colle-la ici. C\'est payant : il faut du crédit et chaque ticket coûte quelque chose.';

  @override
  String get aiKeyGuideChatGpt =>
      'La clé API est un code personnel : elle permet à l\'app d\'utiliser ChatGPT avec ton compte. Ouvre OpenAI Platform, va dans API Keys, crée une clé et colle-la ici. C\'est payant : il faut du crédit et chaque ticket coûte quelque chose. L\'abonnement ChatGPT ne comprend pas l\'API.';

  @override
  String get aiGeminiConsentTitle => 'Conditions et confidentialité';

  @override
  String get aiGeminiConsentDataHeading => 'Les données quittent ton appareil';

  @override
  String get aiGeminiConsentDataBody =>
      '• Quand tu numérises un ticket, la photo quitte ton téléphone et est envoyée directement en HTTPS à l\'API Google Gemini avec ta clé API personnelle.\n• L\'app n\'utilise aucun serveur intermédiaire : les données extraites et ta clé restent enregistrées uniquement sur ton appareil.\n• Avant la photo, cache les données sensibles inutiles (par ex. les chiffres de ta carte).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Espace économique européen, Suisse et Royaume-Uni : selon les conditions de Google, les photos et données envoyées ne servent pas à améliorer ses produits.\n• Autres pays : avec le quota gratuit, Google peut utiliser photos et données pour améliorer ses produits et modèles d\'IA, et des personnes peuvent les lire.\n• Les limites et les coûts éventuels dépendent de ton compte Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Accepter et continuer';

  @override
  String get aiRemoveKeyAction => 'Supprimer la clé API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Clé API $provider enregistrée';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Clé API $provider supprimée';
  }

  @override
  String get receiptScanButton => 'Numériser un ticket';

  @override
  String get receiptScanButtonSub =>
      'Lit le montant, la date et le magasin depuis une photo';

  @override
  String get receiptScanAnalyzing => 'Analyse du ticket...';

  @override
  String get receiptScanAnalyzingSub =>
      'Si tu quittes l\'app, nous t\'enverrons une notification';

  @override
  String get receiptScanConfirmHint =>
      'Données lues sur le ticket : vérifie les champs et touche Enregistrer.';

  @override
  String get receiptScanMissingAmountHint =>
      'Total impossible à lire avec certitude : saisis le montant ou reprends une photo plus nette.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider a refusé la clé API. Vérifie-la dans Réglages → Avancé.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Limite de requêtes de $provider atteinte. Réessaie plus tard.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider ne répond pas : vérifie la connexion et réessaie dans un instant.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Impossible de lire le ticket. Réessaie avec une photo plus nette.';

  @override
  String get receiptScanNotifTitle => 'Numérisation du ticket terminée';

  @override
  String get receiptScanNotifReadyFallback => 'Ouvre l\'app pour confirmer';

  @override
  String get receiptScanNotifError =>
      'Impossible de lire le ticket. Ouvre l\'app pour réessayer.';

  @override
  String get settingsOcrRowTitle => 'OCR sur l\'appareil';

  @override
  String get settingsOcrRowSubAndroid =>
      'Le téléphone lit le ticket tout seul. C\'est gratuit et la photo reste ici.';

  @override
  String get settingsOcrRowSubIos =>
      'Le téléphone lit le ticket tout seul. C\'est gratuit et la photo reste ici.';

  @override
  String get settingsOcrEnhanceTitle => 'Améliorer la lisibilité de l\'image';

  @override
  String get settingsOcrEnhanceSub =>
      'Redresse et éclaircit la photo pour mieux la lire';

  @override
  String get settingsReceiptEngineTitle => 'Lecteur par défaut';

  @override
  String get receiptScanButtonSubOcr =>
      'Prends une photo : le téléphone écrit le montant, la date et le magasin';

  @override
  String get receiptScanAnalyzingOcr => 'Lecture OCR en cours...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Le téléphone s\'en charge : la photo reste ici';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Aucun texte lisible trouvé. Essaie une photo plus nette et bien éclairée.';

  @override
  String get settingsSectionCalendar => 'Calendrier';

  @override
  String get settingsCalendarSyncRow => 'Calendriers de l\'appareil';

  @override
  String get settingsCalendarSyncRowSub =>
      'Vois aussi ici tes événements Google, iCloud et Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Bientôt';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Vois dans l\'app les événements déjà dans ton téléphone. Ceux que tu crées ici apparaissent aussi dans ton calendrier.';

  @override
  String get calendarSyncNativeExplain =>
      'Donne l\'autorisation une seule fois : pas besoin de te reconnecter à tes comptes, et cela marche aussi sans Internet.';

  @override
  String get calendarSyncGrantButton => 'Connecter les calendriers';

  @override
  String get calendarSyncConnectedToast =>
      'Calendriers de l\'appareil connectés';

  @override
  String calendarSyncRefreshedToast(int count) {
    return '$count événements synchronisés depuis l\'appareil';
  }

  @override
  String get calendarSyncToggleTitle => 'Synchroniser les calendriers';

  @override
  String get calendarSyncToggleSub =>
      'Affiche les événements de l\'appareil dans Calendrier et Accueil';

  @override
  String get calendarSyncVisibleHeading => 'CALENDRIERS VISIBLES';

  @override
  String get calendarSyncRefreshAction => 'Actualiser';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Aucun calendrier trouvé sur cet appareil. Ajoute d\'abord un compte Google, iCloud ou Outlook dans les réglages du système.';

  @override
  String get calendarSyncDefaultWriteHeading =>
      'ENREGISTRER LES NOUVEAUX ÉVÉNEMENTS DANS';

  @override
  String get settingsNotificationsRow => 'Notifications';

  @override
  String get settingsNotificationsOn => 'Activé';

  @override
  String get settingsNotificationsOff => 'Désactivé';

  @override
  String get notificationsEyebrow => 'Notifications';

  @override
  String get notificationsTitle => 'Garde ton cycle à l\'œil';

  @override
  String get notificationsSubtitle =>
      'Une alerte le jour de paie et quand un ticket est prêt. Rien d\'autre.';

  @override
  String get notificationsBenefitPayday =>
      'Alerte le jour de paie, quand un nouveau cycle commence';

  @override
  String get notificationsAllowButton => 'Activer les notifications';

  @override
  String get notificationsDisableButton => 'Désactiver les notifications';

  @override
  String get notificationsActiveBadge => 'Notifications activées';

  @override
  String get notificationsLaterButton => 'Pas maintenant';

  @override
  String get notificationsDontAskAgainButton => 'Ne plus demander';

  @override
  String get permissionDisableInApp => 'Désactiver l\'autorisation';

  @override
  String get permissionOpenSystemSettings =>
      'Ouvrir les réglages de l\'appareil';

  @override
  String get settingsUpdatesSection => 'Mises à jour';

  @override
  String get settingsUpdatesRow => 'Mises à jour de l\'app';

  @override
  String get settingsUpdatesRowSub =>
      'Vérifie les nouvelles versions sur Android';

  @override
  String get settingsUpdatesChannel => 'Canal stable';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Nouvelle version disponible : v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Impossible de vérifier les mises à jour pour le moment';

  @override
  String get wizardStepPasscodeTitle => 'Protège l\'app avec un code';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Choisis un code à 4 ou 6 chiffres, ou passe cette étape et configure-le plus tard dans Sécurité.';

  @override
  String get wizardStepAiTitle => 'Numérise tes tickets';

  @override
  String get wizardStepAiSubtitle =>
      'Prends le ticket en photo et la dépense se remplit toute seule.';

  @override
  String get wizardAiSlide1Title => 'Une photo et c\'est noté';

  @override
  String get wizardAiSlide1Body =>
      'Photographie un ticket ou choisis-en un dans la galerie : total, date, heure et magasin se remplissent tout seuls.';

  @override
  String get wizardAiSlide2Title =>
      'Tu veux plus de précision ? Utilise l\'intelligence artificielle';

  @override
  String get wizardAiSlide2Body =>
      'Un service comme Gemini, Claude ou ChatGPT peut lire le ticket à la place du téléphone. Il te faut une clé API : un code personnel que tu crées sur leur site et que tu colles ici.';

  @override
  String get wizardAiSlide3Title => 'Contrôle total et confirmation rapide';

  @override
  String get wizardAiSlide3Body =>
      'Tu vérifies toujours les données avant d\'enregistrer. Tu peux changer de service ou l\'éteindre quand tu veux dans Réglages → Avancé.';

  @override
  String get wizardReceiptsEyebrow => 'TICKETS';

  @override
  String get wizardOcrSlideTitle => 'Tout sur le téléphone, sans clé';

  @override
  String get wizardOcrSlideBody =>
      'Le téléphone reconnaît le texte imprimé sur le ticket et trouve le total, la date et le magasin. La photo n\'est envoyée à personne.';

  @override
  String get ocrIntroTitle => 'Comment fonctionne l\'OCR';

  @override
  String get ocrIntroBody =>
      'OCR signifie reconnaissance optique de caractères : le téléphone transforme le texte d\'une photo en mots et en nombres utilisables par l\'app.';

  @override
  String get ocrIntroStep1 =>
      'Tu photographies le ticket ou tu en choisis un dans la galerie.';

  @override
  String get ocrIntroStep2 =>
      'Le téléphone lit le texte et l\'app cherche le total, la date et le magasin.';

  @override
  String get ocrIntroStep3 =>
      'Tu vérifies les données et tu enregistres la dépense.';

  @override
  String get ocrIntroNote =>
      'C\'est gratuit et la photo est lue sur le téléphone. Avec des tickets effacés ou froissés, il peut se tromper : l\'IA est alors en général plus précise.';

  @override
  String get ocrIntroActivate => 'Activer l\'OCR';

  @override
  String get ocrIntroEnabled => 'OCR activé';

  @override
  String get ocrIntroDeactivate => 'Désactiver l\'OCR';

  @override
  String get wizardProvidersActive => 'Services actifs';

  @override
  String get wizardOcrRowSub => 'Le téléphone s\'en charge, gratuitement';

  @override
  String get securityNotifDetailsRow => 'Afficher le contenu des notifications';

  @override
  String get securityNotifDetailsSub =>
      'Si désactivé, le montant et le magasin n\'apparaissent pas dans les notifications';

  @override
  String get securitySectionTitle => 'Sécurité';

  @override
  String get securityPasscodeRow => 'Verrouillage par code';

  @override
  String get securityPasscodeActive => 'Code activé';

  @override
  String get securityPasscodeNotSet => 'Aucun code défini';

  @override
  String get securitySetPasscode => 'Définir un code';

  @override
  String get securityChangePasscode => 'Changer le code';

  @override
  String get securityRemovePasscode => 'Supprimer le code';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Crée un code à $digits chiffres';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits chiffres';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Saisis le code actuel';

  @override
  String get securityVerifyToRemoveTitle => 'Saisis le code pour le supprimer';

  @override
  String get securityTimeoutRow => 'Demander le code';

  @override
  String get securityTimeoutImmediate => 'Immédiatement';

  @override
  String get securityTimeout1Min => 'Après 1 minute';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Après $minutes minutes';
  }

  @override
  String get securityConfirmPinTitle => 'Confirme le code';

  @override
  String get securityEnterPinTitle => 'Saisis le code';

  @override
  String get securityPinWrong => 'Code incorrect, réessaie';

  @override
  String get securityPinMismatch => 'Les codes ne correspondent pas';

  @override
  String get securityPasscodeSavedToast => 'Code enregistré';

  @override
  String get securityPasscodeRemovedToast => 'Code supprimé';

  @override
  String get securityBiometricLabel => 'Déverrouillage biométrique';

  @override
  String get securityFingerprintLabel => 'Empreinte digitale';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Enregistre d\'abord une empreinte ou un visage dans les réglages de l\'appareil';

  @override
  String get securityBiometricSub =>
      'Déverrouille vite l\'app avec ton visage ou ton empreinte';

  @override
  String get securityBiometricReason =>
      'Authentifie-toi pour déverrouiller Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Secouer pour masquer les montants';

  @override
  String get securityShakeToHideSub =>
      'Quelqu\'un regarde ? Secoue le téléphone et les montants disparaissent. Secoue encore pour les revoir.';

  @override
  String get securityHideAmountsRow => 'Masquer les montants';

  @override
  String get securityHideAmountsSub =>
      'Tu vois des points à la place des chiffres';

  @override
  String get exportRowTitle => 'Exporter les données';

  @override
  String get exportRowSub =>
      'Enregistre une copie des opérations, à ouvrir avec Excel';

  @override
  String get importRowTitle => 'Importer des données';

  @override
  String get importRowSub =>
      'Récupère les opérations d\'une autre app, de ta banque ou d\'Excel';

  @override
  String get exportSheetTitle => 'Exporter les opérations';

  @override
  String get exportFormatLabel => 'Format du fichier';

  @override
  String get exportPeriodLabel => 'Période à exporter';

  @override
  String get exportRange30 => '30 derniers jours';

  @override
  String get exportRange60 => '60 derniers jours';

  @override
  String get exportRange365 => '365 derniers jours';

  @override
  String get exportRangeAll => 'Tout';

  @override
  String get exportRangeCustom => 'Personnalisé';

  @override
  String get exportDateFrom => 'Du';

  @override
  String get exportDateTo => 'Au';

  @override
  String exportCountPreview(int count) {
    return '$count opérations sélectionnées pour l\'export';
  }

  @override
  String get exportActionButton => 'Exporter le fichier';

  @override
  String get exportNoTransactions =>
      'Aucune opération dans la période choisie.';

  @override
  String exportSuccessMessage(int count) {
    return '$count opérations exportées';
  }

  @override
  String importSuccessMessage(int count) {
    return '$count opérations importées';
  }

  @override
  String get avatarPickerTitle => 'Photo de profil';

  @override
  String get avatarChangePhoto => 'Changer la photo de profil';

  @override
  String get avatarChooseGallery => 'Galerie';

  @override
  String get avatarTakePhoto => 'Prendre une photo';

  @override
  String get avatarCameraErrorToast =>
      'Impossible d\'ouvrir l\'appareil photo sur cet appareil';

  @override
  String get debugLogsTitle => 'Journaux système';

  @override
  String get debugLogsSub =>
      'Affiche et exporte les journaux enregistrés localement';

  @override
  String get debugLogsExportAction => 'Exporter';

  @override
  String get debugLogsClearAction => 'Effacer les journaux';

  @override
  String get debugLogsExportedToast => 'Fichier journal exporté';

  @override
  String get debugLogsClearedToast => 'Journaux effacés';

  @override
  String get debugLogsEmpty => 'Aucun journal pour le filtre choisi';

  @override
  String get debugDistributionTitle => 'Canal Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simule l\'APK autonome en ligne ou la version Google Play';

  @override
  String get debugPlayIntro => 'Lancer l\'animation d\'ouverture';

  @override
  String get debugPlayIntroSub =>
      'Rejoue l\'animation du premier lancement sans toucher à tes données';

  @override
  String get debugTestUpdatePrompt => 'Tester l\'avis de mise à jour';

  @override
  String get debugTestUpdatePromptSub =>
      'Aperçu de l\'avis pour la plateforme et le canal actifs';

  @override
  String get updatePromptTitle => 'Mise à jour disponible';

  @override
  String get updatePromptIosBody =>
      'Une nouvelle version de Diamond-Aevum est disponible. Mets l\'app à jour pour profiter des dernières nouveautés et améliorations.';

  @override
  String get updatePromptPlayStoreBody =>
      'Une nouvelle version de Diamond-Aevum est disponible sur Google Play. Mets l\'app à jour depuis le store.';

  @override
  String get updatePromptStandaloneBody =>
      'Une nouvelle version est disponible. Tu peux la télécharger et l\'installer directement depuis l\'app.';

  @override
  String get updateStandaloneDownloadAction => 'Télécharger et installer';

  @override
  String get updateInstallNowAction => 'Installer la mise à jour';

  @override
  String get updateStandaloneReadyBody =>
      'APK téléchargé : prêt à être installé.';

  @override
  String get updateChangelogTitle => 'Nouveautés';

  @override
  String get updateDownloadFailed =>
      'Échec du téléchargement. Réessaie plus tard.';

  @override
  String get updateInstallPermissionToast =>
      'Autorise l\'installation depuis cette source, puis touche de nouveau Installer.';

  @override
  String get permissionCameraGrantedToast => 'Accès à l\'appareil photo activé';

  @override
  String get permissionCameraDeniedToast => 'Accès à l\'appareil photo refusé';

  @override
  String get permissionGalleryGrantedToast => 'Accès aux photos activé';

  @override
  String get permissionGalleryDeniedToast => 'Accès aux photos refusé';

  @override
  String get avatarResetDefault => 'Par défaut';

  @override
  String get avatarTabMesh => 'Dégradés';

  @override
  String get avatarTabPalettes => 'Palettes de couleurs';

  @override
  String get avatarCropSquareTitle => 'Recadrage carré 1:1';

  @override
  String get avatarCropSquareHint =>
      'Pince ou fais glisser dans le carré : la photo sera ronde sur ton profil.';

  @override
  String get settingsThemesLightGroup => 'Thèmes clairs';

  @override
  String get settingsThemesDarkGroup => 'Thèmes sombres';

  @override
  String get settingsThemesShowMore => 'Afficher plus';

  @override
  String get settingsThemesShowLess => 'Afficher moins';

  @override
  String get themeClassicWhite => 'Blanc classique';

  @override
  String get themeClassicDark => 'Sombre classique';

  @override
  String get themeLightPorcelain => 'Porcelaine';

  @override
  String get themeLightGlacier => 'Glacier';

  @override
  String get themeLightCashmere => 'Cachemire';

  @override
  String get themeLightRoseQuartz => 'Quartz rose';

  @override
  String get themeLightBotanical => 'Botanique';

  @override
  String get themeLightBordeaux => 'Ivoire rubis';

  @override
  String get themeLightPeachAqua => 'Pêche sauge';

  @override
  String get themeLightSkyCream => 'Ciel crème';

  @override
  String get themeDarkObsidian => 'Ardoise ambrée';

  @override
  String get themeDarkNightfall => 'Minuit';

  @override
  String get themeDarkPinewood => 'Pinède';

  @override
  String get themeDarkVelvetPlum => 'Rubis de nuit';

  @override
  String get themeDarkTwilight => 'Lavande';

  @override
  String get themeDarkMochaGold => 'Champagne';

  @override
  String get themeDarkCobalt => 'Cobalt';

  @override
  String get themeDarkEmerald => 'Émeraude';

  @override
  String get settingsUpdatesAutoCheck => 'Vérification automatique';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'À l\'ouverture, l\'app te dit s\'il y a une nouvelle version';

  @override
  String get settingsUpdatesCheckNow => 'Rechercher des mises à jour';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum est à jour';

  @override
  String get catIncSalary => 'Salaire';

  @override
  String get catIncGifts => 'Cadeaux';

  @override
  String get catIncOtherIncome => 'Autres revenus';

  @override
  String get catIncLoan => 'Prêt';

  @override
  String get catIncParentalLeave => 'Congé parental';

  @override
  String get catIncInsurance => 'Indemnité d\'assurance';

  @override
  String get catIncRefunds => 'Remboursements';

  @override
  String get catIncSales => 'Ventes';

  @override
  String get catIncInvestments => 'Investissements';

  @override
  String get catIncBonus => 'Prime';

  @override
  String get catIncRent => 'Loyer perçu';

  @override
  String get catIncOther => 'Autre';

  @override
  String get catExpGroceries => 'Courses';

  @override
  String get catExpHome => 'Maison';

  @override
  String get catExpLeisure => 'Loisirs';

  @override
  String get catExpHealth => 'Santé';

  @override
  String get catExpShopping => 'Shopping';

  @override
  String get catExpTransport => 'Transports';

  @override
  String get catExpStudy => 'Études';

  @override
  String get catExpGifts => 'Cadeaux';

  @override
  String get catExpBeauty => 'Beauté';

  @override
  String get catExpWork => 'Travail';

  @override
  String get catExpOther => 'Autre';

  @override
  String get catExpFuel => 'Carburant';

  @override
  String get settingsSectionPrivacy => 'Confidentialité';

  @override
  String get settingsSectionFeedback => 'Avis';

  @override
  String get privacyRowTitle => 'Politique de confidentialité';

  @override
  String get privacyRowSub => 'Quelles données l\'app utilise et où elles vont';

  @override
  String get legalNotesRowTitle => 'Mentions légales';

  @override
  String get legalNotesRowSub =>
      'Argent, tickets et marques : ce qu\'il faut savoir';

  @override
  String get legalUpdated => 'Dernière mise à jour : 1er janvier 2027';

  @override
  String get legalStorageTitle => 'Tes données restent sur l\'appareil';

  @override
  String get legalStorageBody =>
      'Profil, opérations, budgets, catégories, événements et préférences sont enregistrés uniquement sur cet appareil. Le développeur n\'a aucun serveur qui les reçoit, ne peut pas les voir et ne les collecte pas. Ton code d\'accès (sous forme de hachage) et tes clés API sont conservés dans le stockage sécurisé du système.';

  @override
  String get legalNetworkTitle => 'Quand l\'app se connecte à Internet';

  @override
  String get legalNetworkBody =>
      '• Mises à jour : l\'app lit un fichier de version sur GitHub et, si tu le choisis, y télécharge la mise à jour. GitHub reçoit des données techniques comme ton adresse IP.\n• Numérisation avec Gemini, Claude ou ChatGPT, seulement si tu l\'actives : la photo du ticket est envoyée à Google, à Anthropic ou à OpenAI avec ta clé API.\n• Modèle local, seulement si tu l\'actives : la photo est envoyée à l\'adresse que tu as saisie.\n• OCR sur appareil Android : la photo et le texte sont traités sur le téléphone, mais le composant ML Kit de Google lui envoie des données techniques d\'utilisation et de performance. Sur iPhone, la reconnaissance utilise Apple Vision sur l\'appareil.\n• Utilisateurs actifs, seulement si tu acceptes : une fois par jour, l\'app indique au site du développeur qu\'elle a été ouverte et, la première fois, qu\'il s\'agit d\'une nouvelle installation. Elle n\'envoie ni identifiant ni contenu : le site n\'enregistre que le nombre total d\'ouvertures de chaque jour. Comme pour toute connexion, Cloudflare, qui héberge le site, reçoit l\'adresse IP ; le développeur ne l\'enregistre pas.\n• Avis, seulement quand tu appuies sur Envoyer : le même site reçoit ton message, ton e-mail si tu l\'écris, la langue, la version de l\'app et le système.';

  @override
  String get legalPermissionsTitle => 'Autorisations';

  @override
  String get legalPermissionsBody =>
      'L\'appareil photo, les photos, le calendrier, les notifications et la biométrie sont facultatifs et ne servent qu\'aux fonctions concernées. L\'app ne reçoit jamais les données de ton empreinte ou de ton visage. Tu peux retirer les autorisations à tout moment dans les réglages du système.';

  @override
  String get legalRightsTitle => 'Tu contrôles tes données';

  @override
  String get legalRightsBody =>
      'Tu peux modifier tes données dans l\'app, exporter tes opérations en CSV ou Excel et tout supprimer depuis Réglages → Zone de danger → Supprimer toutes les données. Les données traitées par Google, Anthropic, OpenAI ou GitHub relèvent de leurs propres politiques.';

  @override
  String get legalFinanceTitle => 'Pas de conseil financier';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum est un outil de suivi personnel. Il ne fournit pas de conseil financier, fiscal, comptable ou en investissement, ne se connecte pas aux comptes bancaires et ne déplace pas d\'argent.';

  @override
  String get legalReceiptsTitle => 'Tickets et lecture automatique';

  @override
  String get legalReceiptsBody =>
      'Les valeurs lues par l\'IA ou l\'OCR peuvent être fausses : vérifie-les toujours avant d\'enregistrer. La numérisation ne remplace pas le document original : garde-le s\'il te sert pour une garantie, une déduction ou une obligation fiscale.';

  @override
  String get legalTrademarksTitle => 'Marques';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple et les autres noms et logos appartiennent à leurs propriétaires respectifs. Diamond-Aevum est un projet indépendant, ni affilié à eux ni approuvé par eux.';

  @override
  String get legalContactTitle => 'Contact';

  @override
  String get legalContactBody =>
      'Pour toute question, utilise Envoyer un avis dans Réglages → Avis : le message arrive en privé au développeur. Tu peux aussi ouvrir un signalement sur GitHub, mais il y est public : n\'y mets pas de données personnelles.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Ouvrir le projet sur GitHub';

  @override
  String get licensesRowTitle => 'Licences open source';

  @override
  String get licensesRowSub => 'Police Inter, Flutter et bibliothèques';

  @override
  String get settingsSectionDanger => 'Zone de danger';

  @override
  String get eraseRowTitle => 'Supprimer toutes les données';

  @override
  String get eraseRowSub => 'Efface tout et repart de zéro';

  @override
  String get eraseConfirmTitle => 'Supprimer toutes les données ?';

  @override
  String get eraseConfirmBody =>
      'Profil, opérations, budgets, catégories, événements de l\'app, photo, code, clés API, préférences et journaux seront supprimés de cet appareil.\n\nLes fichiers exportés et les événements des calendriers du téléphone resteront. Si tu veux une copie, exporte d\'abord tes données.';

  @override
  String get eraseVerifyTitle => 'Saisis le code pour supprimer les données';

  @override
  String get eraseFinalTitle => 'Cette action est irréversible';

  @override
  String get eraseFinalBody =>
      'Tes données ne pourront pas être récupérées. Veux-tu les supprimer définitivement ?';

  @override
  String get eraseFinalAction => 'Tout supprimer';

  @override
  String get currencyCommonHeading => 'LES PLUS COURANTES';

  @override
  String get currencyAllHeading => 'TOUTES LES DEVISES';

  @override
  String get currencySearchHint => 'Rechercher une devise ou un pays';

  @override
  String get currencySearchEmpty => 'Aucune devise trouvée.';

  @override
  String get currencyNoConversionNote =>
      'Les montants déjà enregistrés ne sont pas convertis.';

  @override
  String get calendarTypeEvent => 'Événement';

  @override
  String get calendarTypeChecklist => 'Checklist';

  @override
  String get calendarTypeEventSub =>
      'Enregistré dans le calendrier du téléphone, avec une alerte.';

  @override
  String get calendarTypeChecklistSub =>
      'Reste uniquement dans cette app et se coche. N\'envoie pas d\'alerte.';

  @override
  String get calendarReminderRow => 'Alerte';

  @override
  String get calendarReminderNone => 'Aucune';

  @override
  String get calendarReminderAtTime => 'À l\'heure de l\'événement';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min avant';
  }

  @override
  String get calendarReminderHourBefore => '1 heure avant';

  @override
  String get calendarReminderDayBefore => '1 jour avant';

  @override
  String get calendarReminderDayBeforeAt9 => 'La veille à 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Enregistré dans le calendrier $name';
  }

  @override
  String get calendarErrorPermission =>
      'Pour enregistrer l\'événement sur le téléphone, il faut l\'accès au calendrier. Autorise-le ou choisis Checklist.';

  @override
  String get calendarErrorSave =>
      'Le calendrier du téléphone n\'a pas accepté la modification. Réessaie ou fais-la dans l\'app calendrier.';

  @override
  String get betaDialogTitle => 'Version bêta';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum est encore en développement : certaines choses peuvent changer ou ne pas fonctionner parfaitement. Par sécurité, exporte tes données de temps en temps depuis les Réglages.';

  @override
  String get aiKeyCheckingTitle => 'Test de la clé…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Envoi d\'une petite requête de test à $provider.';
  }

  @override
  String get aiKeyWorkingTitle => 'La clé fonctionne';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider a répondu. Tu peux maintenant numériser tes tickets.';
  }

  @override
  String get aiKeyQuotaTitle => 'Clé valide, limite atteinte';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company reconnaît la clé, mais les requêtes disponibles sont épuisées pour l\'instant. Elle a été enregistrée : réessaie plus tard.';
  }

  @override
  String get aiKeyRejectedTitle => 'La clé ne fonctionne pas';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company l\'a refusée, elle n\'a donc pas été enregistrée. Vérifie que tu l\'as copiée en entier.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Impossible de vérifier la clé';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider n\'a pas répondu. Vérifie la connexion et réessaie.';
  }

  @override
  String get aiKeyFixAction => 'Corriger la clé';

  @override
  String get aiKeyRetryAction => 'Réessayer';

  @override
  String get aiKeySaveAnywayAction => 'Enregistrer sans vérifier';

  @override
  String get checklistNewTitle => 'Nouvelle checklist';

  @override
  String get checklistEditTitle => 'Modifier la checklist';

  @override
  String get checklistTitleHint => 'Ex. courses, factures à payer...';

  @override
  String get checklistItemsLabel => 'Éléments';

  @override
  String checklistItemHint(int number) {
    return 'Élément $number';
  }

  @override
  String get checklistAddItem => 'Ajouter un élément';

  @override
  String get paydayReminderRow => 'Alerte de paie';

  @override
  String get paydayReminderRowSub => 'Vers 9:00 le jour de paie';

  @override
  String get paydayReminderTitle => 'C\'est le jour de paie';

  @override
  String get paydayReminderBody =>
      'Une nouvelle période commence. Quand il arrive, enregistre ton salaire.';

  @override
  String get notificationsBenefitReceipt => 'Alerte quand un ticket a été lu';

  @override
  String get paydaySnoozeAction => 'Me le rappeler ce soir';

  @override
  String get paydaySnoozedLabel => 'Je te le rappelle ce soir vers 20:00.';

  @override
  String get paydayCardAdd => 'Enregistrer le revenu';

  @override
  String get paydayEveningTitle => 'Ton salaire est-il arrivé ?';

  @override
  String get paydayEveningBody => 'S\'il est arrivé, enregistre le revenu.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Quand tu numérises un ticket, la photo quitte ton téléphone et est envoyée directement en HTTPS à l\'API d\'Anthropic avec ta clé API personnelle.\n• L\'app n\'utilise aucun serveur intermédiaire : les données extraites et ta clé restent enregistrées uniquement sur ton appareil.\n• Avant la photo, cache les données sensibles inutiles (par ex. les chiffres de ta carte).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Comment $company utilise tes photos';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Selon les conditions commerciales d\'Anthropic, les données envoyées par l\'API ne servent pas à entraîner ses modèles, sauf si tu l\'acceptes.\n• Anthropic les conserve en général 30 jours, et plus longtemps seulement dans des cas particuliers comme une obligation légale ou un abus.\n• Le service est payant : les coûts sont facturés à ton compte Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Quand tu numérises un ticket, la photo quitte ton téléphone et est envoyée directement en HTTPS à l\'API d\'OpenAI avec ta clé API personnelle.\n• L\'app n\'utilise aucun serveur intermédiaire : les données extraites et ta clé restent enregistrées uniquement sur ton appareil.\n• Avant la photo, cache les données sensibles inutiles (par ex. les chiffres de ta carte).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Selon les conditions commerciales d\'OpenAI, les données envoyées par l\'API ne servent pas à entraîner ses modèles, sauf si tu l\'acceptes.\n• OpenAI les conserve en général 30 jours, et plus longtemps seulement dans des cas particuliers comme une obligation légale ou un abus.\n• Le service est payant : les coûts sont facturés à ton compte OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Lire les conditions de $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'J\'ai au moins 18 ans, j\'accepte les conditions de $company et je comprends que les photos des tickets sont envoyées de mon appareil à $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Activer $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Clé valide, crédit insuffisant';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company reconnaît la clé, mais ton compte n\'a pas de crédit. Elle a été enregistrée : ajoute du crédit pour numériser.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Ton compte $company n\'a plus de crédit. Ajoutes-en ou choisis un autre service.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Le modèle n\'est plus disponible sur le serveur ou ne lit pas les images. Vérifie-le dans Réglages → Avancé.';

  @override
  String get localModelName => 'Modèle local';

  @override
  String get localModelShort => 'Local';

  @override
  String get localModelRowSub =>
      'Pour les experts : une IA installée sur ton ordinateur';

  @override
  String get localModelIntro =>
      'Utilise un modèle qui tourne sur ton ordinateur, ton serveur ou ton téléphone. La photo va uniquement à l\'adresse que tu saisis ici.';

  @override
  String get localModelHelp =>
      'Fonctionne avec Ollama, LM Studio, llama.cpp et les autres programmes compatibles avec l\'API OpenAI. Le modèle doit savoir lire les images. Le téléphone et l\'ordinateur doivent être sur le même réseau, et le programme doit accepter les connexions du réseau (dans Ollama : OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Adresse du serveur';

  @override
  String get localModelKeyLabel => 'Clé API (facultative)';

  @override
  String get localModelModelLabel => 'Modèle';

  @override
  String get localModelModelHint => 'Nom du modèle';

  @override
  String get localModelFindAction => 'Chercher les modèles';

  @override
  String get localModelNoneFound =>
      'Le serveur répond mais n\'a aucun modèle. Télécharges-en un ou écris le nom.';

  @override
  String get localModelAddressInvalid =>
      'Adresse non valide. Exemple : 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Hors de ton réseau domestique, il faut une adresse https, sinon les photos circuleraient sans protection.';

  @override
  String get localModelCheckingTitle => 'Test du modèle…';

  @override
  String get localModelCheckingBody =>
      'Le premier démarrage peut prendre quelques minutes.';

  @override
  String get localModelWorkingTitle => 'Le modèle fonctionne';

  @override
  String get localModelFailedTitle => 'Le modèle ne répond pas correctement';

  @override
  String get localModelUnreachableTitle => 'Serveur inaccessible';

  @override
  String get localModelUnreachableBody =>
      'Vérifie que le programme est lancé, que l\'adresse est juste et que le téléphone est sur le même réseau.';

  @override
  String get localModelKeyRejected => 'Le serveur a refusé la clé API.';

  @override
  String get localModelMissing =>
      'Le serveur ne connaît pas ce modèle. Vérifie le nom ou l\'adresse.';

  @override
  String get localModelNoVision =>
      'Ce modèle ne lit pas les images. Choisis-en un qui le peut.';

  @override
  String get localModelIncompatible =>
      'Le serveur a répondu d\'une façon que l\'app ne comprend pas.';

  @override
  String get localModelFixAction => 'Modifier les données';

  @override
  String get localModelRemoveAction => 'Supprimer le modèle';

  @override
  String get localModelSavedToast => 'Modèle local enregistré';

  @override
  String get localModelRemovedToast => 'Modèle local supprimé';

  @override
  String get importTitle => 'Importer des opérations';

  @override
  String get importReading => 'Lecture du fichier…';

  @override
  String get importSaving => 'Enregistrement des opérations…';

  @override
  String importFoundTitle(int count) {
    return '$count opérations à importer';
  }

  @override
  String get importNothingTitle => 'Rien de nouveau à importer';

  @override
  String importPeriod(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Revenus ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Dépenses ($count)';
  }

  @override
  String get importSkippedTitle => 'Lignes ignorées';

  @override
  String get importSkippedDuplicates => 'Déjà dans l\'app';

  @override
  String get importSkippedTransfers => 'Virements entre tes comptes';

  @override
  String get importSkippedUnfinished => 'En attente, annulées ou refusées';

  @override
  String get importSkippedUnreadable => 'Sans date ou montant valide';

  @override
  String get importForeignTitle => 'Inclure les montants en d\'autres devises';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count opérations en $currencies. Le nombre reste le même, sans conversion.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Créer les catégories manquantes ($count)';
  }

  @override
  String get importMonthFirst => 'Le mois vient avant le jour';

  @override
  String get importMonthFirstSub =>
      'Les dates de ce fichier peuvent se lire de deux façons : vérifie la période ci-dessus.';

  @override
  String get importColumnsTitle => 'Colonnes du fichier';

  @override
  String get importColumnsHint =>
      'Si quelque chose ne va pas, touche une ligne et choisis la bonne colonne.';

  @override
  String get importColumnsNeeded =>
      'Je ne reconnais pas toutes les colonnes. Indique au moins la date et le montant.';

  @override
  String get importColumnNone => 'Aucune';

  @override
  String importColumnNumber(int number) {
    return 'Colonne $number';
  }

  @override
  String get importFieldDate => 'Date';

  @override
  String get importFieldAmount => 'Montant';

  @override
  String get importFieldIncome => 'Montant des revenus';

  @override
  String get importFieldExpense => 'Montant des dépenses';

  @override
  String get importFieldType => 'Revenu ou dépense';

  @override
  String get importFieldCategory => 'Catégorie';

  @override
  String get importFieldNote => 'Note';

  @override
  String get importFieldCurrency => 'Devise';

  @override
  String get importAction => 'Importer';

  @override
  String get importDoneTitle => 'Importation terminée';

  @override
  String get importErrorTitle => 'Impossible de lire le fichier';

  @override
  String get importErrorOldExcel =>
      'C\'est un ancien fichier Excel .xls ou il est protégé par un mot de passe. Ouvre-le avec Excel, Google Sheets ou LibreOffice, enregistre-le en .xlsx ou CSV et réessaie.';

  @override
  String get importErrorEmpty => 'Le fichier est vide ou dépasse 20 Mo.';

  @override
  String get importErrorUnreadable =>
      'Le contenu n\'est pas un tableau que l\'app connaît. Il faut un fichier CSV, Excel (.xlsx) ou OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Envoyer un avis';

  @override
  String get feedbackRowSub => 'Signale un problème ou propose une fonction';

  @override
  String get languageSearchHint => 'Rechercher une langue';

  @override
  String get languageSearchEmpty => 'Aucune langue trouvée.';

  @override
  String get amountsHiddenToast => 'Données masquées';

  @override
  String get amountsShownToast => 'Données visibles';

  @override
  String get helpRowTitle => 'Comment marche l\'app';

  @override
  String get helpRowSub => 'L\'essentiel, en mots simples';

  @override
  String get helpCycleTitle => 'D\'un salaire à l\'autre';

  @override
  String get helpCycleBody =>
      'Choisis le jour où tu es payé. Si c\'est le 27, pour l\'app le mois va du 27 au 26. Le grand montant dans Accueil est ce qu\'il te reste : les revenus moins les dépenses.';

  @override
  String get helpMoneyTitle => 'Revenus et dépenses';

  @override
  String get helpMoneyBody =>
      'Dans Finances, appuie sur Ajouter et écris ce que tu as dépensé ou reçu. Dans Graphique, tu vois où va l\'argent et tu peux fixer une limite pour chaque catégorie.';

  @override
  String get helpReceiptsTitle => 'Tickets';

  @override
  String get helpReceiptsBody =>
      'Photographie un ticket et l\'app essaie d\'écrire seule le montant, la date et le magasin. Elle peut se tromper : vérifie toujours avant d\'enregistrer.';

  @override
  String get helpCalendarTitle => 'Événements et listes';

  @override
  String get helpCalendarBody =>
      'Dans Calendrier, tu vois ce que tu as dépensé chaque jour, tu notes tes événements et tu fais des listes à cocher.';

  @override
  String get helpDataTitle => 'Où sont tes données';

  @override
  String get helpDataBody =>
      'Seulement sur ce téléphone, sans compte. Si tu perds le téléphone ou supprimes l\'app, tu perds aussi les données : garde une copie de temps en temps avec Exporter les données.';

  @override
  String get usageRowTitle => 'Comptage des utilisateurs actifs';

  @override
  String get usageRowSub => 'Compte qui utilise l\'app, sans nom ni montants';

  @override
  String get usageStepTitle =>
      'Pouvons-nous te compter parmi ceux qui utilisent l\'app ?';

  @override
  String get usageStepSubtitle =>
      'Cela sert seulement à savoir combien de personnes utilisent Diamond-Aevum. Rien d\'autre.';

  @override
  String get usageSentTitle => 'Ce qui est envoyé, une fois par jour';

  @override
  String get usageSentBody =>
      'Seulement que l\'app a été ouverte et, la première fois, qu\'il s\'agit d\'une nouvelle installation.';

  @override
  String get usageNotSentTitle => 'Ce qui n\'est pas envoyé';

  @override
  String get usageNotSentBody =>
      'Nom, e-mail, montants, opérations, événements et ce que tu fais dans l\'app.';

  @override
  String get usageChangeNote =>
      'Tu peux changer d\'avis à tout moment dans Réglages → Confidentialité.';

  @override
  String get usageAccept => 'Oui, comptez-moi';

  @override
  String get usageDecline => 'Non, merci';

  @override
  String get feedbackIntro => 'Ton message arrive en privé au développeur.';

  @override
  String get feedbackMessageLabel => 'Message';

  @override
  String get feedbackMessageHint =>
      'Qu\'est-ce qui ne marche pas ou que voudrais-tu ?';

  @override
  String get feedbackEmailLabel => 'E-mail';

  @override
  String get feedbackEmailHint => 'Seulement si tu veux une réponse';

  @override
  String feedbackAttached(String details) {
    return 'La langue, la version de l\'app et le système partent avec le message : $details.';
  }

  @override
  String get feedbackSend => 'Envoyer';

  @override
  String get feedbackSentTitle => 'Merci !';

  @override
  String get feedbackSentBody => 'Ton message est arrivé.';

  @override
  String get feedbackErrorEmail => 'Vérifie l\'e-mail : il semble mal écrit.';

  @override
  String get feedbackErrorTooMany =>
      'Trop d\'envois en peu de temps. Réessaie dans quelques minutes.';

  @override
  String get feedbackErrorFailed =>
      'Envoi impossible. Ton texte est toujours là : vérifie la connexion et réessaie.';

  @override
  String get recurringTitle => 'Paiements récurrents';

  @override
  String get recurringIntro =>
      'Loyer, abonnements, factures : note-les une fois et, le bon jour, l\'app les ajoute toute seule aux opérations. Aucun argent n\'est déplacé, tes comptes restent simplement à jour.';

  @override
  String get recurringNoteHint => 'Ex. Loyer';

  @override
  String get recurringEveryLabel => 'Se répète';

  @override
  String get repeatWeek => 'Chaque semaine';

  @override
  String get repeatMonth => 'Chaque mois';

  @override
  String get repeatTwoMonths => 'Tous les 2 mois';

  @override
  String get repeatThreeMonths => 'Tous les 3 mois';

  @override
  String get repeatYear => 'Chaque année';

  @override
  String get recurringNextLabel => 'Prochaine fois';

  @override
  String get recurringDeleteNote => 'Les opérations déjà ajoutées restent.';

  @override
  String recurringUpcoming(String amount) {
    return 'À venir avant la paie : $amount';
  }

  @override
  String get widgetDescription =>
      'Ce qu\'il te reste jusqu\'à la prochaine paie';

  @override
  String get widgetStale => 'Ouvre l\'app pour actualiser';

  @override
  String get securityWidgetRow => 'Afficher les montants dans le widget';

  @override
  String get securityWidgetSub =>
      'Si désactivé, le widget affiche des points : il se lit sans le code';

  @override
  String get helpRecurringTitle => 'Paiements récurrents';

  @override
  String get helpRecurringBody =>
      'Dans Finances, ouvre Paiements récurrents et note ce que tu paies toujours pareil, comme le loyer. Le bon jour, l\'app l\'ajoute toute seule.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Appuie longuement sur l\'écran d\'accueil du téléphone, choisis Widgets et cherche Diamond Aevum : tu vois ce qu\'il te reste sans ouvrir l\'app.';

  @override
  String widgetPayday(String days) {
    return '$days avant la paie';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'À venir $amount';
  }

  @override
  String get emailRowSub => 'Ou écris un e-mail';

  @override
  String get emailCopiedToast => 'Adresse e-mail copiée';
}
