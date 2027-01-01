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
  String get commonNote => 'Nota';

  @override
  String get commonDate => 'Fecha';

  @override
  String get commonNoData => 'Sin movimientos en este ciclo';

  @override
  String get wizardWelcomeTitle => 'Bienvenido';

  @override
  String get wizardWelcomeSubtitle =>
      'Apunta lo que entra y lo que sale, y mira cuánto te queda hasta la próxima nómina.';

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
  String get wizardStepPaydayTitle => '¿Qué día cobras?';

  @override
  String get wizardStepPaydaySubtitle =>
      'La app cuenta de una nómina a la siguiente, no del 1 al 31. Así ves cuánto puedes gastar de verdad.';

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
      'Elige el día en que cobras: desde ahí la app empieza a contar cada mes.';

  @override
  String get wizardMainIncomeSource => 'Ingreso principal';

  @override
  String get wizardEstimatedIncome => 'Ingreso mensual estimado';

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
  String get homeNextPaydayLabel => 'Próximo cobro';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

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
  String get financeViewTitle => 'Vista de Finanzas';

  @override
  String get financeViewColumns => 'Columnas';

  @override
  String get financeViewColumnsSub => 'Ingresos y gastos comparados';

  @override
  String get financeViewTrend => 'Evolución';

  @override
  String get financeViewTrendSub => 'Lo que te queda, día a día';

  @override
  String get financeViewDays => 'Días';

  @override
  String get financeViewDaysSub => 'Los días en que más gastas';

  @override
  String get financeViewCompact => 'Esencial';

  @override
  String get financeViewCompactSub => 'Sin gráfico, directo a los movimientos';

  @override
  String get financeTrendLeft => 'Te quedan';

  @override
  String get financeTrendToday => 'Hoy';

  @override
  String get financeDaysTitle => 'Gastos día a día';

  @override
  String get financeDaysLess => 'Menos';

  @override
  String get financeDaysMore => 'Más gasto';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días para la próxima nómina',
      one: '1 día para la próxima nómina',
    );
    return '$_temp0';
  }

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
  String get financeNoteHint => 'Ej. Supermercado, alquiler, nómina...';

  @override
  String get financeAllFilter => 'Todos';

  @override
  String get budgetTitle => 'Gráfico';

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
  String get calendarViewYear => 'Año';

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
  String get settingsLanguageRow => 'Idioma de la app';

  @override
  String get settingsLanguageSystem => 'Sistema';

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
      'Restaura las 12 categorías de ingresos y las 12 de gastos';

  @override
  String get settingsDebugResetCategoriesDone => 'Categorías base restauradas';

  @override
  String get settingsRestartWizard => 'Repetir asistente inicial';

  @override
  String get settingsRestartWizardSub =>
      'Reconfigura perfil, día de cobro y preferencias';

  @override
  String get settingsSectionDataSync => 'Sincronización de datos';

  @override
  String get settingsSearchHint => 'Buscar en ajustes...';

  @override
  String settingsSearchEmpty(String query) {
    return 'No se encontraron ajustes para \"$query\"';
  }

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
  String get settingsProAiRowSub =>
      'Quién lee tus recibos: el teléfono o una IA';

  @override
  String get settingsProAiEyebrow => 'ESCANEO DE RECIBOS IA';

  @override
  String get settingsProAiSheetTitle => 'Proveedores para recibos';

  @override
  String get settingsProAiSubtitle =>
      'Haces una foto del recibo y la app escribe sola el importe, la fecha y la tienda. Elige quién lo lee: puedes activar más de uno.';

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
      'La clave API es un código personal: permite a la app usar Gemini con tu cuenta. Abre Google AI Studio, entra con Google, pulsa \"Create API key\", copia el código y pégalo aquí.';

  @override
  String get aiKeyGuideClaude =>
      'La clave API es un código personal: permite a la app usar Claude con tu cuenta. Abre la Consola de Claude, ve a API Keys, crea una clave y pégala aquí. Es de pago: necesitas saldo y cada recibo cuesta algo.';

  @override
  String get aiKeyGuideChatGpt =>
      'La clave API es un código personal: permite a la app usar ChatGPT con tu cuenta. Abre OpenAI Platform, ve a API Keys, crea una clave y pégala aquí. Es de pago: necesitas saldo y cada recibo cuesta algo. La suscripción a ChatGPT no incluye la API.';

  @override
  String get aiGeminiConsentTitle => 'Términos y Privacidad';

  @override
  String get aiGeminiConsentDataHeading => 'Los datos salen del dispositivo';

  @override
  String get aiGeminiConsentDataBody =>
      '• Al escanear un recibo, la foto sale de tu teléfono y se envía directamente por HTTPS a las APIs de Google Gemini usando tu clave API personal.\n• La app no utiliza servidores intermedios: los datos extraídos y tu clave permanecen guardados solo en tu dispositivo.\n• Cubre cualquier dato sensible innecesario antes de tomar la foto.';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Espacio Económico Europeo, Suiza y Reino Unido: según los términos de Google, las fotos y los datos enviados no se usan para mejorar sus productos.\n• Otros países: con la cuota gratuita, Google puede usar fotos y datos para mejorar sus productos y modelos de IA, y revisores humanos pueden leerlos.\n• Los límites y posibles costes dependen de tu cuenta de Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Aceptar y continuar';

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
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider ha rechazado la API Key. Revísala en Ajustes → Avanzado.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Se ha alcanzado el límite de peticiones de $provider. Inténtalo más tarde.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider no responde: comprueba la conexión e inténtalo en breve.';
  }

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
  String get settingsOcrRowTitle => 'OCR en el dispositivo';

  @override
  String get settingsOcrRowSubAndroid =>
      'El teléfono lee el recibo por sí solo. Es gratis y la foto se queda aquí.';

  @override
  String get settingsOcrRowSubIos =>
      'El teléfono lee el recibo por sí solo. Es gratis y la foto se queda aquí.';

  @override
  String get settingsOcrEnhanceTitle => 'Mejorar legibilidad de imagen';

  @override
  String get settingsOcrEnhanceSub =>
      'Endereza y aclara la foto para que se lea mejor';

  @override
  String get settingsReceiptEngineTitle => 'Motor predeterminado';

  @override
  String get receiptScanButtonSubOcr =>
      'Haz una foto: el teléfono escribe el importe, la fecha y la tienda';

  @override
  String get receiptScanAnalyzingOcr => 'Leyendo recibo con OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'Lo hace el teléfono: la foto se queda aquí';

  @override
  String get receiptScanErrorOcrEmpty =>
      'No se encontró texto legible. Prueba con una foto más nítida.';

  @override
  String get settingsSectionCalendar => 'Calendario';

  @override
  String get settingsCalendarSyncRow => 'Calendarios del dispositivo';

  @override
  String get settingsCalendarSyncRowSub =>
      'Mira aquí también tus eventos de Google, iCloud y Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Pronto';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Mira en la app los eventos que ya tienes en el teléfono. Los que creas aquí también aparecen en tu calendario.';

  @override
  String get calendarSyncNativeExplain =>
      'Da permiso una sola vez: no tienes que volver a entrar en tus cuentas y funciona también sin Internet.';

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
  String get notificationsLaterButton => 'Ahora no';

  @override
  String get notificationsDontAskAgainButton => 'No volver a preguntar';

  @override
  String get permissionDisableInApp => 'Desactivar permiso';

  @override
  String get permissionOpenSystemSettings => 'Abrir ajustes del dispositivo';

  @override
  String get settingsUpdatesSection => 'Actualizaciones';

  @override
  String get settingsUpdatesRow => 'Actualizaciones de la app';

  @override
  String get settingsUpdatesRowSub => 'Comprobar nuevas versiones en Android';

  @override
  String get settingsUpdatesChannel => 'Canal estable';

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
  String get wizardAiSlide2Title =>
      '¿Quieres más precisión? Usa la inteligencia artificial';

  @override
  String get wizardAiSlide2Body =>
      'Un servicio como Gemini, Claude o ChatGPT puede leer el recibo en lugar del teléfono. Necesitas una clave API: un código personal que creas en su web y pegas aquí.';

  @override
  String get wizardAiSlide3Title => 'Control total y confirmación rápida';

  @override
  String get wizardAiSlide3Body =>
      'Siempre revisas los datos antes de guardar. Puedes cambiar de servicio o apagarlo cuando quieras en Ajustes → Avanzado.';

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
  String get wizardOcrRowSub => 'Lo hace el teléfono, gratis';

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
  String get securityPasscodeNotSet => 'Sin código configurado';

  @override
  String get securitySetPasscode => 'Configurar código';

  @override
  String get securityChangePasscode => 'Cambiar código';

  @override
  String get securityRemovePasscode => 'Eliminar código';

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
      '¿Alguien mira? Agita el teléfono y los importes desaparecen. Agítalo otra vez para verlos.';

  @override
  String get securityHideAmountsRow => 'Ocultar importes';

  @override
  String get securityHideAmountsSub => 'En lugar de los números ves puntos';

  @override
  String get exportRowTitle => 'Exportar datos';

  @override
  String get exportRowSub =>
      'Guarda una copia de los movimientos para abrirla con Excel';

  @override
  String get importRowTitle => 'Importar datos';

  @override
  String get importRowSub =>
      'Trae los movimientos de otra app, del banco o de Excel';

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
  String get settingsThemesLightGroup => 'Temas claros';

  @override
  String get settingsThemesDarkGroup => 'Temas oscuros';

  @override
  String get settingsThemesShowMore => 'Mostrar más';

  @override
  String get settingsThemesShowLess => 'Mostrar menos';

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
      'Al abrir la app, te dice si hay una versión nueva';

  @override
  String get settingsUpdatesCheckNow => 'Buscar actualizaciones';

  @override
  String get settingsUpdatesUpToDate => 'Diamond-Aevum está actualizada';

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
  String get settingsSectionPrivacy => 'Privacidad';

  @override
  String get settingsSectionFeedback => 'Comentarios';

  @override
  String get privacyRowTitle => 'Política de privacidad';

  @override
  String get privacyRowSub => 'Qué datos usa la app y adónde van';

  @override
  String get legalNotesRowTitle => 'Notas legales';

  @override
  String get legalNotesRowSub => 'Dinero, recibos y marcas: qué debes saber';

  @override
  String get legalUpdated => 'Última actualización: 1 de enero de 2027';

  @override
  String get legalStorageTitle => 'Tus datos permanecen en tu dispositivo';

  @override
  String get legalStorageBody =>
      'Tu perfil, movimientos, presupuestos, categorías, eventos y preferencias se guardan solo en este dispositivo. El desarrollador no tiene servidores que los reciban, no puede verlos y no los recopila. El código de acceso (en forma de hash) y tus claves API se guardan en el almacenamiento seguro del sistema.';

  @override
  String get legalNetworkTitle => 'Cuándo se conecta la app a Internet';

  @override
  String get legalNetworkBody =>
      '• Actualizaciones: la app lee un archivo de versión de GitHub y, si lo eliges, descarga de allí la actualización. GitHub recibe datos técnicos como tu dirección IP.\n• Escaneo con Gemini, Claude o ChatGPT, solo si lo activas: la foto del recibo se envía a Google, a Anthropic o a OpenAI con tu clave API.\n• Modelo local, solo si lo activas: la foto se envía a la dirección que has indicado.\n• OCR en el dispositivo Android: la foto y el texto se procesan en el teléfono, pero el componente ML Kit de Google le envía datos técnicos de uso y rendimiento. En iPhone, el reconocimiento usa Apple Vision en el dispositivo.\n• Usuarios activos, solo si aceptas: una vez al día la app comunica al sitio web del desarrollador que se ha abierto y, la primera vez, que es una instalación nueva. No envía identificadores ni contenidos tuyos: el sitio guarda solo el número total de aperturas de cada día. Como en toda conexión, Cloudflare, que aloja el sitio, recibe la dirección IP; el desarrollador no la guarda.\n• Comentarios, solo cuando pulsas Enviar: el mismo sitio recibe el mensaje, el email si lo escribes, el idioma, la versión de la app y el sistema.';

  @override
  String get legalPermissionsTitle => 'Permisos';

  @override
  String get legalPermissionsBody =>
      'Cámara, fotos, calendario, notificaciones y biometría son opcionales y se usan solo para sus funciones. La app nunca recibe los datos de tu huella o rostro. Puedes revocar los permisos en cualquier momento desde los ajustes del sistema.';

  @override
  String get legalRightsTitle => 'El control de tus datos';

  @override
  String get legalRightsBody =>
      'Puedes editar tus datos en la app, exportar los movimientos en CSV o Excel y eliminarlo todo desde Ajustes → Zona de peligro → Eliminar todos los datos. Para los datos tratados por Google, Anthropic, OpenAI o GitHub se aplican sus propias políticas.';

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
      'Si tienes preguntas, usa Enviar comentarios en Ajustes → Comentarios: el mensaje llega en privado al desarrollador. También puedes abrir una incidencia en GitHub, pero allí es pública: no incluyas datos personales.\nEmail: app@stefanopislaru.com';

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
  String aiKeyCheckingBody(String provider) {
    return 'Envío a $provider una pequeña petición de prueba.';
  }

  @override
  String get aiKeyWorkingTitle => 'La clave funciona';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider ha respondido. Ya puedes escanear recibos.';
  }

  @override
  String get aiKeyQuotaTitle => 'Clave válida, límite alcanzado';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company reconoce la clave, pero las peticiones disponibles se han agotado por ahora. Se ha guardado: inténtalo más tarde.';
  }

  @override
  String get aiKeyRejectedTitle => 'La clave no funciona';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company la ha rechazado, así que no se ha guardado. Comprueba que la has copiado entera.';
  }

  @override
  String get aiKeyUnreachableTitle => 'No se puede comprobar';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider no ha respondido. Comprueba la conexión e inténtalo de nuevo.';
  }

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

  @override
  String get paydaySnoozeAction => 'Recuérdamelo esta noche';

  @override
  String get paydaySnoozedLabel => 'Te lo recuerdo esta noche hacia las 20:00.';

  @override
  String get paydayCardAdd => 'Registrar ingreso';

  @override
  String get paydayEveningTitle => '¿Ha llegado el sueldo?';

  @override
  String get paydayEveningBody => 'Si ha llegado, registra el ingreso.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Cuando escaneas un recibo, la foto sale de tu teléfono y se envía directamente por HTTPS a la API de Anthropic con tu API Key personal.\n• La app no usa servidores intermedios: los datos extraídos y tu clave se guardan solo en tu dispositivo.\n• Antes de hacer la foto, cubre los datos sensibles innecesarios (p. ej. los números de la tarjeta).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Cómo usa $company las fotos';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Según los términos comerciales de Anthropic, los datos enviados por la API no se usan para entrenar sus modelos, salvo que lo autorices.\n• Anthropic los conserva normalmente 30 días, y más tiempo solo en casos especiales como obligaciones legales o abusos.\n• El servicio es de pago: los costes se cargan a tu cuenta de Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Cuando escaneas un recibo, la foto sale de tu teléfono y se envía directamente por HTTPS a la API de OpenAI con tu API Key personal.\n• La app no usa servidores intermedios: los datos extraídos y tu clave se guardan solo en tu dispositivo.\n• Antes de hacer la foto, cubre los datos sensibles innecesarios (p. ej. los números de la tarjeta).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Según los términos comerciales de OpenAI, los datos enviados por la API no se usan para entrenar sus modelos, salvo que lo autorices.\n• OpenAI los conserva normalmente 30 días, y más tiempo solo en casos especiales como obligaciones legales o abusos.\n• El servicio es de pago: los costes se cargan a tu cuenta de OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Leer los términos de $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Tengo al menos 18 años, acepto los términos de $company y entiendo que las fotos de los recibos se envían desde mi dispositivo a $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Activar $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Clave válida, sin saldo';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company reconoce la clave, pero tu cuenta no tiene saldo. Se ha guardado: añade saldo para escanear.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'Tu cuenta de $company se ha quedado sin saldo. Añade más o elige otro proveedor.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'El modelo ya no está disponible en el servidor o no lee imágenes. Revísalo en Ajustes → Avanzado.';

  @override
  String get localModelName => 'Modelo local';

  @override
  String get localModelShort => 'Local';

  @override
  String get localModelRowSub =>
      'Para expertos: una IA instalada en tu ordenador';

  @override
  String get localModelIntro =>
      'Usa un modelo que se ejecute en tu ordenador, servidor o teléfono. La foto va solo a la dirección que indiques aquí.';

  @override
  String get localModelHelp =>
      'Funciona con Ollama, LM Studio, llama.cpp y otros programas compatibles con la API de OpenAI. El modelo debe poder leer imágenes. El teléfono y el ordenador deben estar en la misma red, y el programa debe aceptar conexiones de la red (en Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Dirección del servidor';

  @override
  String get localModelKeyLabel => 'API Key (opcional)';

  @override
  String get localModelModelLabel => 'Modelo';

  @override
  String get localModelModelHint => 'Nombre del modelo';

  @override
  String get localModelFindAction => 'Buscar modelos';

  @override
  String get localModelNoneFound =>
      'El servidor responde, pero no tiene modelos. Descarga uno o escribe el nombre.';

  @override
  String get localModelAddressInvalid =>
      'Dirección no válida. Ejemplo: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Fuera de tu red doméstica hace falta una dirección https; si no, las fotos viajarían sin protección.';

  @override
  String get localModelCheckingTitle => 'Probando el modelo…';

  @override
  String get localModelCheckingBody =>
      'El primer inicio puede tardar unos minutos.';

  @override
  String get localModelWorkingTitle => 'El modelo funciona';

  @override
  String get localModelFailedTitle => 'El modelo no responde bien';

  @override
  String get localModelUnreachableTitle => 'No se puede acceder al servidor';

  @override
  String get localModelUnreachableBody =>
      'Comprueba que el programa esté abierto, que la dirección sea correcta y que el teléfono esté en la misma red.';

  @override
  String get localModelKeyRejected => 'El servidor ha rechazado la API Key.';

  @override
  String get localModelMissing =>
      'El servidor no conoce este modelo. Revisa el nombre o la dirección.';

  @override
  String get localModelNoVision =>
      'Este modelo no lee imágenes. Elige uno que sí pueda.';

  @override
  String get localModelIncompatible =>
      'El servidor ha respondido de una forma que la app no entiende.';

  @override
  String get localModelFixAction => 'Editar los datos';

  @override
  String get localModelRemoveAction => 'Quitar el modelo';

  @override
  String get localModelSavedToast => 'Modelo local guardado';

  @override
  String get localModelRemovedToast => 'Modelo local eliminado';

  @override
  String get importTitle => 'Importar movimientos';

  @override
  String get importReading => 'Leyendo el archivo…';

  @override
  String get importSaving => 'Guardando los movimientos…';

  @override
  String importFoundTitle(int count) {
    return '$count movimientos para importar';
  }

  @override
  String get importNothingTitle => 'Nada nuevo que importar';

  @override
  String importPeriod(String start, String end) {
    return 'Del $start al $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Ingresos ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Gastos ($count)';
  }

  @override
  String get importSkippedTitle => 'Filas omitidas';

  @override
  String get importSkippedDuplicates => 'Ya presentes en la app';

  @override
  String get importSkippedTransfers => 'Movimientos entre tus cuentas';

  @override
  String get importSkippedUnfinished => 'Pendientes, canceladas o rechazadas';

  @override
  String get importSkippedUnreadable => 'Sin fecha o importe válidos';

  @override
  String get importForeignTitle => 'Incluir importes en otras divisas';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count movimientos en $currencies. El número se mantiene igual, sin conversión.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Crear las categorías que faltan ($count)';
  }

  @override
  String get importMonthFirst => 'El mes va antes que el día';

  @override
  String get importMonthFirstSub =>
      'Las fechas del archivo se pueden leer de dos formas: comprueba el periodo de arriba.';

  @override
  String get importColumnsTitle => 'Columnas del archivo';

  @override
  String get importColumnsHint =>
      'Si algo no cuadra, toca un elemento y elige la columna correcta.';

  @override
  String get importColumnsNeeded =>
      'No reconozco todas las columnas. Indica al menos la fecha y el importe.';

  @override
  String get importColumnNone => 'Ninguna';

  @override
  String importColumnNumber(int number) {
    return 'Columna $number';
  }

  @override
  String get importFieldDate => 'Fecha';

  @override
  String get importFieldAmount => 'Importe';

  @override
  String get importFieldIncome => 'Importe de ingresos';

  @override
  String get importFieldExpense => 'Importe de gastos';

  @override
  String get importFieldType => 'Ingreso o gasto';

  @override
  String get importFieldCategory => 'Categoría';

  @override
  String get importFieldNote => 'Nota';

  @override
  String get importFieldCurrency => 'Divisa';

  @override
  String get importAction => 'Importar';

  @override
  String get importDoneTitle => 'Importación completada';

  @override
  String get importErrorTitle => 'No puedo leer el archivo';

  @override
  String get importErrorOldExcel =>
      'Es un archivo Excel antiguo .xls o protegido con contraseña. Ábrelo con Excel, Hojas de cálculo de Google o LibreOffice, guárdalo como .xlsx o CSV e inténtalo de nuevo.';

  @override
  String get importErrorEmpty => 'El archivo está vacío o supera los 20 MB.';

  @override
  String get importErrorUnreadable =>
      'El contenido no es una tabla que la app reconozca. Hace falta un archivo CSV, Excel (.xlsx) u OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Enviar comentarios';

  @override
  String get feedbackRowSub => 'Informa de un problema o propón una función';

  @override
  String get languageSearchHint => 'Buscar un idioma';

  @override
  String get languageSearchEmpty => 'No se encontró ningún idioma.';

  @override
  String get amountsHiddenToast => 'Datos ocultos';

  @override
  String get amountsShownToast => 'Datos visibles';

  @override
  String get helpRowTitle => 'Cómo funciona la app';

  @override
  String get helpRowSub => 'Lo principal, en palabras sencillas';

  @override
  String get helpCycleTitle => 'De una nómina a la siguiente';

  @override
  String get helpCycleBody =>
      'Elige el día en que cobras. Si es el 27, para la app el mes va del 27 al 26. El importe grande de Inicio es lo que te queda: los ingresos menos los gastos.';

  @override
  String get helpMoneyTitle => 'Ingresos y gastos';

  @override
  String get helpMoneyBody =>
      'En Finanzas pulsa Añadir y escribe cuánto has gastado o recibido. En Gráfico ves adónde va el dinero y puedes poner un límite de gasto a cada categoría.';

  @override
  String get helpReceiptsTitle => 'Recibos';

  @override
  String get helpReceiptsBody =>
      'Haz una foto de un recibo y la app intenta escribir sola el importe, la fecha y la tienda. Puede equivocarse: revisa siempre antes de guardar.';

  @override
  String get helpCalendarTitle => 'Eventos y listas';

  @override
  String get helpCalendarBody =>
      'En Calendario ves lo que has gastado cada día, apuntas eventos y haces listas para ir marcando.';

  @override
  String get helpDataTitle => 'Dónde están tus datos';

  @override
  String get helpDataBody =>
      'Solo en este teléfono, sin cuenta. Si pierdes el teléfono o borras la app, pierdes también los datos: guarda una copia de vez en cuando con Exportar datos.';

  @override
  String get usageRowTitle => 'Recuento de usuarios activos';

  @override
  String get usageRowSub => 'Cuenta quién usa la app, sin nombres ni importes';

  @override
  String get usageStepTitle => '¿Podemos contarte entre quienes usan la app?';

  @override
  String get usageStepSubtitle =>
      'Solo sirve para saber cuántas personas usan Diamond-Aevum. Nada más.';

  @override
  String get usageSentTitle => 'Qué se envía, una vez al día';

  @override
  String get usageSentBody =>
      'Solo que la app se ha abierto y, la primera vez, que es una instalación nueva.';

  @override
  String get usageNotSentTitle => 'Qué no se envía';

  @override
  String get usageNotSentBody =>
      'Nombre, email, importes, movimientos, eventos y lo que haces en la app.';

  @override
  String get usageChangeNote =>
      'Puedes cambiar de idea cuando quieras en Ajustes → Privacidad.';

  @override
  String get usageAccept => 'Sí, contadme';

  @override
  String get usageDecline => 'No, gracias';

  @override
  String get feedbackIntro => 'El mensaje llega en privado al desarrollador.';

  @override
  String get feedbackMessageLabel => 'Mensaje';

  @override
  String get feedbackMessageHint => '¿Qué no funciona o qué te gustaría?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Solo si quieres una respuesta';

  @override
  String feedbackAttached(String details) {
    return 'Con el mensaje se envían también el idioma, la versión de la app y el sistema: $details.';
  }

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSentTitle => '¡Gracias!';

  @override
  String get feedbackSentBody => 'El mensaje ha llegado.';

  @override
  String get feedbackErrorEmail => 'Revisa el email: parece mal escrito.';

  @override
  String get feedbackErrorTooMany =>
      'Demasiados envíos en poco tiempo. Vuelve a intentarlo en unos minutos.';

  @override
  String get feedbackErrorFailed =>
      'No se ha podido enviar. El texto sigue aquí: comprueba la conexión y vuelve a intentarlo.';

  @override
  String get recurringTitle => 'Pagos recurrentes';

  @override
  String get recurringIntro =>
      'Alquiler, suscripciones, facturas: escríbelos una vez y, el día justo, la app los añade sola a los movimientos. No se mueve dinero, solo se mantienen tus cuentas al día.';

  @override
  String get recurringNoteHint => 'Ej. Alquiler';

  @override
  String get recurringEveryLabel => 'Se repite';

  @override
  String get repeatWeek => 'Cada semana';

  @override
  String get repeatMonth => 'Cada mes';

  @override
  String get repeatTwoMonths => 'Cada 2 meses';

  @override
  String get repeatThreeMonths => 'Cada 3 meses';

  @override
  String get repeatYear => 'Cada año';

  @override
  String get recurringNextLabel => 'Próxima vez';

  @override
  String get recurringDeleteNote => 'Los movimientos ya añadidos se quedan.';

  @override
  String recurringUpcoming(String amount) {
    return 'Pendiente antes de la nómina: $amount';
  }

  @override
  String get widgetDescription => 'Lo que te queda hasta la próxima nómina';

  @override
  String get widgetStale => 'Abre la app para actualizar';

  @override
  String get securityWidgetRow => 'Mostrar importes en el widget';

  @override
  String get securityWidgetSub =>
      'Si está desactivado, el widget muestra puntos: se puede leer sin el código';

  @override
  String get helpRecurringTitle => 'Pagos recurrentes';

  @override
  String get helpRecurringBody =>
      'En Finanzas abre Pagos recurrentes y escribe lo que pagas siempre igual, por ejemplo el alquiler. El día justo la app lo añade sola.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Mantén pulsada la pantalla de inicio del teléfono, elige Widgets y busca Diamond Aevum: ves lo que te queda sin abrir la app.';

  @override
  String widgetPayday(String days) {
    return '$days para cobrar';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'Pendiente $amount';
  }

  @override
  String get emailRowSub => 'O escribe un email';

  @override
  String get emailCopiedToast => 'Dirección de email copiada';
}
