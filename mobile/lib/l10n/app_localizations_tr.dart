// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finans';

  @override
  String get navBudget => 'Grafik';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navCalendar => 'Takvim';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonContinue => 'Devam';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonDone => 'Bitti';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonOptional => 'İsteğe bağlı';

  @override
  String get commonIncome => 'Gelirler';

  @override
  String get commonExpense => 'Giderler';

  @override
  String get commonIncomeSingle => 'Gelir';

  @override
  String get commonExpenseSingle => 'Gider';

  @override
  String get commonBalance => 'Bakiye';

  @override
  String get commonCategory => 'Kategori';

  @override
  String get commonCategories => 'Kategoriler';

  @override
  String get commonNote => 'Not';

  @override
  String get commonDate => 'Tarih';

  @override
  String get commonNoData => 'Bu dönemde işlem yok';

  @override
  String get wizardWelcomeTitle => 'Hoş geldin';

  @override
  String get wizardWelcomeSubtitle =>
      'Geleni ve gideni yaz, sonraki maaşa kadar elinde ne kaldığını gör.';

  @override
  String get wizardStart => 'Kuruluma başla';

  @override
  String get wizardStepIdentityTitle => 'Adın ne?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Adın ve soyadın yalnızca cihazında saklanır.';

  @override
  String get wizardFirstName => 'Ad';

  @override
  String get wizardLastName => 'Soyad';

  @override
  String get wizardFirstNameHint => 'örn. Deniz';

  @override
  String get wizardLastNameHint => 'örn. Yılmaz';

  @override
  String get wizardStepGenderTitle => 'Kendini nasıl tanımlıyorsun?';

  @override
  String get wizardStepGenderSubtitle =>
      'Profilini kişiselleştirmek için küçük bir ayrıntı.';

  @override
  String get wizardStepBirthTitle => 'Doğum günün ne zaman?';

  @override
  String get wizardStepBirthSubtitle =>
      'Doğum tarihin gizli kalır ve yalnızca bu cihazda saklanır.';

  @override
  String get wizardStepPaydayTitle => 'Maaşın ne zaman yatıyor?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Uygulama ayın 1\'inden 31\'ine değil, bir maaştan diğerine sayar. Böylece gerçekten ne kadar harcayabileceğini görürsün.';

  @override
  String get wizardStepAppearanceTitle => 'Görünümü seç';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Açık, koyu ve otomatik arasında istediğin zaman geçiş yap.';

  @override
  String get wizardGender => 'Cinsiyet';

  @override
  String get wizardGenderMale => 'Erkek';

  @override
  String get wizardGenderFemale => 'Kadın';

  @override
  String get wizardGenderPreferNot => 'Söylemek istemiyorum';

  @override
  String get wizardBirthDate => 'Doğum tarihi';

  @override
  String get wizardBirthDateSelect => 'Tarih seç';

  @override
  String get wizardEmail => 'E-posta';

  @override
  String get wizardEmailHint => 'ad@ornek.com';

  @override
  String get wizardStepIncomeTitle => 'Gelir ve maaş';

  @override
  String get wizardStepIncomeSubtitle =>
      'Maaşını aldığın günü seç: uygulama her ayı o günden saymaya başlar.';

  @override
  String get wizardMainIncomeSource => 'Ana gelir kaynağı';

  @override
  String get wizardEstimatedIncome => 'Tahmini aylık gelir';

  @override
  String wizardPaydayHelper(int day) {
    return 'Finans dönemin her ayın $day. günü başlar.';
  }

  @override
  String get wizardCurrency => 'Para birimi';

  @override
  String get wizardStepSpendingTitle => 'En çok neye harcıyorsun?';

  @override
  String get wizardStepSpendingSubtitle =>
      'En sık harcama kategorilerini seç: istediğin zaman değiştirebilirsin.';

  @override
  String get wizardFinish => 'Diamond-Aevum\'a gir';

  @override
  String get incomeSourceSalary => 'Maaş';

  @override
  String get incomeSourceFreelance => 'Serbest çalışma';

  @override
  String get incomeSourceBusiness => 'İşletme';

  @override
  String get incomeSourcePension => 'Emekli maaşı';

  @override
  String get incomeSourceOther => 'Diğer';

  @override
  String homeGreeting(String name) {
    return 'Merhaba, $name';
  }

  @override
  String get homeCycleNet => 'Kullanılabilir';

  @override
  String get homeVsLastMonth => 'geçen aya göre';

  @override
  String get homeNextPaydayLabel => 'Sonraki maaş';

  @override
  String commonDaysShort(int days) {
    return '$days g';
  }

  @override
  String get homeQuickAddEvent => 'Etkinlik';

  @override
  String get homeTodayAgenda => 'Bugünün planı';

  @override
  String get homeNoEventsToday => 'Bugün için etkinlik yok.';

  @override
  String get homeRecentCategories => 'Son kullanılan kategoriler';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem',
      one: '1 işlem',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Tümünü gör';

  @override
  String get homeNoMovements =>
      'Başlamak için ilk gelirini veya giderini ekle.';

  @override
  String get financeTitle => 'Finans';

  @override
  String get financeViewTitle => 'Finans görünümü';

  @override
  String get financeViewColumns => 'Sütunlar';

  @override
  String get financeViewColumnsSub => 'Gelir ve gider karşılaştırması';

  @override
  String get financeViewTrend => 'Gidişat';

  @override
  String get financeViewTrendSub => 'Gün gün elinde kalan';

  @override
  String get financeViewDays => 'Günler';

  @override
  String get financeViewDaysSub => 'En çok harcadığın günler';

  @override
  String get financeViewCompact => 'Sade';

  @override
  String get financeViewCompactSub => 'Grafiksiz, doğrudan işlemler';

  @override
  String get financeTrendLeft => 'Elinde kalan';

  @override
  String get financeTrendToday => 'Bugün';

  @override
  String get financeDaysTitle => 'Gün gün giderler';

  @override
  String get financeDaysLess => 'Az';

  @override
  String get financeDaysMore => 'Çok harcama';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sonraki maaşa $count gün',
      one: 'Sonraki maaşa 1 gün',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Maaş dönemi';

  @override
  String get financeChartTitle => 'Dönemlere göre gelir ve gider';

  @override
  String get financeTransactionsTitle => 'Dönem işlemleri';

  @override
  String get financeAddTransaction => 'Yeni işlem';

  @override
  String get financeEditTransaction => 'İşlemi düzenle';

  @override
  String get financeNoteHint => 'örn. market, kira, maaş...';

  @override
  String get financeAllFilter => 'Tümü';

  @override
  String get budgetTitle => 'Grafik';

  @override
  String get budgetTabBoth => 'İkisi de';

  @override
  String get budgetTabExpenses => 'Giderler';

  @override
  String get budgetTabIncome => 'Gelirler';

  @override
  String get budgetDetailExpenses => 'Gider ayrıntısı';

  @override
  String get budgetDetailIncome => 'Gelir ayrıntısı';

  @override
  String get budgetTotalIncome => 'Toplam gelir';

  @override
  String get budgetTotalExpenses => 'Toplam gider';

  @override
  String get budgetSavingsRate => 'Birikim';

  @override
  String get budgetManageCategories => 'Kategorileri yönet';

  @override
  String get budgetAddCategory => 'Yeni kategori';

  @override
  String get budgetEditCategory => 'Kategoriyi düzenle';

  @override
  String get budgetCategoryName => 'Kategori adı';

  @override
  String get budgetCategoryColor => 'Renk';

  @override
  String get budgetCategoryIcon => 'Simge';

  @override
  String get budgetNoExpensesCycle => 'Bu dönemde gider yok.';

  @override
  String get budgetNoIncomeCycle => 'Bu dönemde gelir yok.';

  @override
  String get budgetPageTitle => 'Bütçe';

  @override
  String get budgetPeriodCycle => 'Maaş dönemi';

  @override
  String get budgetPeriodMonth => 'Ay';

  @override
  String get budgetOverallTitle => 'Bütçeye genel bakış';

  @override
  String get budgetEmptyHint =>
      'Aşmak istemediğin harcama sınırını belirlemek için aşağıdan bir kategoriye dokun.';

  @override
  String budgetRemainingLabel(String amount) {
    return '$amount kaldı';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Bütçe $amount aşıldı';
  }

  @override
  String get budgetCategoriesHeader => 'Kategori sınırları';

  @override
  String get budgetLimitAmountLabel => 'Harcama sınırı';

  @override
  String get budgetRemoveLimit => 'Sınırı kaldır';

  @override
  String get budgetNoLimitSet => 'Sınır yok';

  @override
  String get budgetTapToSetLimit => 'Bütçe belirlemek için dokun';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get calendarViewYear => 'Yıl';

  @override
  String get calendarAddEvent => 'Yeni etkinlik';

  @override
  String get calendarEditEvent => 'Etkinliği düzenle';

  @override
  String get calendarEventTitle => 'Başlık';

  @override
  String get calendarEventTitleHint => 'örn. kira ödemesi, spor salonu...';

  @override
  String get calendarEventTime => 'Saat';

  @override
  String get calendarPaydayMarker => 'Maaş günü';

  @override
  String get calendarEventsForDay => 'Bu günün etkinlikleri';

  @override
  String get calendarMovementsForDay => 'Bu günün işlemleri';

  @override
  String get calendarNoEventsDay => 'Bu tarihte etkinlik yok.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionFinance => 'Dönem ve finans';

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get settingsSectionLanguage => 'Dil';

  @override
  String get settingsSectionPermissions => 'İzinler';

  @override
  String get settingsSectionAdvanced => 'Gelişmiş';

  @override
  String get settingsSectionInfo => 'Bilgi';

  @override
  String get settingsCameraRow => 'Kamera';

  @override
  String get settingsGalleryRow => 'Galeri';

  @override
  String get settingsAuthorRow => 'Geliştirici';

  @override
  String get settingsLicenseRow => 'Lisans';

  @override
  String get settingsSectionDebug => 'Test araçları (Debug)';

  @override
  String get settingsEditProfile => 'Profili düzenle';

  @override
  String get settingsPaydayRow => 'Maaş günü';

  @override
  String get financeChooseCategory => 'Bir kategori seç';

  @override
  String get financeShowMore => 'Daha fazla göster';

  @override
  String financeSavedInPeriod(String range) {
    return '$range dönemine kaydedildi';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Her ayın $day. günü';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Tahmini aylık gelir';

  @override
  String get settingsCurrencyRow => 'Para birimi';

  @override
  String get settingsCategoriesRow => 'Kategorileri yönet';

  @override
  String get settingsThemeMode => 'Parlaklık';

  @override
  String get settingsThemeAuto => 'Otomatik';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsLanguageRow => 'Uygulama dili';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String get settingsDebugEnabledToast => 'Debug modu açıldı';

  @override
  String get settingsDebugDisabledToast => 'Debug modu kapatıldı';

  @override
  String get settingsDebugSeedData => 'Test verisi yükle';

  @override
  String get settingsDebugSeedDataSub =>
      'Geçerli döneme örnek gelir, gider ve etkinlik ekler';

  @override
  String get settingsDebugSeedDone => 'Test verileri geçerli döneme eklendi';

  @override
  String get settingsDebugClearData => 'İşlemleri ve takvimi temizle';

  @override
  String get settingsDebugClearDataSub =>
      'Kayıtlı tüm işlem ve etkinlikleri siler';

  @override
  String get settingsDebugClearDone => 'İşlemler ve etkinlikler silindi';

  @override
  String get settingsDebugResetCategories => 'Varsayılan kategorilere dön';

  @override
  String get settingsDebugResetCategoriesSub =>
      '12 gelir ve 12 gider kategorisini geri getirir';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Varsayılan kategoriler geri getirildi';

  @override
  String get settingsRestartWizard => 'İlk kurulumu tekrarla';

  @override
  String get settingsRestartWizardSub =>
      'Profili, maaş gününü ve tercihleri yeniden ayarla';

  @override
  String get settingsSectionDataSync => 'Veri eşitleme';

  @override
  String get settingsSearchHint => 'Ayarlarda ara...';

  @override
  String settingsSearchEmpty(String query) {
    return '“$query” için ayar bulunamadı';
  }

  @override
  String get settingsProServerRow => 'Hesap ve kişisel sunucu';

  @override
  String get settingsProServerRowSub =>
      'Eşitleme ve yedekler için kendi sunucunu bağla';

  @override
  String get settingsProServerSubtitle =>
      'Verileri ve yedekleri cihazların arasında eşitlemek için hesabını kişisel bir sunucuya bağla.';

  @override
  String get settingsProServerUrlLabel => 'Sunucu adresi';

  @override
  String get settingsProServerTokenLabel => 'Hesap / Token';

  @override
  String get settingsProAiRow => 'Fiş okuyucular';

  @override
  String get settingsProAiRowSub =>
      'Fişlerini kim okuyor: telefon mu, yapay zekâ mı';

  @override
  String get settingsProAiEyebrow => 'YAPAY ZEKÂ İLE FİŞ TARAMA';

  @override
  String get settingsProAiSheetTitle => 'Fiş okuyucular';

  @override
  String get settingsProAiSubtitle =>
      'Fişin fotoğrafını çekersin, uygulama tutarı, tarihi ve mağazayı kendisi yazar. Kimin okuyacağını seç: birden fazlasını açabilirsin.';

  @override
  String get settingsProUnavailableNotice =>
      'Bu PRO özellik henüz etkin değil; gelecek bir güncellemede gelecek.';

  @override
  String get aiConfigureAction => 'Kur';

  @override
  String aiConfigureProviderTitle(String provider) {
    return '$provider kurulumu';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return '$provider düzenle';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return '$provider API anahtarını alma';
  }

  @override
  String get aiKeyGuideGemini =>
      'API anahtarı kişisel bir koddur: uygulamanın Gemini\'yi senin hesabınla kullanmasını sağlar. Google AI Studio\'yu aç, Google ile giriş yap, “Create API key” düğmesine bas, kodu kopyala ve buraya yapıştır.';

  @override
  String get aiKeyGuideClaude =>
      'API anahtarı kişisel bir koddur: uygulamanın Claude\'u senin hesabınla kullanmasını sağlar. Claude Console\'u aç, API Keys bölümüne git, bir anahtar oluştur ve buraya yapıştır. Ücretlidir: hesabında bakiye olmalı ve her fişin bir maliyeti vardır.';

  @override
  String get aiKeyGuideChatGpt =>
      'API anahtarı kişisel bir koddur: uygulamanın ChatGPT\'yi senin hesabınla kullanmasını sağlar. OpenAI Platform\'u aç, API Keys bölümüne git, bir anahtar oluştur ve buraya yapıştır. Ücretlidir: hesabında bakiye olmalı ve her fişin bir maliyeti vardır. ChatGPT aboneliği API\'yi kapsamaz.';

  @override
  String get aiGeminiConsentTitle => 'Koşullar ve gizlilik';

  @override
  String get aiGeminiConsentDataHeading => 'Veriler cihazından çıkar';

  @override
  String get aiGeminiConsentDataBody =>
      '• Bir fiş taradığında fotoğraf telefonundan çıkar ve kişisel API anahtarınla HTTPS üzerinden doğrudan Google Gemini API\'sine gönderilir.\n• Uygulama aracı sunucu kullanmaz: okunan veriler ve anahtarın yalnızca cihazında saklanır.\n• Fotoğraf çekmeden önce gereksiz hassas bilgileri (örn. kart numarası) kapat.';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Avrupa Ekonomik Alanı, İsviçre ve Birleşik Krallık: Google\'ın koşullarına göre gönderilen fotoğraf ve veriler ürünlerini geliştirmek için kullanılmaz.\n• Diğer ülkeler: ücretsiz kotada Google fotoğraf ve verileri ürünlerini ve yapay zekâ modellerini geliştirmek için kullanabilir ve bunları insanlar okuyabilir.\n• Sınırlar ve olası ücretler Google hesabına bağlıdır.';

  @override
  String get aiGeminiConsentAcceptButton => 'Kabul et ve devam et';

  @override
  String get aiRemoveKeyAction => 'API anahtarını kaldır';

  @override
  String aiKeySavedToast(String provider) {
    return '$provider API anahtarı kaydedildi';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return '$provider API anahtarı kaldırıldı';
  }

  @override
  String get receiptScanButton => 'Fiş tara';

  @override
  String get receiptScanButtonSub =>
      'Kamera veya galeriden tutarı, tarihi ve mağazayı okur';

  @override
  String get receiptScanAnalyzing => 'Fiş inceleniyor...';

  @override
  String get receiptScanAnalyzingSub =>
      'Uygulamadan çıkarsan bildirim göndeririz';

  @override
  String get receiptScanConfirmHint =>
      'Fiş verileri okundu: alanları kontrol et ve Kaydet\'e dokun.';

  @override
  String get receiptScanMissingAmountHint =>
      'Toplam kesin olarak okunamadı: tutarı elle gir veya daha net bir fotoğraf çek.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider API anahtarını reddetti. Ayarlar → Gelişmiş bölümünden kontrol et.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return '$provider istek sınırına ulaşıldı. Daha sonra tekrar dene.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider yanıt vermiyor: bağlantını kontrol et ve birazdan tekrar dene.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Fiş okunamadı. Daha net bir fotoğrafla tekrar dene.';

  @override
  String get receiptScanNotifTitle => 'Fiş taraması tamamlandı';

  @override
  String get receiptScanNotifReadyFallback => 'Onaylamak için uygulamayı aç';

  @override
  String get receiptScanNotifError =>
      'Fiş okunamadı. Tekrar denemek için uygulamayı aç.';

  @override
  String get settingsOcrRowTitle => 'Cihazda OCR';

  @override
  String get settingsOcrRowSubAndroid =>
      'Telefon fişi kendisi okur. Ücretsizdir ve fotoğraf burada kalır.';

  @override
  String get settingsOcrRowSubIos =>
      'Telefon fişi kendisi okur. Ücretsizdir ve fotoğraf burada kalır.';

  @override
  String get settingsOcrEnhanceTitle => 'Görüntüyü daha okunur yap';

  @override
  String get settingsOcrEnhanceSub =>
      'Daha iyi okunması için fotoğrafı düzeltir ve aydınlatır';

  @override
  String get settingsReceiptEngineTitle => 'Varsayılan okuyucu';

  @override
  String get receiptScanButtonSubOcr =>
      'Fotoğraf çek: telefon tutarı, tarihi ve mağazayı yazar';

  @override
  String get receiptScanAnalyzingOcr => 'Fiş OCR ile okunuyor...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Telefon okuyor: fotoğraf burada kalır';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Okunabilir metin bulunamadı. Daha net ve iyi aydınlatılmış bir fotoğraf dene.';

  @override
  String get settingsSectionCalendar => 'Takvim';

  @override
  String get settingsCalendarSyncRow => 'Cihaz takvimleri';

  @override
  String get settingsCalendarSyncRowSub =>
      'Google, iCloud ve Outlook etkinliklerini de burada gör';

  @override
  String get settingsCalendarSyncBadge => 'Yakında';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Telefonunda zaten olan etkinlikleri uygulamada gör. Burada oluşturdukların takviminde de görünür.';

  @override
  String get calendarSyncNativeExplain =>
      'İzni yalnızca bir kez verirsin: hesaplarına yeniden girmen gerekmez ve internetsiz de çalışır.';

  @override
  String get calendarSyncGrantButton => 'Takvimleri bağla';

  @override
  String get calendarSyncConnectedToast => 'Cihaz takvimleri bağlandı';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Cihazdan $count etkinlik eşitlendi';
  }

  @override
  String get calendarSyncToggleTitle => 'Takvimleri eşitle';

  @override
  String get calendarSyncToggleSub =>
      'Cihazdaki etkinlikleri Takvim\'de ve Ana sayfada gösterir';

  @override
  String get calendarSyncVisibleHeading => 'GÖRÜNEN TAKVİMLER';

  @override
  String get calendarSyncRefreshAction => 'Yenile';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Bu cihazda takvim bulunamadı. Önce sistem ayarlarından bir Google, iCloud veya Outlook hesabı ekle.';

  @override
  String get calendarSyncDefaultWriteHeading =>
      'YENİ ETKİNLİKLERİ ŞURAYA KAYDET';

  @override
  String get settingsNotificationsRow => 'Bildirimler';

  @override
  String get settingsNotificationsOn => 'Açık';

  @override
  String get settingsNotificationsOff => 'Kapalı';

  @override
  String get notificationsEyebrow => 'Bildirimler';

  @override
  String get notificationsTitle => 'Dönemini takip et';

  @override
  String get notificationsSubtitle =>
      'Maaş gününde ve fiş hazır olduğunda bir uyarı. Başka bir şey yok.';

  @override
  String get notificationsBenefitPayday =>
      'Maaş gününde, yeni dönem başlarken uyarı';

  @override
  String get notificationsAllowButton => 'Bildirimleri aç';

  @override
  String get notificationsDisableButton => 'Bildirimleri kapat';

  @override
  String get notificationsActiveBadge => 'Bildirimler açık';

  @override
  String get notificationsLaterButton => 'Şimdi değil';

  @override
  String get notificationsDontAskAgainButton => 'Bir daha sorma';

  @override
  String get permissionDisableInApp => 'İzni kapat';

  @override
  String get permissionOpenSystemSettings => 'Cihaz ayarlarını aç';

  @override
  String get settingsUpdatesSection => 'Güncellemeler';

  @override
  String get settingsUpdatesRow => 'Uygulama güncellemeleri';

  @override
  String get settingsUpdatesRowSub => 'Android için yeni sürümleri denetler';

  @override
  String get settingsUpdatesChannel => 'Kararlı kanal';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Yeni sürüm var: v$version (derleme $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'Güncellemeler şu anda denetlenemiyor';

  @override
  String get wizardStepPasscodeTitle => 'Kodla koru';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Şimdi 4 veya 6 haneli bir kod belirle ya da geç ve daha sonra Güvenlik bölümünden ayarla.';

  @override
  String get wizardStepAiTitle => 'Fişlerini tara';

  @override
  String get wizardStepAiSubtitle =>
      'Fişin fotoğrafını çek, gider kendiliğinden dolsun.';

  @override
  String get wizardAiSlide1Title => 'Çek ve bitti';

  @override
  String get wizardAiSlide1Body =>
      'Bir fişin fotoğrafını çek veya galeriden seç: toplam, tarih, saat ve mağaza kendiliğinden dolar.';

  @override
  String get wizardAiSlide2Title =>
      'Daha doğru sonuç mu istiyorsun? Yapay zekâyı kullan';

  @override
  String get wizardAiSlide2Body =>
      'Gemini, Claude veya ChatGPT gibi bir hizmet, fişi telefonun yerine okuyabilir. Bunun için API anahtarı gerekir: sitelerinde oluşturup buraya yapıştırdığın kişisel bir kod.';

  @override
  String get wizardAiSlide3Title => 'Tam denetim, hızlı onay';

  @override
  String get wizardAiSlide3Body =>
      'Kaydetmeden önce bilgileri hep sen kontrol edersin. Hizmeti istediğin zaman Ayarlar → Gelişmiş bölümünden değiştirebilir veya kapatabilirsin.';

  @override
  String get wizardReceiptsEyebrow => 'FİŞLER';

  @override
  String get wizardOcrSlideTitle => 'Her şey telefonda, anahtarsız';

  @override
  String get wizardOcrSlideBody =>
      'Telefonun fişteki yazıyı tanır; toplamı, tarihi ve mağazayı bulur. Fotoğraf kimseye gönderilmez.';

  @override
  String get ocrIntroTitle => 'OCR nasıl çalışır';

  @override
  String get ocrIntroBody =>
      'OCR, optik karakter tanıma demektir: telefonun fotoğraftaki yazıyı uygulamanın kullanabileceği sözcük ve sayılara çevirir.';

  @override
  String get ocrIntroStep1 =>
      'Fişin fotoğrafını çeker veya galeriden birini seçersin.';

  @override
  String get ocrIntroStep2 =>
      'Telefon yazıyı okur, uygulama toplamı, tarihi ve mağazayı arar.';

  @override
  String get ocrIntroStep3 => 'Verileri kontrol eder ve gideri kaydedersin.';

  @override
  String get ocrIntroNote =>
      'Ücretsizdir ve fotoğraf telefonda okunur. Solmuş veya buruşuk fişlerde yanılabilir: böyle durumlarda yapay zekâ genelde daha doğrudur.';

  @override
  String get ocrIntroActivate => 'OCR\'yi aç';

  @override
  String get ocrIntroEnabled => 'OCR açık';

  @override
  String get ocrIntroDeactivate => 'OCR\'yi kapat';

  @override
  String get wizardProvidersActive => 'Etkin okuyucular';

  @override
  String get wizardOcrRowSub => 'Telefon okur, ücretsiz';

  @override
  String get securityNotifDetailsRow => 'Bildirim içeriğini göster';

  @override
  String get securityNotifDetailsSub =>
      'Kapalıyken tutar ve mağaza bildirimlerde görünmez';

  @override
  String get securitySectionTitle => 'Güvenlik';

  @override
  String get securityPasscodeRow => 'Kod kilidi';

  @override
  String get securityPasscodeActive => 'Kod açık';

  @override
  String get securityPasscodeNotSet => 'Kod ayarlanmadı';

  @override
  String get securitySetPasscode => 'Kod belirle';

  @override
  String get securityChangePasscode => 'Kodu değiştir';

  @override
  String get securityRemovePasscode => 'Kodu kaldır';

  @override
  String securityCreatePinDynamic(int digits) {
    return '$digits haneli bir kod oluştur';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits hane';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Geçerli kodu gir';

  @override
  String get securityVerifyToRemoveTitle => 'Kaldırmak için kodu gir';

  @override
  String get securityTimeoutRow => 'Kod iste';

  @override
  String get securityTimeoutImmediate => 'Hemen';

  @override
  String get securityTimeout1Min => '1 dakika sonra';

  @override
  String securityTimeoutMinutes(int minutes) {
    return '$minutes dakika sonra';
  }

  @override
  String get securityConfirmPinTitle => 'Kodu onayla';

  @override
  String get securityEnterPinTitle => 'Kodu gir';

  @override
  String get securityPinWrong => 'Kod yanlış, tekrar dene';

  @override
  String get securityPinMismatch => 'Kodlar eşleşmiyor';

  @override
  String get securityPasscodeSavedToast => 'Kod kaydedildi';

  @override
  String get securityPasscodeRemovedToast => 'Kod kaldırıldı';

  @override
  String get securityBiometricLabel => 'Biyometrik kilit açma';

  @override
  String get securityFingerprintLabel => 'Parmak izi';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Önce cihaz ayarlarından parmak izi veya yüz ekle';

  @override
  String get securityBiometricSub =>
      'Uygulamanın kilidini yüzünle veya parmak izinle hızlıca aç';

  @override
  String get securityBiometricReason =>
      'Diamond-Aevum\'un kilidini açmak için kimliğini doğrula';

  @override
  String get securityShakeToHideRow => 'Tutarları gizlemek için salla';

  @override
  String get securityShakeToHideSub =>
      'Biri mi bakıyor? Telefonu salla, tutarlar kaybolsun. Görmek için yeniden salla.';

  @override
  String get securityHideAmountsRow => 'Tutarları gizle';

  @override
  String get securityHideAmountsSub => 'Rakamların yerine noktalar görürsün';

  @override
  String get exportRowTitle => 'Verileri dışa aktar';

  @override
  String get exportRowSub =>
      'Excel ile açmak için işlemlerin bir kopyasını kaydet';

  @override
  String get importRowTitle => 'Verileri içe aktar';

  @override
  String get importRowSub =>
      'Başka bir uygulamadan, bankadan veya Excel\'den işlemleri getir';

  @override
  String get exportSheetTitle => 'İşlemleri dışa aktar';

  @override
  String get exportFormatLabel => 'Dosya biçimi';

  @override
  String get exportPeriodLabel => 'Tarih aralığı';

  @override
  String get exportRange30 => 'Son 30 gün';

  @override
  String get exportRange60 => 'Son 60 gün';

  @override
  String get exportRange365 => 'Son 365 gün';

  @override
  String get exportRangeAll => 'Tümü';

  @override
  String get exportRangeCustom => 'Özel';

  @override
  String get exportDateFrom => 'Başlangıç';

  @override
  String get exportDateTo => 'Bitiş';

  @override
  String exportCountPreview(int count) {
    return 'Dışa aktarmak için $count işlem seçildi';
  }

  @override
  String get exportActionButton => 'Dosyayı dışa aktar';

  @override
  String get exportNoTransactions => 'Seçilen dönemde işlem yok.';

  @override
  String exportSuccessMessage(int count) {
    return '$count işlem dışa aktarıldı';
  }

  @override
  String importSuccessMessage(int count) {
    return '$count işlem içe aktarıldı';
  }

  @override
  String get avatarPickerTitle => 'Profil fotoğrafı';

  @override
  String get avatarChangePhoto => 'Profil fotoğrafını değiştir';

  @override
  String get avatarChooseGallery => 'Galeri';

  @override
  String get avatarTakePhoto => 'Fotoğraf çek';

  @override
  String get avatarCameraErrorToast => 'Bu cihazda kamera açılamıyor';

  @override
  String get debugLogsTitle => 'Sistem günlükleri';

  @override
  String get debugLogsSub => 'Cihazda kayıtlı günlükleri gör ve dışa aktar';

  @override
  String get debugLogsExportAction => 'Dışa aktar';

  @override
  String get debugLogsClearAction => 'Günlükleri temizle';

  @override
  String get debugLogsExportedToast => 'Günlük dosyası dışa aktarıldı';

  @override
  String get debugLogsClearedToast => 'Günlükler temizlendi';

  @override
  String get debugLogsEmpty => 'Seçilen filtre için günlük yok';

  @override
  String get debugDistributionTitle => 'Android kanalı (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Bağımsız APK\'yı veya Google Play sürümünü taklit eder';

  @override
  String get debugPlayIntro => 'Açılış animasyonunu oynat';

  @override
  String get debugPlayIntroSub =>
      'Verilerine dokunmadan ilk açılış animasyonunu tekrarlar';

  @override
  String get debugTestUpdatePrompt => 'Güncelleme uyarısını dene';

  @override
  String get debugTestUpdatePromptSub =>
      'Etkin platform ve kanal için uyarının önizlemesi';

  @override
  String get updatePromptTitle => 'Güncelleme var';

  @override
  String get updatePromptIosBody =>
      'Diamond-Aevum\'un yeni sürümü çıktı. En yeni özellikler ve iyileştirmeler için uygulamayı güncelle.';

  @override
  String get updatePromptPlayStoreBody =>
      'Diamond-Aevum\'un yeni sürümü Google Play\'de. Uygulamayı mağazadan güncelle.';

  @override
  String get updatePromptStandaloneBody =>
      'Yeni bir sürüm var. Doğrudan uygulamadan indirip kurabilirsin.';

  @override
  String get updateStandaloneDownloadAction => 'İndir ve güncelle';

  @override
  String get updateInstallNowAction => 'Güncellemeyi kur';

  @override
  String get updateStandaloneReadyBody => 'APK indirildi: kurulmaya hazır.';

  @override
  String get updateChangelogTitle => 'Yenilikler';

  @override
  String get updateDownloadFailed =>
      'İndirme başarısız. Daha sonra tekrar dene.';

  @override
  String get updateInstallPermissionToast =>
      'Bu kaynaktan kuruluma izin ver, sonra yeniden Kur\'a dokun.';

  @override
  String get permissionCameraGrantedToast => 'Kamera erişimi açıldı';

  @override
  String get permissionCameraDeniedToast => 'Kamera erişimi reddedildi';

  @override
  String get permissionGalleryGrantedToast => 'Fotoğraf erişimi açıldı';

  @override
  String get permissionGalleryDeniedToast => 'Fotoğraf erişimi reddedildi';

  @override
  String get avatarResetDefault => 'Varsayılan';

  @override
  String get avatarTabMesh => 'Renk geçişleri';

  @override
  String get avatarTabPalettes => 'Renk paletleri';

  @override
  String get avatarCropSquareTitle => 'Kare kırpma 1:1';

  @override
  String get avatarCropSquareHint =>
      'Karenin içinde yakınlaştır veya sürükle: profilinde yuvarlak görünür.';

  @override
  String get settingsThemesLightGroup => 'Açık temalar';

  @override
  String get settingsThemesDarkGroup => 'Koyu temalar';

  @override
  String get settingsThemesShowMore => 'Daha fazla göster';

  @override
  String get settingsThemesShowLess => 'Daha az göster';

  @override
  String get themeClassicWhite => 'Klasik beyaz';

  @override
  String get themeClassicDark => 'Klasik koyu';

  @override
  String get themeLightPorcelain => 'Porselen';

  @override
  String get themeLightGlacier => 'Buzul';

  @override
  String get themeLightCashmere => 'Kaşmir';

  @override
  String get themeLightRoseQuartz => 'Pembe kuvars';

  @override
  String get themeLightBotanical => 'Botanik';

  @override
  String get themeLightBordeaux => 'Fildişi yakut';

  @override
  String get themeLightPeachAqua => 'Şeftali ve adaçayı';

  @override
  String get themeLightSkyCream => 'Krem gökyüzü';

  @override
  String get themeDarkObsidian => 'Kehribar arduvaz';

  @override
  String get themeDarkNightfall => 'Gece yarısı';

  @override
  String get themeDarkPinewood => 'Çam ormanı';

  @override
  String get themeDarkVelvetPlum => 'Gece yakutu';

  @override
  String get themeDarkTwilight => 'Lavanta';

  @override
  String get themeDarkMochaGold => 'Şampanya';

  @override
  String get themeDarkCobalt => 'Kobalt';

  @override
  String get themeDarkEmerald => 'Zümrüt';

  @override
  String get settingsUpdatesAutoCheck => 'Otomatik denetim';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Uygulamayı açtığında yeni sürüm varsa sana söyler';

  @override
  String get settingsUpdatesCheckNow => 'Güncellemeleri denetle';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum güncel';

  @override
  String get catIncSalary => 'Maaş';

  @override
  String get catIncGifts => 'Hediyeler';

  @override
  String get catIncOtherIncome => 'Diğer gelirler';

  @override
  String get catIncLoan => 'Kredi';

  @override
  String get catIncParentalLeave => 'Ebeveyn izni';

  @override
  String get catIncInsurance => 'Sigorta ödemesi';

  @override
  String get catIncRefunds => 'İadeler';

  @override
  String get catIncSales => 'Satışlar';

  @override
  String get catIncInvestments => 'Yatırımlar';

  @override
  String get catIncBonus => 'İkramiye';

  @override
  String get catIncRent => 'Kira geliri';

  @override
  String get catIncOther => 'Diğer';

  @override
  String get catExpGroceries => 'Market';

  @override
  String get catExpHome => 'Ev';

  @override
  String get catExpLeisure => 'Eğlence';

  @override
  String get catExpHealth => 'Sağlık';

  @override
  String get catExpShopping => 'Alışveriş';

  @override
  String get catExpTransport => 'Ulaşım';

  @override
  String get catExpStudy => 'Eğitim';

  @override
  String get catExpGifts => 'Hediyeler';

  @override
  String get catExpBeauty => 'Güzellik';

  @override
  String get catExpWork => 'İş';

  @override
  String get catExpOther => 'Diğer';

  @override
  String get catExpFuel => 'Yakıt';

  @override
  String get settingsSectionPrivacy => 'Gizlilik';

  @override
  String get settingsSectionFeedback => 'Geri bildirim';

  @override
  String get privacyRowTitle => 'Gizlilik politikası';

  @override
  String get privacyRowSub =>
      'Uygulama hangi verileri kullanır ve bunlar nereye gider';

  @override
  String get legalNotesRowTitle => 'Yasal bilgiler';

  @override
  String get legalNotesRowSub => 'Para, fişler ve markalar: bilmen gerekenler';

  @override
  String get legalUpdated => 'Son güncelleme: 1 Ocak 2027';

  @override
  String get legalStorageTitle => 'Verilerin cihazında kalır';

  @override
  String get legalStorageBody =>
      'Profil, işlemler, bütçeler, kategoriler, etkinlikler ve tercihler yalnızca bu cihazda saklanır. Geliştiricinin bunları alan bir sunucusu yoktur; onları göremez ve toplamaz. Kodun (karma değeri olarak) ve API anahtarların sistemin güvenli deposunda tutulur.';

  @override
  String get legalNetworkTitle => 'Uygulama internete ne zaman bağlanır';

  @override
  String get legalNetworkBody =>
      '• Güncellemeler: uygulama GitHub\'dan bir sürüm dosyası okur ve istersen güncellemeyi oradan indirir. GitHub, IP adresin gibi teknik verileri alır.\n• Gemini, Claude veya ChatGPT ile tarama, yalnızca açarsan: fişin fotoğrafı API anahtarınla Google\'a, Anthropic\'e veya OpenAI\'a gönderilir.\n• Yerel model, yalnızca açarsan: fotoğraf girdiğin adrese gönderilir.\n• Android cihazlarda OCR: fotoğraf ve metin telefonda işlenir, ancak Google\'ın ML Kit bileşeni Google\'a teknik kullanım ve performans verileri gönderir. iPhone\'da tanıma, cihazdaki Apple Vision ile yapılır.\n• Etkin kullanıcılar, yalnızca kabul edersen: uygulama günde bir kez geliştiricinin sitesine açıldığını ve ilk seferde bunun yeni bir kurulum olduğunu bildirir. Kimlik bilgisi veya içeriğini göndermez: site yalnızca her günün toplam açılış sayısını saklar. Her bağlantıda olduğu gibi, siteyi barındıran Cloudflare IP adresini alır; geliştirici bunu saklamaz.\n• Geri bildirim, yalnızca Gönder\'e bastığında: aynı site mesajını, yazarsan e-postanı, dili, uygulama sürümünü ve sistemi alır.';

  @override
  String get legalPermissionsTitle => 'İzinler';

  @override
  String get legalPermissionsBody =>
      'Kamera, fotoğraflar, takvim, bildirimler ve biyometri isteğe bağlıdır ve yalnızca ilgili özellikler için kullanılır. Uygulama parmak izi veya yüz verini asla almaz. İzinleri istediğin zaman sistem ayarlarından geri alabilirsin.';

  @override
  String get legalRightsTitle => 'Verilerin senin denetiminde';

  @override
  String get legalRightsBody =>
      'Verilerini uygulamada düzenleyebilir, işlemleri CSV veya Excel olarak dışa aktarabilir ve Ayarlar → Tehlikeli bölge → Tüm verileri sil yolundan her şeyi silebilirsin. Google, Anthropic, OpenAI veya GitHub\'ın işlediği veriler için kendi politikaları geçerlidir.';

  @override
  String get legalFinanceTitle => 'Finansal danışmanlık değildir';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum kişisel bir kayıt aracıdır. Finans, vergi, muhasebe veya yatırım danışmanlığı vermez, banka hesaplarına bağlanmaz ve para taşımaz.';

  @override
  String get legalReceiptsTitle => 'Fişler ve otomatik okuma';

  @override
  String get legalReceiptsBody =>
      'Yapay zekâ veya OCR\'nin okuduğu değerler yanlış olabilir: kaydetmeden önce hep kontrol et. Tarama, asıl belgenin yerini tutmaz: garanti, indirim veya vergi için gerekiyorsa belgeyi sakla.';

  @override
  String get legalTrademarksTitle => 'Ticari markalar';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple ve diğer ad ve logolar sahiplerine aittir. Diamond-Aevum bağımsız bir projedir; onlarla bağlantılı veya onlarca onaylı değildir.';

  @override
  String get legalContactTitle => 'İletişim';

  @override
  String get legalContactBody =>
      'Soruların için “Geri bildirim gönder” seçeneğini kullan: Ayarlar → Geri bildirim. Mesajın geliştiriciye özel olarak ulaşır. GitHub\'da bir kayıt da açabilirsin, ama orada herkese açıktır: kişisel bilgi yazma.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Projeyi GitHub\'da aç';

  @override
  String get licensesRowTitle => 'Açık kaynak lisansları';

  @override
  String get licensesRowSub => 'Inter yazı tipi, Flutter ve kitaplıklar';

  @override
  String get settingsSectionDanger => 'Tehlikeli bölge';

  @override
  String get eraseRowTitle => 'Tüm verileri sil';

  @override
  String get eraseRowSub => 'Her şeyi sil ve baştan başla';

  @override
  String get eraseConfirmTitle => 'Tüm veriler silinsin mi?';

  @override
  String get eraseConfirmBody =>
      'Profil, işlemler, bütçeler, kategoriler, uygulama etkinlikleri, fotoğraf, kod, API anahtarları, tercihler ve günlükler bu cihazdan silinecek.\n\nDışa aktarılan dosyalar ve telefon takvimlerindeki etkinlikler kalır. Kopya istiyorsan önce verilerini dışa aktar.';

  @override
  String get eraseVerifyTitle => 'Verileri silmek için kodu gir';

  @override
  String get eraseFinalTitle => 'Bu işlem geri alınamaz';

  @override
  String get eraseFinalBody =>
      'Verilerin kurtarılamaz. Kalıcı olarak silmek istiyor musun?';

  @override
  String get eraseFinalAction => 'Her şeyi sil';

  @override
  String get currencyCommonHeading => 'EN YAYGINLAR';

  @override
  String get currencyAllHeading => 'TÜM PARA BİRİMLERİ';

  @override
  String get currencySearchHint => 'Para birimi veya ülke ara';

  @override
  String get currencySearchEmpty => 'Para birimi bulunamadı.';

  @override
  String get currencyNoConversionNote => 'Kayıtlı tutarlar dönüştürülmez.';

  @override
  String get calendarTypeEvent => 'Etkinlik';

  @override
  String get calendarTypeChecklist => 'Yapılacaklar';

  @override
  String get calendarTypeEventSub =>
      'Telefonunun takvimine uyarıyla kaydedilir.';

  @override
  String get calendarTypeChecklistSub =>
      'Yalnızca bu uygulamada kalır ve işaretlenebilir. Uyarı göndermez.';

  @override
  String get calendarReminderRow => 'Uyarı';

  @override
  String get calendarReminderNone => 'Yok';

  @override
  String get calendarReminderAtTime => 'Etkinlik saatinde';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count dk önce';
  }

  @override
  String get calendarReminderHourBefore => '1 saat önce';

  @override
  String get calendarReminderDayBefore => '1 gün önce';

  @override
  String get calendarReminderDayBeforeAt9 => 'Bir gün önce, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return '$name takvimine kaydedildi';
  }

  @override
  String get calendarErrorPermission =>
      'Etkinliği telefona kaydetmek için takvim erişimi gerekir. İzin ver veya Yapılacaklar\'ı seç.';

  @override
  String get calendarErrorSave =>
      'Telefonun takvimi değişikliği kabul etmedi. Tekrar dene veya takvim uygulamasında yap.';

  @override
  String get betaDialogTitle => 'Beta sürüm';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum hâlâ geliştiriliyor: bazı şeyler değişebilir veya kusursuz çalışmayabilir. Güvende olmak için ara sıra Ayarlar\'dan verilerini dışa aktar.';

  @override
  String get aiKeyCheckingTitle => 'Anahtar deneniyor…';

  @override
  String aiKeyCheckingBody(String provider) {
    return '$provider hizmetine küçük bir deneme isteği gönderiliyor.';
  }

  @override
  String get aiKeyWorkingTitle => 'Anahtar çalışıyor';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider yanıt verdi. Artık fiş tarayabilirsin.';
  }

  @override
  String get aiKeyQuotaTitle => 'Anahtar geçerli, sınıra ulaşıldı';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company anahtarı tanıyor ama kullanılabilir istekler şimdilik bitti. Kaydedildi: daha sonra tekrar dene.';
  }

  @override
  String get aiKeyRejectedTitle => 'Anahtar çalışmıyor';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company reddettiği için kaydedilmedi. Tamamını kopyaladığını kontrol et.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Anahtar denetlenemedi';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider yanıt vermedi. Bağlantını kontrol et ve tekrar dene.';
  }

  @override
  String get aiKeyFixAction => 'Anahtarı düzelt';

  @override
  String get aiKeyRetryAction => 'Tekrar dene';

  @override
  String get aiKeySaveAnywayAction => 'Denetlemeden kaydet';

  @override
  String get checklistNewTitle => 'Yeni liste';

  @override
  String get checklistEditTitle => 'Listeyi düzenle';

  @override
  String get checklistTitleHint => 'Örn. alışveriş, ödenecek faturalar...';

  @override
  String get checklistItemsLabel => 'Maddeler';

  @override
  String checklistItemHint(int number) {
    return 'Madde $number';
  }

  @override
  String get checklistAddItem => 'Madde ekle';

  @override
  String get paydayReminderRow => 'Maaş uyarısı';

  @override
  String get paydayReminderRowSub => 'Maaş gününde saat 9:00 civarı';

  @override
  String get paydayReminderTitle => 'Bugün maaş günü';

  @override
  String get paydayReminderBody =>
      'Yeni bir dönem başlıyor. Maaş yatınca geliri kaydet.';

  @override
  String get notificationsBenefitReceipt => 'Fiş okunduğunda uyarı';

  @override
  String get paydaySnoozeAction => 'Akşam hatırlat';

  @override
  String get paydaySnoozedLabel => 'Bu akşam 20:00 civarında hatırlatırım.';

  @override
  String get paydayCardAdd => 'Geliri kaydet';

  @override
  String get paydayEveningTitle => 'Maaşın yattı mı?';

  @override
  String get paydayEveningBody => 'Yattıysa geliri kaydet.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Bir fiş taradığında fotoğraf telefonundan çıkar ve kişisel API anahtarınla HTTPS üzerinden doğrudan Anthropic API\'sine gönderilir.\n• Uygulama aracı sunucu kullanmaz: okunan veriler ve anahtarın yalnızca cihazında saklanır.\n• Fotoğraf çekmeden önce gereksiz hassas bilgileri (örn. kart numarası) kapat.';

  @override
  String aiConsentUsageHeading(String company) {
    return '$company fotoğraflarını nasıl kullanır';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Anthropic\'in ticari koşullarına göre API ile gönderilen veriler, sen izin vermedikçe modelleri eğitmek için kullanılmaz.\n• Anthropic bunları normalde 30 gün saklar; yasal yükümlülük veya kötüye kullanım gibi özel durumlarda daha uzun tutar.\n• Hizmet ücretlidir: ücretler Anthropic hesabına yansıtılır.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Bir fiş taradığında fotoğraf telefonundan çıkar ve kişisel API anahtarınla HTTPS üzerinden doğrudan OpenAI API\'sine gönderilir.\n• Uygulama aracı sunucu kullanmaz: okunan veriler ve anahtarın yalnızca cihazında saklanır.\n• Fotoğraf çekmeden önce gereksiz hassas bilgileri (örn. kart numarası) kapat.';

  @override
  String get aiChatGptConsentUsageBody =>
      '• OpenAI\'ın ticari koşullarına göre API ile gönderilen veriler, sen izin vermedikçe modelleri eğitmek için kullanılmaz.\n• OpenAI bunları normalde 30 gün saklar; yasal yükümlülük veya kötüye kullanım gibi özel durumlarda daha uzun tutar.\n• Hizmet ücretlidir: ücretler OpenAI hesabına yansıtılır.';

  @override
  String aiTermsLinkLabel(String company) {
    return '$company koşullarını oku';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'En az 18 yaşındayım, $company koşullarını kabul ediyorum ve fiş fotoğraflarının cihazımdan $company şirketine gönderildiğini anlıyorum.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return '$provider etkin';
  }

  @override
  String get aiKeyNoCreditTitle => 'Anahtar geçerli, kredi yok';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company anahtarı tanıyor ama hesabında kredi yok. Kaydedildi: taramak için kredi ekle.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return '$company hesabının kredisi bitti. Kredi ekle veya başka bir okuyucu seç.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'Model artık sunucuda yok veya görüntü okuyamıyor. Ayarlar → Gelişmiş bölümünden kontrol et.';

  @override
  String get localModelName => 'Yerel model';

  @override
  String get localModelShort => 'Yerel';

  @override
  String get localModelRowSub =>
      'Uzmanlar için: kendi bilgisayarındaki yapay zekâ';

  @override
  String get localModelIntro =>
      'Kendi bilgisayarında, sunucunda veya telefonunda çalışan bir model kullan. Fotoğraf yalnızca buraya girdiğin adrese gider.';

  @override
  String get localModelHelp =>
      'Ollama, LM Studio, llama.cpp ve OpenAI API ile uyumlu diğer programlarla çalışır. Model görüntü okuyabilmelidir. Telefon ve bilgisayar aynı ağda olmalı, program ağdan bağlantı kabul etmelidir (Ollama\'da: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Sunucu adresi';

  @override
  String get localModelKeyLabel => 'API anahtarı (isteğe bağlı)';

  @override
  String get localModelModelLabel => 'Model';

  @override
  String get localModelModelHint => 'Model adı';

  @override
  String get localModelFindAction => 'Modelleri bul';

  @override
  String get localModelNoneFound =>
      'Sunucu yanıt veriyor ama modeli yok. Bir model indir veya adını yaz.';

  @override
  String get localModelAddressInvalid =>
      'Geçersiz adres. Örnek: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Ev ağının dışında https adresi gerekir; yoksa fotoğraflar korumasız gider.';

  @override
  String get localModelCheckingTitle => 'Model deneniyor…';

  @override
  String get localModelCheckingBody => 'İlk açılış birkaç dakika sürebilir.';

  @override
  String get localModelWorkingTitle => 'Model çalışıyor';

  @override
  String get localModelFailedTitle => 'Model düzgün yanıt vermiyor';

  @override
  String get localModelUnreachableTitle => 'Sunucuya ulaşılamıyor';

  @override
  String get localModelUnreachableBody =>
      'Programın açık, adresin doğru ve telefonun aynı ağda olduğunu kontrol et.';

  @override
  String get localModelKeyRejected => 'Sunucu API anahtarını reddetti.';

  @override
  String get localModelMissing =>
      'Sunucu bu modeli tanımıyor. Adı veya adresi kontrol et.';

  @override
  String get localModelNoVision =>
      'Bu model görüntü okuyamıyor. Okuyabilen bir model seç.';

  @override
  String get localModelIncompatible =>
      'Uygulama sunucunun yanıtını anlayamadı.';

  @override
  String get localModelFixAction => 'Bilgileri düzenle';

  @override
  String get localModelRemoveAction => 'Modeli kaldır';

  @override
  String get localModelSavedToast => 'Yerel model kaydedildi';

  @override
  String get localModelRemovedToast => 'Yerel model kaldırıldı';

  @override
  String get importTitle => 'İşlemleri içe aktar';

  @override
  String get importReading => 'Dosya okunuyor…';

  @override
  String get importSaving => 'İşlemler kaydediliyor…';

  @override
  String importFoundTitle(int count) {
    return 'İçe aktarılacak $count işlem';
  }

  @override
  String get importNothingTitle => 'İçe aktarılacak yeni bir şey yok';

  @override
  String importPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Gelirler ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Giderler ($count)';
  }

  @override
  String get importSkippedTitle => 'Atlanan satırlar';

  @override
  String get importSkippedDuplicates => 'Zaten uygulamada var';

  @override
  String get importSkippedTransfers => 'Kendi hesapların arasındaki aktarımlar';

  @override
  String get importSkippedUnfinished =>
      'Bekleyen, iptal edilen veya reddedilen';

  @override
  String get importSkippedUnreadable => 'Geçerli tarihi veya tutarı olmayan';

  @override
  String get importForeignTitle => 'Diğer para birimlerindeki tutarları ekle';

  @override
  String importForeignSub(int count, String currencies) {
    return '$currencies cinsinden $count işlem. Sayı aynı kalır, dönüştürülmez.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Eksik kategorileri oluştur ($count)';
  }

  @override
  String get importMonthFirst => 'Ay, günden önce yazılmış';

  @override
  String get importMonthFirstSub =>
      'Bu dosyadaki tarihler iki şekilde okunabilir: yukarıdaki dönemi kontrol et.';

  @override
  String get importColumnsTitle => 'Dosya sütunları';

  @override
  String get importColumnsHint =>
      'Bir şey yanlış görünüyorsa satıra dokun ve doğru sütunu seç.';

  @override
  String get importColumnsNeeded =>
      'Tüm sütunlar tanınmadı. En azından tarihi ve tutarı seç.';

  @override
  String get importColumnNone => 'Yok';

  @override
  String importColumnNumber(int number) {
    return 'Sütun $number';
  }

  @override
  String get importFieldDate => 'Tarih';

  @override
  String get importFieldAmount => 'Tutar';

  @override
  String get importFieldIncome => 'Gelir tutarı';

  @override
  String get importFieldExpense => 'Gider tutarı';

  @override
  String get importFieldType => 'Gelir veya gider';

  @override
  String get importFieldCategory => 'Kategori';

  @override
  String get importFieldNote => 'Not';

  @override
  String get importFieldCurrency => 'Para birimi';

  @override
  String get importAction => 'İçe aktar';

  @override
  String get importDoneTitle => 'İçe aktarma tamamlandı';

  @override
  String get importErrorTitle => 'Dosya okunamıyor';

  @override
  String get importErrorOldExcel =>
      'Bu, eski bir Excel (.xls) dosyası veya parola korumalı. Excel, Google E-Tablolar veya LibreOffice ile aç, .xlsx veya CSV olarak kaydet ve tekrar dene.';

  @override
  String get importErrorEmpty => 'Dosya boş veya 20 MB\'tan büyük.';

  @override
  String get importErrorUnreadable =>
      'İçerik, uygulamanın tanıdığı bir tablo değil. CSV, Excel (.xlsx) veya OpenDocument (.ods) dosyası gerekir.';

  @override
  String get feedbackRowTitle => 'Geri bildirim gönder';

  @override
  String get feedbackRowSub => 'Sorun bildir veya özellik öner';

  @override
  String get languageSearchHint => 'Dil ara';

  @override
  String get languageSearchEmpty => 'Dil bulunamadı.';

  @override
  String get amountsHiddenToast => 'Veriler gizlendi';

  @override
  String get amountsShownToast => 'Veriler görünüyor';

  @override
  String get helpRowTitle => 'Uygulama nasıl çalışır';

  @override
  String get helpRowSub => 'En önemli şeyler, basit sözlerle';

  @override
  String get helpCycleTitle => 'Bir maaştan diğerine';

  @override
  String get helpCycleBody =>
      'Maaşını aldığın günü seç. Bu gün 27 ise uygulamada ay 27\'sinden 26\'sına kadar sürer. Ana sayfa sekmesindeki büyük tutar elinde kalandır: gelirler eksi giderler.';

  @override
  String get helpMoneyTitle => 'Gelirler ve giderler';

  @override
  String get helpMoneyBody =>
      'Finans sekmesinde “Ekle” düğmesine bas ve ne kadar harcadığını veya aldığını yaz. Grafik sekmesinde paranın nereye gittiğini görür, her kategoriye harcama sınırı koyabilirsin.';

  @override
  String get helpReceiptsTitle => 'Fişler';

  @override
  String get helpReceiptsBody =>
      'Bir fişin fotoğrafını çek, uygulama tutarı, tarihi ve mağazayı kendisi yazmaya çalışır. Yanılabilir: kaydetmeden önce hep kontrol et.';

  @override
  String get helpCalendarTitle => 'Etkinlikler ve listeler';

  @override
  String get helpCalendarBody =>
      'Takvim sekmesinde her gün ne kadar harcadığını görür, etkinliklerini not eder ve işaretlenecek listeler yaparsın.';

  @override
  String get helpDataTitle => 'Verilerin nerede';

  @override
  String get helpDataBody =>
      'Yalnızca bu telefonda, hesap olmadan. Telefonu kaybeder veya uygulamayı silersen veriler de gider: ara sıra “Verileri dışa aktar” ile bir kopya kaydet.';

  @override
  String get usageRowTitle => 'Etkin kullanıcı sayımı';

  @override
  String get usageRowSub =>
      'Uygulamayı kimlerin kullandığını ad ve tutar olmadan sayar';

  @override
  String get usageStepTitle =>
      'Seni uygulamayı kullananlar arasında sayabilir miyiz?';

  @override
  String get usageStepSubtitle =>
      'Yalnızca Diamond-Aevum\'u kaç kişinin kullandığını bilmemizi sağlar. Başka bir şey değil.';

  @override
  String get usageSentTitle => 'Günde bir kez ne gönderilir';

  @override
  String get usageSentBody =>
      'Yalnızca uygulamanın açıldığı ve ilk seferde bunun yeni bir kurulum olduğu.';

  @override
  String get usageNotSentTitle => 'Ne gönderilmez';

  @override
  String get usageNotSentBody =>
      'Ad, e-posta, tutarlar, işlemler, etkinlikler ve uygulamada yaptıkların.';

  @override
  String get usageChangeNote =>
      'Fikrini istediğin zaman değiştirebilirsin: Ayarlar → Gizlilik.';

  @override
  String get usageAccept => 'Evet, beni say';

  @override
  String get usageDecline => 'Hayır, teşekkürler';

  @override
  String get feedbackIntro => 'Mesajın geliştiriciye özel olarak ulaşır.';

  @override
  String get feedbackMessageLabel => 'Mesaj';

  @override
  String get feedbackMessageHint => 'Ne çalışmıyor veya ne isterdin?';

  @override
  String get feedbackEmailLabel => 'E-posta';

  @override
  String get feedbackEmailHint => 'Yalnızca yanıt istiyorsan';

  @override
  String feedbackAttached(String details) {
    return 'Mesajla birlikte dil, uygulama sürümü ve sistem de gönderilir: $details.';
  }

  @override
  String get feedbackSend => 'Gönder';

  @override
  String get feedbackSentTitle => 'Teşekkürler!';

  @override
  String get feedbackSentBody => 'Mesajın ulaştı.';

  @override
  String get feedbackErrorEmail =>
      'E-postayı kontrol et: yanlış yazılmış görünüyor.';

  @override
  String get feedbackErrorTooMany =>
      'Kısa sürede çok fazla mesaj. Birkaç dakika sonra tekrar dene.';

  @override
  String get feedbackErrorFailed =>
      'Gönderilemedi. Metnin hâlâ burada: bağlantını kontrol edip tekrar dene.';

  @override
  String get recurringTitle => 'Düzenli ödemeler';

  @override
  String get recurringIntro =>
      'Kira, abonelikler, faturalar: bir kez yaz, günü gelince uygulama bunları işlemlere kendisi eklesin. Para aktarılmaz, yalnızca hesabın güncel kalır.';

  @override
  String get recurringNoteHint => 'Örn. Kira';

  @override
  String get recurringEveryLabel => 'Tekrar';

  @override
  String get repeatWeek => 'Her hafta';

  @override
  String get repeatMonth => 'Her ay';

  @override
  String get repeatTwoMonths => 'Her 2 ayda bir';

  @override
  String get repeatThreeMonths => 'Her 3 ayda bir';

  @override
  String get repeatYear => 'Her yıl';

  @override
  String get recurringNextLabel => 'Sonraki tarih';

  @override
  String get recurringDeleteNote => 'Eklenmiş işlemler kalır.';

  @override
  String recurringUpcoming(String amount) {
    return 'Maaştan önce ödenecek: $amount';
  }

  @override
  String get widgetDescription => 'Sonraki maaşa kadar elinde kalan';

  @override
  String get widgetStale => 'Güncellemek için uygulamayı aç';

  @override
  String get securityWidgetRow => 'Tutarları widget\'ta göster';

  @override
  String get securityWidgetSub =>
      'Kapalıysa widget noktalar gösterir: kod olmadan da okunabilir';

  @override
  String get helpRecurringTitle => 'Düzenli ödemeler';

  @override
  String get helpRecurringBody =>
      'Finans bölümünde Düzenli ödemeler\'i aç ve kira gibi hep aynı ödediklerini yaz. Günü gelince uygulama kendisi ekler.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Telefonunun ana ekranına basılı tut, Widget\'ları seç ve Diamond Aevum\'u bul: uygulamayı açmadan elinde kalanı görürsün.';

  @override
  String widgetPayday(String days) {
    return 'Maaşa $days';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Ödenecek $amount';
  }

  @override
  String get emailRowSub => 'Ya da e-posta yaz';

  @override
  String get emailCopiedToast => 'E-posta adresi kopyalandı';
}
