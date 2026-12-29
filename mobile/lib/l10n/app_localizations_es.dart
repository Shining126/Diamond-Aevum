// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get appVersionTag => 'v0.4.6';

  @override
  String get navFinance => 'Finanzas';

  @override
  String get navBudget => 'Gráfico';

  @override
  String get navHome => 'Inicio';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonSkip => 'Omitir';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get commonIncome => 'Ingresos';

  @override
  String get commonExpense => 'Gastos';

  @override
  String get commonIncomeSingle => 'Ingreso';

  @override
  String get commonExpenseSingle => 'Gasto';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Categoría';

  @override
  String get commonCategories => 'Categorías';

  @override
  String get commonAmount => 'Importe';

  @override
  String get commonNote => 'Nota';

  @override
  String get commonDate => 'Fecha';

  @override
  String get commonToday => 'Hoy';

  @override
  String get commonNoData => 'Sin movimientos en este ciclo';

  @override
  String get wizardWelcomeTitle => 'Bienvenido';

  @override
  String get wizardWelcomeSubtitle =>
      'Finanzas personales, ciclo de nómina real y calendario en un espacio cuidado.';

  @override
  String get wizardStart => 'Comenzar configuración';

  @override
  String get wizardStepIdentityTitle => '¿Cómo te llamas?';

  @override
  String get wizardStepIdentitySubtitle =>
      'Tu nombre y apellido se guardan solo en tu dispositivo.';

  @override
  String get wizardFirstName => 'Nombre';

  @override
  String get wizardLastName => 'Apellido';

  @override
  String get wizardFirstNameHint => 'Ej. Carlos';

  @override
  String get wizardLastNameHint => 'Ej. García';

  @override
  String get wizardStepPersonalTitle => 'Datos personales';

  @override
  String get wizardStepPersonalSubtitle =>
      'Sirven para personalizar tu perfil y estadísticas.';

  @override
  String get wizardStepGenderTitle => '¿Cómo te identificas?';

  @override
  String get wizardStepGenderSubtitle =>
      'Un paso rápido y opcional para personalizar tu perfil.';

  @override
  String get wizardStepBirthTitle => '¿Cuándo naciste?';

  @override
  String get wizardStepBirthSubtitle =>
      'Tu fecha de nacimiento es privada y se guarda solo en tu dispositivo.';

  @override
  String get wizardStepEmailTitle => '¿Cuál es tu correo?';

  @override
  String get wizardStepEmailSubtitle =>
      'Introduce un correo electrónico válido para completar tu perfil.';

  @override
  String get wizardStepPaydayTitle => '¿Qué día cobras?';

  @override
  String get wizardStepPaydaySubtitle =>
      'Calculamos cada ciclo financiero desde este día para que tu saldo sea siempre real.';

  @override
  String get wizardStepAppearanceTitle => 'Elige la apariencia';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Puedes cambiar entre claro, oscuro o automático en cualquier momento.';

  @override
  String get wizardGender => 'Sexo';

  @override
  String get wizardGenderMale => 'Hombre';

  @override
  String get wizardGenderFemale => 'Mujer';

  @override
  String get wizardGenderPreferNot => 'Prefiero no decirlo';

  @override
  String get wizardBirthDate => 'Fecha de nacimiento';

  @override
  String get wizardBirthDateSelect => 'Seleccionar fecha';

  @override
  String get wizardEmail => 'Correo electrónico';

  @override
  String get wizardEmailHint => 'nombre@ejemplo.com';

  @override
  String get wizardStepIncomeTitle => 'Ingresos y día de cobro';

  @override
  String get wizardStepIncomeSubtitle =>
      'Indica el día en que cobras para calcular ciclos mensuales reales sin distorsionar tu saldo.';

  @override
  String get wizardMainIncomeSource => 'Ingreso principal';

  @override
  String get wizardEstimatedIncome => 'Ingreso mensual estimado';

  @override
  String get wizardPaydayLabel => 'Día de cobro';

  @override
  String wizardPaydayHelper(int day) {
    return 'Tu ciclo mensual comenzará cada mes el día $day.';
  }

  @override
  String get wizardCurrency => 'Moneda';

  @override
  String get wizardStepSpendingTitle => '¿En qué gastas más?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Elige tus categorías de gasto más frecuentes; podrás editarlas cuando quieras.';

  @override
  String get wizardTopSpendingLabel => '¿En qué gastas más?';

  @override
  String get wizardFinish => 'Entrar en Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Nómina';

  @override
  String get incomeSourceFreelance => 'Autónomo';

  @override
  String get incomeSourceBusiness => 'Negocio propio';

  @override
  String get incomeSourcePension => 'Pensión';

  @override
  String get incomeSourceOther => 'Otro';

  @override
  String homeGreeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get homeCycleNet => 'Disponible';

  @override
  String get homeVsLastMonth => 'vs. mes anterior';

  @override
  String homeDaysToPayday(int days) {
    return '$days días hasta el próximo cobro';
  }

  @override
  String get homeDailyAllowance => 'Disponible al día';

  @override
  String get homeCycleMovements => 'Movimientos del ciclo';

  @override
  String get homeNextPaydayLabel => 'Próximo cobro';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddExpense => 'Gasto';

  @override
  String get homeQuickAddIncome => 'Ingreso';

  @override
  String get homeQuickAddEvent => 'Evento';

  @override
  String get homeTodayAgenda => 'Hoy en calendario';

  @override
  String get homeNoEventsToday => 'No hay eventos programados hoy.';

  @override
  String get homeRecentCategories => 'Últimas categorías usadas';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Ver todo';

  @override
  String get homeNoMovements =>
      'Añade manualmente tu primer ingreso o gasto para empezar.';

  @override
  String get financeTitle => 'Finanzas';

  @override
  String get financeCycleLabel => 'Ciclo de nómina';

  @override
  String get financeChartTitle => 'Ingresos y gastos en columnas';

  @override
  String get financeTransactionsTitle => 'Movimientos del ciclo';

  @override
  String get financeAddTransaction => 'Nuevo movimiento';

  @override
  String get financeEditTransaction => 'Editar movimiento';

  @override
  String get financeDeleteConfirm => '¿Eliminar este movimiento?';

  @override
  String get financeNoteHint => 'Ej. Supermercado, alquiler, nómina...';

  @override
  String get financeAllFilter => 'Todos';

  @override
  String get budgetTitle => 'Gráfico';

  @override
  String get budgetSubtitle =>
      'Distribución de ingresos y gastos del ciclo activo';

  @override
  String get budgetTabBoth => 'Ambos';

  @override
  String get budgetTabExpenses => 'Gastos';

  @override
  String get budgetTabIncome => 'Ingresos';

  @override
  String get budgetDetailExpenses => 'Detalle de gastos';

  @override
  String get budgetDetailIncome => 'Detalle de ingresos';

  @override
  String get budgetTotalIncome => 'Total ingresos';

  @override
  String get budgetTotalExpenses => 'Total gastos';

  @override
  String get budgetSavingsRate => 'Ahorro';

  @override
  String get budgetManageCategories => 'Gestionar categorías';

  @override
  String get budgetAddCategory => 'Nueva categoría';

  @override
  String get budgetEditCategory => 'Editar categoría';

  @override
  String get budgetCategoryName => 'Nombre de categoría';

  @override
  String get budgetCategoryColor => 'Color';

  @override
  String get budgetCategoryIcon => 'Icono';

  @override
  String get budgetDeleteCategoryConfirm => '¿Eliminar esta categoría?';

  @override
  String get budgetNoExpensesCycle =>
      'No hay gastos registrados en este ciclo.';

  @override
  String get budgetNoIncomeCycle =>
      'No hay ingresos registrados en este ciclo.';

  @override
  String get budgetPageTitle => 'Presupuesto';

  @override
  String get budgetPeriodCycle => 'Ciclo de cobro';

  @override
  String get budgetPeriodMonth => 'Mes';

  @override
  String get budgetOverallTitle => 'Resumen de presupuesto';

  @override
  String get budgetEmptyHint =>
      'Toca una categoría abajo para fijar el límite de gasto que deseas mantener.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Restantes $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Presupuesto superado en $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Límites por categoría';

  @override
  String get budgetLimitAmountLabel => 'Límite de gasto';

  @override
  String get budgetRemoveLimit => 'Quitar límite';

  @override
  String get budgetNoLimitSet => 'Sin límite';

  @override
  String get budgetTapToSetLimit => 'Toca para fijar un presupuesto';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarAddEvent => 'Nuevo evento';

  @override
  String get calendarEditEvent => 'Editar evento';

  @override
  String get calendarEventTitle => 'Título';

  @override
  String get calendarEventTitleHint => 'Ej. Pago alquiler, gimnasio...';

  @override
  String get calendarEventTime => 'Hora';

  @override
  String get calendarPaydayMarker => 'Día de cobro';

  @override
  String get calendarEventsForDay => 'Eventos del día';

  @override
  String get calendarMovementsForDay => 'Movimientos del día';

  @override
  String get calendarNoEventsDay => 'No hay eventos en esta fecha.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSectionProfile => 'Perfil';

  @override
  String get settingsSectionFinance => 'Ciclo y Finanzas';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsSectionApp => 'Aplicación';

  @override
  String get settingsSectionPermissions => 'Permisos';

  @override
  String get settingsSectionAdvanced => 'Avanzado';

  @override
  String get settingsSectionInfo => 'Información';

  @override
  String get settingsCameraRow => 'Cámara';

  @override
  String get settingsGalleryRow => 'Galería';

  @override
  String get settingsPermissionPreviewNotice =>
      'Permiso disponible en una próxima actualización.';

  @override
  String get settingsAuthorRow => 'Autor';

  @override
  String get settingsLicenseRow => 'Licencia';

  @override
  String get settingsSectionDebug => 'Herramientas de prueba (Debug)';

  @override
  String get settingsEditProfile => 'Editar perfil';

  @override
  String get settingsPaydayRow => 'Día de cobro';

  @override
  String get financeChooseCategory => 'Elige una categoría';

  @override
  String get financeShowMore => 'Mostrar más';

  @override
  String financeSavedInPeriod(String range) {
    return 'Guardado en el periodo $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Día $day de cada mes';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Ingreso mensual estimado';

  @override
  String get settingsCurrencyRow => 'Moneda';

  @override
  String get settingsCategoriesRow => 'Gestionar categorías';

  @override
  String get settingsThemeMode => 'Brillo';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsAccentPalette => 'Color de acento';

  @override
  String get settingsAccentDynamic => 'Dinámico';

  @override
  String get settingsLanguageRow => 'Idioma de la app';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsDebugMode => 'Modo Debug';

  @override
  String get settingsDebugModeSub =>
      'Activa funciones de prueba y datos de ejemplo';

  @override
  String get settingsDebugEnabledToast => 'Modo Debug activado';

  @override
  String get settingsDebugDisabledToast => 'Modo Debug desactivado';

  @override
  String get settingsDebugSeedData => 'Cargar datos de prueba';

  @override
  String get settingsDebugSeedDataSub =>
      'Inserta ingresos, gastos y eventos de ejemplo en el ciclo activo';

  @override
  String get settingsDebugSeedDone =>
      'Datos de prueba añadidos al ciclo activo';

  @override
  String get settingsDebugClearData => 'Vaciar movimientos y calendario';

  @override
  String get settingsDebugClearDataSub =>
      'Elimina todos los movimientos y eventos guardados';

  @override
  String get settingsDebugClearDone => 'Movimientos y eventos eliminados';

  @override
  String get settingsDebugResetCategories => 'Restaurar categorías base';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Restaura las 7 categorías de ingresos y 10 de gastos';

  @override
  String get settingsDebugResetCategoriesDone => 'Categorías base restauradas';

  @override
  String get settingsRestartWizard => 'Repetir asistente inicial';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigura perfil, día de cobro y preferencias';

  @override
  String get settingsVersionInfo =>
      'Mobile v0.4.6 (build 19) · Autogestión y Finanzas';

  @override
  String get settingsSectionDataSync => 'Sincronización de datos';

  @override
  String get settingsSearchHint => 'Buscar en ajustes...';

  @override
  String settingsSearchEmpty(String query) {
    return 'No se encontraron ajustes para \"$query\"';
  }

  @override
  String get settingsSectionPro => 'PRO';

  @override
  String get settingsProServerRow => 'Cuenta y Servidor personal';

  @override
  String get settingsProServerRowSub =>
      'Conecta un servidor personal para sincronización y copias';

  @override
  String get settingsProServerSubtitle =>
      'Vincula tu cuenta a un servidor propio para sincronizar tus datos y copias de seguridad.';

  @override
  String get settingsProServerUrlLabel => 'URL del servidor';

  @override
  String get settingsProServerTokenLabel => 'Cuenta / Token';

  @override
  String get settingsProAiRow => 'Proveedores para recibos';

  @override
  String get settingsProAiRowSub => 'OCR, Gemini, Claude, ChatGPT';

  @override
  String get settingsProAiEyebrow => 'ESCANEO DE RECIBOS IA';

  @override
  String get settingsProAiSheetTitle => 'Proveedores para recibos';

  @override
  String get settingsProAiSubtitle =>
      'Elige quién lee el importe, la fecha y la tienda de tus recibos. Puedes activar más de uno.';

  @override
  String get settingsProAiFreeBadge => 'API Key';

  @override
  String get settingsProAiGeminiDesc => 'API Key';

  @override
  String get settingsProAiClaudeDesc => 'API Key';

  @override
  String get settingsProAiChatGptDesc => 'API Key';

  @override
  String get settingsProAiApiKeyLabel => 'Clave API';

  @override
  String get settingsProUnavailableNotice =>
      'Función PRO aún no disponible: llegará en una próxima actualización.';

  @override
  String get aiConfigureAction => 'Configurar';

  @override
  String aiConfigureProviderTitle(String provider) {
    return 'Configurar $provider';
  }

  @override
  String aiEditProviderTitle(String provider) {
    return 'Editar $provider';
  }

  @override
  String aiKeyGuideTitle(String provider) {
    return 'Cómo crear tu API Key de $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'Abre Google AI Studio, inicia sesión con tu cuenta de Google y pulsa \"Create API key\" para generar tu clave personal y pegarla aquí.';

  @override
  String get aiKeyGuideClaude =>
      'Abre Anthropic Console, ve a API Keys y crea una clave personal. El soporte de Claude llegará próximamente.';

  @override
  String get aiKeyGuideChatGpt =>
      'Abre OpenAI Platform en la sección API Keys y crea una clave secreta. El soporte de ChatGPT llegará próximamente.';

  @override
  String aiProviderSoonNotice(String provider) {
    return 'El soporte para $provider llegará en una próxima actualización. Actualmente está activo Google Gemini.';
  }

  @override
  String get aiDefaultProviderLabel => 'Proveedor IA predeterminado';

  @override
  String get aiGeminiConsentTitle => 'Términos y Privacidad';

  @override
  String get aiGeminiConsentDataHeading => 'Los datos salen del dispositivo';

  @override
  String get aiGeminiConsentDataBody =>
      '• Al escanear un recibo, la foto sale de tu teléfono y se envía directamente por HTTPS a las APIs de Google Gemini usando tu clave API personal.\n• La app no utiliza servidores intermedios: los datos extraídos y tu clave permanecen guardados solo en tu dispositivo.\n• Cubre cualquier dato sensible innecesario antes de tomar la foto.';

  @override
  String get aiGeminiConsentTrainingHeading => 'Cómo usa Google las fotos';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Espacio Económico Europeo, Suiza y Reino Unido: según los términos de Google, las fotos y los datos enviados no se usan para mejorar sus productos.\n• Otros países: con la cuota gratuita, Google puede usar fotos y datos para mejorar sus productos y modelos de IA, y revisores humanos pueden leerlos.\n• Los límites y posibles costes dependen de tu cuenta de Google.';

  @override
  String get aiGeminiTermsLinkLabel => 'Leer los Términos de Google Gemini API';

  @override
  String get aiGeminiConsentCheckbox =>
      'Tengo al menos 18 años, acepto los Términos de Google y entiendo que las fotos de los recibos se envían desde mi dispositivo a Google Gemini.';

  @override
  String get aiGeminiConsentAcceptButton => 'Aceptar y continuar';

  @override
  String get aiGeminiEnableRow => 'Activar Gemini';

  @override
  String get aiRemoveKeyAction => 'Eliminar API Key';

  @override
  String aiKeySavedToast(String provider) {
    return 'API Key de $provider guardada';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'API Key de $provider eliminada';
  }

  @override
  String get receiptScanButton => 'Escanear recibo';

  @override
  String get receiptScanButtonSub =>
      'Lee importe, fecha y comercio desde cámara o galería';

  @override
  String get receiptScanAnalyzing => 'Analizando recibo...';

  @override
  String get receiptScanAnalyzingSub =>
      'Si sales de la app, te avisaremos con una notificación';

  @override
  String get receiptScanConfirmHint =>
      'Datos extraídos del recibo: revisa los campos y pulsa Guardar.';

  @override
  String get receiptScanMissingAmountHint =>
      'No se pudo leer el total con certeza: introduce el importe a mano o repite la foto.';

  @override
  String get receiptScanErrorInvalidKey =>
      'API Key de Gemini no válida o sin permisos. Revísala en Ajustes → Avanzado.';

  @override
  String get receiptScanErrorQuota =>
      'Cuota gratuita de Gemini temporalmente agotada. Inténtalo más tarde.';

  @override
  String get receiptScanErrorNetwork =>
      'Sin conexión o servicio Gemini sobrecargado. Inténtalo en breve.';

  @override
  String get receiptScanErrorGeneric =>
      'No se pudo leer el recibo. Inténtalo con una foto más nítida.';

  @override
  String get receiptScanNotifTitle => 'Escaneo de recibo completado';

  @override
  String get receiptScanNotifReadyFallback => 'Abre la app para confirmar';

  @override
  String get receiptScanNotifError =>
      'No se pudo leer el recibo. Abre la app para reintentar.';

  @override
  String get settingsSectionReceipts => 'Escaneo de recibos';

  @override
  String get settingsOcrRowTitle => 'OCR en el dispositivo';

  @override
  String get settingsOcrRowSubAndroid =>
      'Fotos procesadas en el teléfono · sin clave API';

  @override
  String get settingsOcrRowSubIos => 'Apple Vision nativo · 100% sin conexión';

  @override
  String get settingsOcrEnhanceTitle => 'Mejorar legibilidad de imagen';

  @override
  String get settingsOcrEnhanceSub =>
      'Optimiza orientación, contraste y nitidez antes del OCR';

  @override
  String get settingsReceiptEngineTitle => 'Motor predeterminado';

  @override
  String get settingsReceiptEngineOcr => 'OCR local';

  @override
  String get settingsReceiptEngineAi => 'Gemini AI';

  @override
  String get receiptScanButtonSubOcr =>
      'OCR local sin conexión · importe, fecha y comercio';

  @override
  String get receiptScanAnalyzingOcr => 'Leyendo recibo con OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Procesando localmente en tu dispositivo';

  @override
  String get receiptScanErrorOcrEmpty =>
      'No se encontró texto legible. Prueba con una foto más nítida.';

  @override
  String get settingsSectionCalendar => 'Calendario';

  @override
  String get settingsCalendarSyncRow => 'Calendarios del dispositivo';

  @override
  String get settingsCalendarSyncRowSub =>
      'Sincroniza iCloud, Google, Outlook y otras cuentas';

  @override
  String get settingsCalendarSyncBadge => 'Pronto';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Conecta los calendarios ya configurados en tu dispositivo (iCloud, Google Calendar, Outlook, CalDAV) con sincronización bidireccional real y sin inicios de sesión extra.';

  @override
  String get settingsCalendarSyncComingSoon => 'Disponible próximamente';

  @override
  String get settingsCalendarConnect => 'Conectar';

  @override
  String get settingsCalendarSyncPreviewNotice =>
      'La sincronización de cuentas estará disponible próximamente.';

  @override
  String get calendarSyncNativeExplain =>
      'Con un único permiso del sistema, Diamond-Aevum lee y actualiza los calendarios ya presentes en tu teléfono (iCloud, Google, Outlook, CalDAV), incluso sin conexión.';

  @override
  String get calendarSyncGrantButton => 'Conectar calendarios del dispositivo';

  @override
  String get calendarSyncConnectedToast =>
      'Calendarios del dispositivo conectados';

  @override
  String calendarSyncRefreshedToast(int count) {
    return 'Sincronizados $count eventos del dispositivo';
  }

  @override
  String get calendarSyncToggleTitle => 'Sincronizar calendarios';

  @override
  String get calendarSyncToggleSub =>
      'Muestra los eventos del dispositivo en Calendario e Inicio';

  @override
  String get calendarSyncVisibleHeading => 'CALENDARIOS VISIBLES';

  @override
  String get calendarSyncRefreshAction => 'Actualizar';

  @override
  String get calendarSyncNoCalendarsFound =>
      'No se encontraron calendarios en este dispositivo. Añade una cuenta de Google, iCloud u Outlook en los ajustes del sistema.';

  @override
  String get calendarSyncDefaultWriteHeading => 'GUARDAR NUEVOS EVENTOS EN';

  @override
  String get settingsNotificationsRow => 'Notificaciones';

  @override
  String get settingsNotificationsOn => 'Activas';

  @override
  String get settingsNotificationsOff => 'Desactivadas';

  @override
  String get notificationsEyebrow => 'Notificaciones';

  @override
  String get notificationsTitle => 'Mantente siempre al día';

  @override
  String get notificationsSubtitle =>
      'Un aviso el día de la nómina y cuando un recibo está listo. Nada más.';

  @override
  String get notificationsBenefitPayday =>
      'Aviso el día de la nómina, al empezar el nuevo ciclo';

  @override
  String get notificationsAllowButton => 'Activar notificaciones';

  @override
  String get notificationsDisableButton => 'Desactivar notificaciones';

  @override
  String get notificationsActiveBadge => 'Notificaciones activas';

  @override
  String get notificationsDisabledToast => 'Notificaciones desactivadas';

  @override
  String get notificationsLaterButton => 'Ahora no';

  @override
  String get notificationsDontAskAgainButton => 'No volver a preguntar';

  @override
  String get permissionDisableInApp => 'Desactivar permiso';

  @override
  String get permissionOpenSystemSettings => 'Abrir ajustes del dispositivo';

  @override
  String get permissionCameraDisabledToast => 'Acceso a la cámara desactivado';

  @override
  String get permissionGalleryDisabledToast =>
      'Acceso a la galería desactivado';

  @override
  String get settingsUpdatesSection => 'Actualizaciones';

  @override
  String get settingsUpdatesRow => 'Actualizaciones de la app';

  @override
  String get settingsUpdatesRowSub => 'Comprobar nuevas versiones en Android';

  @override
  String get settingsUpdatesChannel => 'Canal estable · Build 11';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Nueva versión disponible: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'No se pudieron comprobar las actualizaciones ahora';

  @override
  String get wizardStepPasscodeTitle => 'Protege con un código';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Puedes configurar un código de 4 o 6 dígitos ahora o más adelante en Seguridad.';

  @override
  String get wizardStepAiTitle => 'Escanea tus recibos';

  @override
  String get wizardStepAiSubtitle =>
      'Haz una foto del recibo y el gasto se rellena solo.';

  @override
  String get wizardAiSlide1Title => 'Haz una foto y registra al instante';

  @override
  String get wizardAiSlide1Body =>
      'Haz una foto de un recibo o elígelo de la galería: total, fecha, hora y tienda se rellenan solos.';

  @override
  String get wizardAiSlide2Title => 'Tu propia clave, sin intermediarios';

  @override
  String get wizardAiSlide2Body =>
      'La app conecta directamente desde tu teléfono con el proveedor elegido usando tu API Key personal (BYOK), sin suscripciones extra ni servidores externos.';

  @override
  String get wizardAiSlide3Title => 'Control total y confirmación rápida';

  @override
  String get wizardAiSlide3Body =>
      'Puedes cambiar de proveedor o desactivarlo cuando quieras en Ajustes → Avanzado, y siempre revisas los datos antes de guardar el gasto.';

  @override
  String get wizardReceiptsEyebrow => 'RECIBOS';

  @override
  String get wizardOcrSlideTitle => 'Todo en el teléfono, sin claves';

  @override
  String get wizardOcrSlideBody =>
      'El teléfono reconoce el texto impreso en el recibo y obtiene el total, la fecha y la tienda. La foto no se envía a nadie.';

  @override
  String get ocrIntroTitle => 'Cómo funciona el OCR';

  @override
  String get ocrIntroBody =>
      'OCR significa reconocimiento óptico de caracteres: el teléfono convierte el texto de una foto en palabras y números que la app puede usar.';

  @override
  String get ocrIntroStep1 =>
      'Haces una foto del recibo o lo eliges de la galería.';

  @override
  String get ocrIntroStep2 =>
      'El teléfono lee el texto y la app busca el total, la fecha y la tienda.';

  @override
  String get ocrIntroStep3 => 'Revisas los datos y guardas el gasto.';

  @override
  String get ocrIntroNote =>
      'Es gratis y la foto se lee en el teléfono. Con recibos descoloridos o arrugados puede fallar: en esos casos la IA suele ser más precisa.';

  @override
  String get ocrIntroActivate => 'Activar OCR';

  @override
  String get ocrIntroEnabled => 'OCR activado';

  @override
  String get ocrIntroDeactivate => 'Desactivar OCR';

  @override
  String get wizardProvidersActive => 'Proveedores activos';

  @override
  String get wizardOcrRowSub => 'En el teléfono, sin API Key';

  @override
  String get securityNotifDetailsRow => 'Mostrar contenido de notificaciones';

  @override
  String get securityNotifDetailsSub =>
      'Si está desactivado, el importe y la tienda no aparecen en las notificaciones';

  @override
  String get securitySectionTitle => 'Seguridad';

  @override
  String get securityPasscodeRow => 'Código de acceso';

  @override
  String get securityPasscodeActive => 'Código de acceso activo';

  @override
  String get securityPasscodeActiveShort => 'Activo';

  @override
  String get securityPasscodeNotSet => 'Sin código configurado';

  @override
  String get securitySetPasscode => 'Configurar código';

  @override
  String get securityChangePasscode => 'Cambiar código';

  @override
  String get securityRemovePasscode => 'Eliminar código';

  @override
  String get securityCreatePinTitle => 'Crea un código de 4 dígitos';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Crea un código de $digits dígitos';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits dígitos';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Introduce el código actual';

  @override
  String get securityVerifyToRemoveTitle =>
      'Confirma el código para eliminarlo';

  @override
  String get securityTimeoutRow => 'Solicitar código';

  @override
  String get securityTimeoutImmediate => 'Al salir de la app';

  @override
  String get securityTimeout1Min => 'Tras 1 minuto';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Tras $minutes minutos';
  }

  @override
  String get securityConfirmPinTitle => 'Confirma el código';

  @override
  String get securityEnterPinTitle => 'Introduce el código';

  @override
  String get securityPinWrong => 'Código incorrecto, inténtalo de nuevo';

  @override
  String get securityPinMismatch => 'Los códigos no coinciden';

  @override
  String get securityPasscodeSavedToast => 'Código de acceso guardado';

  @override
  String get securityPasscodeRemovedToast => 'Código de acceso eliminado';

  @override
  String get securityBiometricLabel => 'Desbloqueo biométrico';

  @override
  String get securityFingerprintLabel => 'Huella digital';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Configura primero una huella o rostro en los ajustes del dispositivo';

  @override
  String get securityBiometricSub =>
      'Desbloquea la app rápidamente con tu rostro o huella';

  @override
  String get securityBiometricReason =>
      'Autentícate para desbloquear Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Agitar para ocultar importes';

  @override
  String get securityShakeToHideSub =>
      'Agita el dispositivo para ocultar o mostrar los importes';

  @override
  String get securityHideAmountsRow => 'Ocultar importes';

  @override
  String get securityHideAmountsSub =>
      'Oculta saldos y movimientos en todas las pantallas';

  @override
  String get exportRowTitle => 'Exportar datos';

  @override
  String get exportRowSub => 'Guarda tus movimientos en CSV o Excel (.xlsx)';

  @override
  String get importRowTitle => 'Importar datos';

  @override
  String get importRowSub =>
      'Carga movimientos desde un archivo CSV o Excel (.xlsx)';

  @override
  String get exportSheetTitle => 'Exportar movimientos';

  @override
  String get exportFormatLabel => 'Formato de archivo';

  @override
  String get exportPeriodLabel => 'Período a exportar';

  @override
  String get exportRange30 => 'Últimos 30 días';

  @override
  String get exportRange60 => 'Últimos 60 días';

  @override
  String get exportRange365 => 'Últimos 365 días';

  @override
  String get exportRangeAll => 'Todo';

  @override
  String get exportRangeCustom => 'Personalizado';

  @override
  String get exportDateFrom => 'Desde';

  @override
  String get exportDateTo => 'Hasta';

  @override
  String exportCountPreview(int count) {
    return '$count movimientos seleccionados para exportar';
  }

  @override
  String get exportActionButton => 'Exportar archivo';

  @override
  String get exportNoTransactions =>
      'No hay movimientos en el período seleccionado.';

  @override
  String exportSuccessMessage(int count) {
    return 'Exportados $count movimientos';
  }

  @override
  String importSuccessMessage(int count) {
    return 'Importados $count movimientos';
  }

  @override
  String get importEmptyMessage =>
      'No se encontraron movimientos nuevos en el archivo.';

  @override
  String get avatarPickerTitle => 'Foto de perfil';

  @override
  String get avatarChangePhoto => 'Cambiar foto de perfil';

  @override
  String get avatarChooseGallery => 'Galería';

  @override
  String get avatarTakePhoto => 'Hacer foto';

  @override
  String get avatarCameraErrorToast =>
      'No se pudo abrir la cámara en este dispositivo';

  @override
  String get debugLogsTitle => 'Registros del sistema';

  @override
  String get debugLogsSub =>
      'Ver y exportar los registros guardados localmente';

  @override
  String get debugLogsExportAction => 'Exportar';

  @override
  String get debugLogsClearAction => 'Borrar registros';

  @override
  String get debugLogsExportedToast => 'Archivo de registros exportado';

  @override
  String get debugLogsClearedToast => 'Registros borrados';

  @override
  String get debugLogsEmpty => 'No hay registros para el filtro seleccionado';

  @override
  String get debugDistributionTitle => 'Canal Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simula la versión descargada online (Standalone) o Play Store';

  @override
  String get debugPlayIntro => 'Reproducir animación inicial';

  @override
  String get debugPlayIntroSub =>
      'Repite la animación del primer inicio sin tocar los datos';

  @override
  String get debugTestUpdatePrompt => 'Probar aviso de actualización';

  @override
  String get debugTestUpdatePromptSub =>
      'Muestra el aviso de actualización para el canal activo';

  @override
  String get updatePromptTitle => 'Actualización disponible';

  @override
  String get updatePromptIosBody =>
      'Hay una nueva versión de Diamond-Aevum disponible. Actualiza la app para obtener las últimas novedades y mejoras.';

  @override
  String get updatePromptPlayStoreBody =>
      'Hay una nueva versión de Diamond-Aevum en Google Play. Actualiza la app desde la tienda.';

  @override
  String get updatePromptStandaloneBody =>
      'Hay una nueva versión standalone disponible. Puedes descargarla y actualizar directamente desde la app.';

  @override
  String get updateStandaloneDownloadAction => 'Descargar y actualizar';

  @override
  String get updateInstallNowAction => 'Instalar actualización';

  @override
  String get updateStandaloneReadyBody =>
      'APK descargado: listo para instalar.';

  @override
  String get updateChangelogTitle => 'Novedades de esta versión';

  @override
  String get updateDownloadFailed =>
      'Error en la descarga. Inténtalo de nuevo más tarde.';

  @override
  String get updateInstallPermissionToast =>
      'Permite instalar desde esta fuente y pulsa Instalar de nuevo.';

  @override
  String get permissionCameraGrantedToast => 'Acceso a la cámara activado';

  @override
  String get permissionCameraDeniedToast => 'Acceso a la cámara denegado';

  @override
  String get permissionGalleryGrantedToast => 'Acceso a la galería activado';

  @override
  String get permissionGalleryDeniedToast => 'Acceso a la galería denegado';

  @override
  String get avatarResetDefault => 'Predeterminado';

  @override
  String get avatarTabMesh => 'Estilos Mesh';

  @override
  String get avatarTabPalettes => 'Paletas de color';

  @override
  String get avatarCropSquareTitle => 'Recorte cuadrado 1:1';

  @override
  String get avatarCropSquareHint =>
      'Ajusta la imagen dentro del cuadrado: se mostrará redonda en tu perfil.';

  @override
  String get settingsThemePaletteLabel => 'Tema de color';

  @override
  String get settingsThemesLightGroup => 'Temas claros';

  @override
  String get settingsThemesDarkGroup => 'Temas oscuros';

  @override
  String get settingsThemesShowMore => 'Mostrar más';

  @override
  String get settingsThemesShowLess => 'Mostrar menos';

  @override
  String get themeDefault => 'Predeterminado';

  @override
  String get themeClassicWhite => 'Classic White';

  @override
  String get themeClassicDark => 'Classic Dark';

  @override
  String get themeLightPorcelain => 'Porcelana';

  @override
  String get themeLightGlacier => 'Glaciar';

  @override
  String get themeLightCashmere => 'Cashmere';

  @override
  String get themeLightRoseQuartz => 'Cuarzo';

  @override
  String get themeLightBotanical => 'Salvia';

  @override
  String get themeLightBordeaux => 'Marfil';

  @override
  String get themeLightPeachAqua => 'Melocotón';

  @override
  String get themeLightSkyCream => 'Cielo';

  @override
  String get themeDarkObsidian => 'Ámbar';

  @override
  String get themeDarkNightfall => 'Medianoche';

  @override
  String get themeDarkPinewood => 'Bosque';

  @override
  String get themeDarkVelvetPlum => 'Rubí';

  @override
  String get themeDarkTwilight => 'Lavanda';

  @override
  String get themeDarkMochaGold => 'Champán';

  @override
  String get themeDarkCobalt => 'Cobalto';

  @override
  String get themeDarkEmerald => 'Esmeralda';

  @override
  String get settingsUpdatesAutoCheck => 'Comprobación automática';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Buscar nuevas versiones al abrir la aplicación';

  @override
  String get settingsUpdatesCheckNow => 'Buscar actualizaciones';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum está actualizada';

  @override
  String get presetDiamond => 'Zafiro';

  @override
  String get presetIndigo => 'Índigo';

  @override
  String get presetAmethyst => 'Amatista';

  @override
  String get presetEmerald => 'Esmeralda';

  @override
  String get presetAmber => 'Ámbar';

  @override
  String get presetCoral => 'Coral';

  @override
  String get catIncSalary => 'Nómina';

  @override
  String get catIncGifts => 'Regalos';

  @override
  String get catIncOtherIncome => 'Otros ingresos';

  @override
  String get catIncLoan => 'Préstamo';

  @override
  String get catIncParentalLeave => 'Permiso Parental';

  @override
  String get catIncInsurance => 'Prima de Seguro';

  @override
  String get catIncRefunds => 'Reembolsos';

  @override
  String get catIncSales => 'Ventas';

  @override
  String get catIncInvestments => 'Inversiones';

  @override
  String get catIncBonus => 'Bonus';

  @override
  String get catIncRent => 'Alquileres';

  @override
  String get catIncOther => 'Otro';

  @override
  String get catExpGroceries => 'Supermercado';

  @override
  String get catExpHome => 'Casa';

  @override
  String get catExpLeisure => 'Ocio';

  @override
  String get catExpHealth => 'Salud';

  @override
  String get catExpShopping => 'Compras';

  @override
  String get catExpTransport => 'Transporte';

  @override
  String get catExpStudy => 'Estudios';

  @override
  String get catExpGifts => 'Regalos';

  @override
  String get catExpBeauty => 'Belleza';

  @override
  String get catExpWork => 'Trabajo';

  @override
  String get catExpOther => 'Otro';

  @override
  String get catExpFuel => 'Combustible';

  @override
  String get legalRowTitle => 'Privacidad y notas legales';

  @override
  String get legalRowSub => 'Cómo se tratan tus datos y qué debes saber';

  @override
  String get legalUpdated => 'Última actualización: 28 de diciembre de 2026';

  @override
  String get legalStorageTitle => 'Tus datos permanecen en tu dispositivo';

  @override
  String get legalStorageBody =>
      'El perfil, los movimientos, presupuestos, categorías, eventos y preferencias se guardan solo en este dispositivo. El desarrollador no tiene servidores que los reciban, no puede verlos ni los recopila. El código de acceso (como hash) y tu clave API se guardan en el almacenamiento seguro del sistema.';

  @override
  String get legalNetworkTitle => 'Cuándo se conecta la app a Internet';

  @override
  String get legalNetworkBody =>
      '• Actualizaciones: la app lee un archivo de versión de GitHub y, si lo eliges, descarga desde allí la actualización. GitHub recibe datos técnicos como tu dirección IP.\n• Escaneo con Gemini, solo si lo activas: la foto del recibo se envía a Google con tu clave API.\n• OCR en el dispositivo Android: las fotos y el texto se procesan en el teléfono, pero el componente ML Kit de Google envía a Google datos técnicos de uso y rendimiento. En iPhone el reconocimiento usa Apple Vision en el dispositivo.';

  @override
  String get legalPermissionsTitle => 'Permisos';

  @override
  String get legalPermissionsBody =>
      'Cámara, fotos, calendario, notificaciones y biometría son opcionales y se usan solo para sus funciones. La app nunca recibe los datos de tu huella o rostro. Puedes revocar los permisos en cualquier momento desde los ajustes del sistema.';

  @override
  String get legalRightsTitle => 'El control de tus datos';

  @override
  String get legalRightsBody =>
      'Puedes editar tus datos en la app, exportar los movimientos a CSV o Excel y eliminarlo todo en Ajustes → Zona de peligro → Eliminar todos los datos. Para los datos tratados por Google o GitHub se aplican sus políticas.';

  @override
  String get legalFinanceTitle => 'No es asesoramiento financiero';

  @override
  String get legalFinanceBody =>
      'Diamond-Aevum es una herramienta de registro personal. No ofrece asesoramiento financiero, fiscal, contable ni de inversión, no se conecta a cuentas bancarias y no mueve dinero.';

  @override
  String get legalReceiptsTitle => 'Recibos y lectura automática';

  @override
  String get legalReceiptsBody =>
      'Los valores leídos por la IA o el OCR pueden ser incorrectos: revísalos siempre antes de guardar. El escaneo no sustituye al documento original: consérvalo cuando lo necesites para garantías, deducciones u obligaciones fiscales.';

  @override
  String get legalTrademarksTitle => 'Marcas';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple y los demás nombres y logotipos pertenecen a sus respectivos propietarios. Diamond-Aevum es un proyecto independiente, no afiliado ni respaldado por ellos.';

  @override
  String get legalContactTitle => 'Contacto';

  @override
  String get legalContactBody =>
      'Si tienes preguntas, abre una incidencia en la página de GitHub del proyecto. Las incidencias son públicas: no incluyas datos personales.';

  @override
  String get legalContactLink => 'Abrir el proyecto en GitHub';

  @override
  String get licensesRowTitle => 'Licencias de código abierto';

  @override
  String get licensesRowSub => 'Fuente Inter, Flutter y bibliotecas';

  @override
  String get settingsSectionDanger => 'Zona de peligro';

  @override
  String get eraseRowTitle => 'Eliminar todos los datos';

  @override
  String get eraseRowSub => 'Borra todo y empieza de cero';

  @override
  String get eraseConfirmTitle => '¿Eliminar todos los datos?';

  @override
  String get eraseConfirmBody =>
      'Se eliminarán de este dispositivo el perfil, los movimientos, presupuestos, categorías, eventos de la app, foto, código de acceso, clave API, preferencias y registros.\n\nLos archivos exportados y los eventos de los calendarios del teléfono permanecerán. Si quieres una copia, exporta antes tus datos.';

  @override
  String get eraseVerifyTitle => 'Introduce el código para eliminar los datos';

  @override
  String get eraseFinalTitle => 'Esta acción es irreversible';

  @override
  String get eraseFinalBody =>
      'No será posible recuperar los datos. ¿Quieres eliminarlos definitivamente?';

  @override
  String get eraseFinalAction => 'Eliminar todo';

  @override
  String get currencyCommonHeading => 'MÁS COMUNES';

  @override
  String get currencyAllHeading => 'TODAS LAS DIVISAS';

  @override
  String get currencySearchHint => 'Busca divisa o país';

  @override
  String get currencySearchEmpty => 'No se ha encontrado ninguna divisa.';

  @override
  String get currencyNoConversionNote =>
      'Los importes ya guardados no se convierten.';

  @override
  String get calendarTypeEvent => 'Evento';

  @override
  String get calendarTypeChecklist => 'Checklist';

  @override
  String get calendarTypeEventSub =>
      'Se guarda en el calendario del teléfono, con un aviso.';

  @override
  String get calendarTypeChecklistSub =>
      'Se queda solo en esta app y se puede marcar. No envía avisos.';

  @override
  String get calendarReminderRow => 'Aviso';

  @override
  String get calendarReminderNone => 'Ninguno';

  @override
  String get calendarReminderAtTime => 'A la hora del evento';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min antes';
  }

  @override
  String get calendarReminderHourBefore => '1 hora antes';

  @override
  String get calendarReminderDayBefore => '1 día antes';

  @override
  String get calendarReminderDayBeforeAt9 => 'Día anterior, 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Guardado en el calendario $name';
  }

  @override
  String get calendarErrorPermission =>
      'Para guardar el evento en el teléfono hace falta el permiso del calendario. Concédelo o elige Checklist.';

  @override
  String get calendarErrorSave =>
      'El calendario del teléfono no ha aceptado el cambio. Inténtalo de nuevo o hazlo desde la app del calendario.';

  @override
  String get betaDialogTitle => 'Versión beta';

  @override
  String get betaDialogBody =>
      'Diamond-Aevum sigue en desarrollo: algunas cosas pueden cambiar o no funcionar a la perfección. Por seguridad, exporta tus datos desde Ajustes de vez en cuando.';

  @override
  String get aiKeyCheckingTitle => 'Probando la clave…';

  @override
  String get aiKeyCheckingBody =>
      'Envío a Gemini una pequeña solicitud de prueba.';

  @override
  String get aiKeyWorkingTitle => 'La clave funciona';

  @override
  String get aiKeyWorkingBody =>
      'Gemini ha respondido. Ya puedes escanear recibos.';

  @override
  String get aiKeyQuotaTitle => 'Clave válida, límite alcanzado';

  @override
  String get aiKeyQuotaBody =>
      'Google reconoce la clave, pero las solicitudes disponibles se han agotado por ahora. Se ha guardado: inténtalo más tarde.';

  @override
  String get aiKeyRejectedTitle => 'La clave no funciona';

  @override
  String get aiKeyRejectedBody =>
      'Google la ha rechazado, así que no se ha guardado. Comprueba que la has copiado entera.';

  @override
  String get aiKeyUnreachableTitle => 'No se puede comprobar';

  @override
  String get aiKeyUnreachableBody =>
      'Gemini no ha respondido. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get aiKeyFixAction => 'Corregir la clave';

  @override
  String get aiKeyRetryAction => 'Reintentar';

  @override
  String get aiKeySaveAnywayAction => 'Guardar sin comprobar';

  @override
  String get checklistNewTitle => 'Nueva checklist';

  @override
  String get checklistEditTitle => 'Editar checklist';

  @override
  String get checklistTitleHint => 'Ej. Compra, cosas por pagar...';

  @override
  String get checklistItemsLabel => 'Elementos';

  @override
  String checklistItemHint(int number) {
    return 'Elemento $number';
  }

  @override
  String get checklistAddItem => 'Añadir elemento';

  @override
  String get paydayReminderRow => 'Aviso de la nómina';

  @override
  String get paydayReminderRowSub => 'Hacia las 9:00 del día de la nómina';

  @override
  String get paydayReminderTitle => 'Hoy es el día de la nómina';

  @override
  String get paydayReminderBody =>
      'Empieza un nuevo periodo. Cuando llegue, registra el ingreso.';

  @override
  String get notificationsBenefitReceipt =>
      'Aviso cuando termina la lectura de un recibo';
}
