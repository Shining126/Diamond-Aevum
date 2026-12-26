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
  String get appVersionTag => 'v0.0.2';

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
  String get wizardGenderOther => 'Otro';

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
  String get homeCycleNet => 'Saldo del ciclo';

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
  String get homeRecentMovements => 'Movimientos recientes';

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
  String get settingsSectionDebug => 'Herramientas de prueba (Debug)';

  @override
  String get settingsEditProfile => 'Editar perfil';

  @override
  String get settingsPaydayRow => 'Día de cobro';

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
      'Mobile v0.0.2 (build 4) · Autogestión y Finanzas';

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
  String get catIncOther => 'Otro';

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
}
