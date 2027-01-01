// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Diamond-Aevum';

  @override
  String get navFinance => 'Finanças';

  @override
  String get navBudget => 'Gráfico';

  @override
  String get navHome => 'Início';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get navSettings => 'Definições';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonDone => 'Concluído';

  @override
  String get commonOk => 'OK';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get commonIncome => 'Receitas';

  @override
  String get commonExpense => 'Despesas';

  @override
  String get commonIncomeSingle => 'Receita';

  @override
  String get commonExpenseSingle => 'Despesa';

  @override
  String get commonBalance => 'Saldo';

  @override
  String get commonCategory => 'Categoria';

  @override
  String get commonCategories => 'Categorias';

  @override
  String get commonNote => 'Nota';

  @override
  String get commonDate => 'Data';

  @override
  String get commonNoData => 'Sem movimentos neste ciclo';

  @override
  String get wizardWelcomeTitle => 'Olá!';

  @override
  String get wizardWelcomeSubtitle =>
      'Aponta o que entra e o que sai, e vê quanto te resta até ao próximo salário.';

  @override
  String get wizardStart => 'Começar a configuração';

  @override
  String get wizardStepIdentityTitle => 'Como te chamas?';

  @override
  String get wizardStepIdentitySubtitle =>
      'O teu nome e apelido ficam guardados apenas no teu dispositivo.';

  @override
  String get wizardFirstName => 'Nome';

  @override
  String get wizardLastName => 'Apelido';

  @override
  String get wizardFirstNameHint => 'ex. Alex';

  @override
  String get wizardLastNameHint => 'ex. Silva';

  @override
  String get wizardStepGenderTitle => 'Como te identificas?';

  @override
  String get wizardStepGenderSubtitle =>
      'Um detalhe rápido para personalizar o teu perfil.';

  @override
  String get wizardStepBirthTitle => 'Quando nasceste?';

  @override
  String get wizardStepBirthSubtitle =>
      'A tua data de nascimento é privada e fica guardada apenas neste dispositivo.';

  @override
  String get wizardStepPaydayTitle => 'Quando chega o salário?';

  @override
  String get wizardStepPaydaySubtitle =>
      'A app conta de um salário ao outro, não do dia 1 ao 31. Assim vês quanto podes mesmo gastar.';

  @override
  String get wizardStepAppearanceTitle => 'Escolhe o aspeto';

  @override
  String get wizardStepAppearanceSubtitle =>
      'Alterna entre claro, escuro ou automático quando quiseres.';

  @override
  String get wizardGender => 'Género';

  @override
  String get wizardGenderMale => 'Masculino';

  @override
  String get wizardGenderFemale => 'Feminino';

  @override
  String get wizardGenderPreferNot => 'Prefiro não dizer';

  @override
  String get wizardBirthDate => 'Data de nascimento';

  @override
  String get wizardBirthDateSelect => 'Escolher data';

  @override
  String get wizardEmail => 'E-mail';

  @override
  String get wizardEmailHint => 'nome@exemplo.pt';

  @override
  String get wizardStepIncomeTitle => 'Receitas e salário';

  @override
  String get wizardStepIncomeSubtitle =>
      'Escolhe o dia em que recebes: a app começa a contar cada mês a partir daí.';

  @override
  String get wizardMainIncomeSource => 'Principal fonte de rendimento';

  @override
  String get wizardEstimatedIncome => 'Rendimento mensal estimado';

  @override
  String wizardPaydayHelper(int day) {
    return 'O teu ciclo financeiro começa no dia $day de cada mês.';
  }

  @override
  String get wizardCurrency => 'Moeda';

  @override
  String get wizardStepSpendingTitle => 'Em que gastas mais?';

  @override
  String get wizardStepSpendingSubtitle =>
      'Escolhe as tuas categorias de despesa mais frequentes: podes alterá-las a qualquer momento.';

  @override
  String get wizardFinish => 'Entrar no Diamond-Aevum';

  @override
  String get incomeSourceSalary => 'Salário';

  @override
  String get incomeSourceFreelance => 'Trabalho independente';

  @override
  String get incomeSourceBusiness => 'Negócio';

  @override
  String get incomeSourcePension => 'Pensão';

  @override
  String get incomeSourceOther => 'Outro';

  @override
  String homeGreeting(String name) {
    return 'Olá, $name';
  }

  @override
  String get homeCycleNet => 'Disponível';

  @override
  String get homeVsLastMonth => 'face ao mês passado';

  @override
  String get homeNextPaydayLabel => 'Próximo salário';

  @override
  String commonDaysShort(int days) {
    return '$days d';
  }

  @override
  String get homeQuickAddEvent => 'Evento';

  @override
  String get homeTodayAgenda => 'Agenda de hoje';

  @override
  String get homeNoEventsToday => 'Sem eventos marcados para hoje.';

  @override
  String get homeRecentCategories => 'Últimas categorias usadas';

  @override
  String homeCategoryUsage(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimentos',
      one: '1 movimento',
    );
    return '$_temp0 · $date';
  }

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeNoMovements =>
      'Adiciona a tua primeira receita ou despesa para começar.';

  @override
  String get financeTitle => 'Finanças';

  @override
  String get financeViewTitle => 'Vista de Finanças';

  @override
  String get financeViewColumns => 'Colunas';

  @override
  String get financeViewColumnsSub => 'Receitas e despesas comparadas';

  @override
  String get financeViewTrend => 'Evolução';

  @override
  String get financeViewTrendSub => 'O que te resta, dia a dia';

  @override
  String get financeViewDays => 'Dias';

  @override
  String get financeViewDaysSub => 'Os dias em que gastas mais';

  @override
  String get financeViewCompact => 'Essencial';

  @override
  String get financeViewCompactSub => 'Sem gráfico, direto aos movimentos';

  @override
  String get financeTrendLeft => 'Restam-te';

  @override
  String get financeTrendToday => 'Hoje';

  @override
  String get financeDaysTitle => 'Despesas dia a dia';

  @override
  String get financeDaysLess => 'Menos';

  @override
  String get financeDaysMore => 'Mais despesas';

  @override
  String financeTrendPayday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias para o próximo salário',
      one: '1 dia para o próximo salário',
    );
    return '$_temp0';
  }

  @override
  String get financeCycleLabel => 'Ciclo de salário';

  @override
  String get financeChartTitle => 'Receitas e despesas por período';

  @override
  String get financeTransactionsTitle => 'Movimentos do ciclo';

  @override
  String get financeAddTransaction => 'Novo movimento';

  @override
  String get financeEditTransaction => 'Editar movimento';

  @override
  String get financeNoteHint => 'ex. compras, renda, salário...';

  @override
  String get financeAllFilter => 'Todos';

  @override
  String get budgetTitle => 'Gráfico';

  @override
  String get budgetTabBoth => 'Ambos';

  @override
  String get budgetTabExpenses => 'Despesas';

  @override
  String get budgetTabIncome => 'Receitas';

  @override
  String get budgetDetailExpenses => 'Detalhe das despesas';

  @override
  String get budgetDetailIncome => 'Detalhe das receitas';

  @override
  String get budgetTotalIncome => 'Total de receitas';

  @override
  String get budgetTotalExpenses => 'Total de despesas';

  @override
  String get budgetSavingsRate => 'Poupança';

  @override
  String get budgetManageCategories => 'Gerir categorias';

  @override
  String get budgetAddCategory => 'Nova categoria';

  @override
  String get budgetEditCategory => 'Editar categoria';

  @override
  String get budgetCategoryName => 'Nome da categoria';

  @override
  String get budgetCategoryColor => 'Cor';

  @override
  String get budgetCategoryIcon => 'Ícone';

  @override
  String get budgetNoExpensesCycle => 'Nenhuma despesa registada neste ciclo.';

  @override
  String get budgetNoIncomeCycle => 'Nenhuma receita registada neste ciclo.';

  @override
  String get budgetPageTitle => 'Orçamento';

  @override
  String get budgetPeriodCycle => 'Ciclo de salário';

  @override
  String get budgetPeriodMonth => 'Mês';

  @override
  String get budgetOverallTitle => 'Visão geral do orçamento';

  @override
  String get budgetEmptyHint =>
      'Toca numa categoria abaixo para definir o limite de despesa que queres respeitar.';

  @override
  String budgetRemainingLabel(String amount) {
    return 'Restam $amount';
  }

  @override
  String budgetExceededLabel(String amount) {
    return 'Orçamento excedido em $amount';
  }

  @override
  String get budgetCategoriesHeader => 'Limites por categoria';

  @override
  String get budgetLimitAmountLabel => 'Limite de despesa';

  @override
  String get budgetRemoveLimit => 'Remover limite';

  @override
  String get budgetNoLimitSet => 'Sem limite';

  @override
  String get budgetTapToSetLimit => 'Toca para definir um orçamento';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get calendarViewYear => 'Ano';

  @override
  String get calendarAddEvent => 'Novo evento';

  @override
  String get calendarEditEvent => 'Editar evento';

  @override
  String get calendarEventTitle => 'Título';

  @override
  String get calendarEventTitleHint => 'ex. pagar a renda, ginásio...';

  @override
  String get calendarEventTime => 'Hora';

  @override
  String get calendarPaydayMarker => 'Dia do salário';

  @override
  String get calendarEventsForDay => 'Eventos neste dia';

  @override
  String get calendarMovementsForDay => 'Movimentos neste dia';

  @override
  String get calendarNoEventsDay => 'Sem eventos nesta data.';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get settingsSectionProfile => 'Perfil';

  @override
  String get settingsSectionFinance => 'Ciclo e finanças';

  @override
  String get settingsSectionAppearance => 'Aspeto';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsSectionPermissions => 'Permissões';

  @override
  String get settingsSectionAdvanced => 'Avançadas';

  @override
  String get settingsSectionInfo => 'Informações';

  @override
  String get settingsCameraRow => 'Câmara';

  @override
  String get settingsGalleryRow => 'Galeria';

  @override
  String get settingsAuthorRow => 'Autor';

  @override
  String get settingsLicenseRow => 'Licença';

  @override
  String get settingsSectionDebug => 'Ferramentas de teste (Debug)';

  @override
  String get settingsEditProfile => 'Editar perfil';

  @override
  String get settingsPaydayRow => 'Dia do salário';

  @override
  String get financeChooseCategory => 'Escolhe uma categoria';

  @override
  String get financeShowMore => 'Mostrar mais';

  @override
  String financeSavedInPeriod(String range) {
    return 'Guardado no período $range';
  }

  @override
  String settingsPaydayValue(int day) {
    return 'Dia $day de cada mês';
  }

  @override
  String get settingsEstimatedIncomeRow => 'Rendimento mensal estimado';

  @override
  String get settingsCurrencyRow => 'Moeda';

  @override
  String get settingsCategoriesRow => 'Gerir categorias';

  @override
  String get settingsThemeMode => 'Luminosidade';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsLanguageRow => 'Idioma da app';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsDebugEnabledToast => 'Modo Debug ativado';

  @override
  String get settingsDebugDisabledToast => 'Modo Debug desativado';

  @override
  String get settingsDebugSeedData => 'Carregar dados de teste';

  @override
  String get settingsDebugSeedDataSub =>
      'Adiciona receitas, despesas e eventos de exemplo ao ciclo ativo';

  @override
  String get settingsDebugSeedDone =>
      'Dados de teste adicionados ao ciclo ativo';

  @override
  String get settingsDebugClearData => 'Limpar movimentos e calendário';

  @override
  String get settingsDebugClearDataSub =>
      'Remove todos os movimentos e eventos guardados';

  @override
  String get settingsDebugClearDone => 'Movimentos e eventos eliminados';

  @override
  String get settingsDebugResetCategories => 'Repor categorias predefinidas';

  @override
  String get settingsDebugResetCategoriesSub =>
      'Repõe as 12 categorias de receitas e as 12 de despesas';

  @override
  String get settingsDebugResetCategoriesDone =>
      'Categorias predefinidas repostas';

  @override
  String get settingsRestartWizard => 'Repetir a configuração inicial';

  @override
  String get settingsRestartWizardSub =>
      'Volta a configurar perfil, dia do salário e preferências';

  @override
  String get settingsSectionDataSync => 'Sincronização de dados';

  @override
  String get settingsSearchHint => 'Procurar nas definições...';

  @override
  String settingsSearchEmpty(String query) {
    return 'Nenhuma definição encontrada para «$query»';
  }

  @override
  String get settingsProServerRow => 'Conta e servidor pessoal';

  @override
  String get settingsProServerRowSub =>
      'Liga o teu servidor para sincronização e cópias de segurança';

  @override
  String get settingsProServerSubtitle =>
      'Liga a tua conta a um servidor pessoal para sincronizar dados e cópias de segurança entre os teus dispositivos.';

  @override
  String get settingsProServerUrlLabel => 'Endereço do servidor';

  @override
  String get settingsProServerTokenLabel => 'Conta / Token';

  @override
  String get settingsProAiRow => 'Leitores de recibos';

  @override
  String get settingsProAiRowSub =>
      'Quem lê os teus recibos: o telemóvel ou uma IA';

  @override
  String get settingsProAiEyebrow => 'LEITURA DE RECIBOS COM IA';

  @override
  String get settingsProAiSheetTitle => 'Leitores de recibos';

  @override
  String get settingsProAiSubtitle =>
      'Fotografas o recibo e a app escreve sozinha o valor, a data e a loja. Escolhe quem o lê: podes ativar mais do que um.';

  @override
  String get settingsProUnavailableNotice =>
      'Esta função PRO ainda não está ativa: chegará numa próxima atualização.';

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
    return 'Como obter a tua chave API $provider';
  }

  @override
  String get aiKeyGuideGemini =>
      'A chave API é um código pessoal: permite à app usar o Gemini com a tua conta. Abre o Google AI Studio, entra com o Google, carrega em «Create API key», copia o código e cola-o aqui.';

  @override
  String get aiKeyGuideClaude =>
      'A chave API é um código pessoal: permite à app usar o Claude com a tua conta. Abre a Consola do Claude, vai a API Keys, cria uma chave e cola-a aqui. É pago: precisas de crédito e cada recibo custa alguma coisa.';

  @override
  String get aiKeyGuideChatGpt =>
      'A chave API é um código pessoal: permite à app usar o ChatGPT com a tua conta. Abre OpenAI Platform, vai a API Keys, cria uma chave e cola-a aqui. É pago: precisas de crédito e cada recibo custa alguma coisa. A assinatura do ChatGPT não inclui a API.';

  @override
  String get aiGeminiConsentTitle => 'Termos e privacidade';

  @override
  String get aiGeminiConsentDataHeading => 'Os dados saem do teu dispositivo';

  @override
  String get aiGeminiConsentDataBody =>
      '• Quando digitalizas um recibo, a foto sai do teu telemóvel e é enviada diretamente por HTTPS para a API do Google Gemini com a tua chave API pessoal.\n• A app não usa servidores intermédios: os dados extraídos e a tua chave ficam guardados apenas no teu dispositivo.\n• Antes da foto, tapa dados sensíveis desnecessários (por ex. os números do cartão).';

  @override
  String get aiGeminiConsentTrainingBody =>
      '• Espaço Económico Europeu, Suíça e Reino Unido: segundo os termos da Google, as fotos e os dados enviados não são usados para melhorar os seus produtos.\n• Outros países: com a quota gratuita, a Google pode usar fotos e dados para melhorar os seus produtos e modelos de IA, e pessoas podem lê-los.\n• Os limites e eventuais custos dependem da tua conta Google.';

  @override
  String get aiGeminiConsentAcceptButton => 'Aceitar e continuar';

  @override
  String get aiRemoveKeyAction => 'Remover chave API';

  @override
  String aiKeySavedToast(String provider) {
    return 'Chave API $provider guardada';
  }

  @override
  String aiKeyRemovedToast(String provider) {
    return 'Chave API $provider removida';
  }

  @override
  String get receiptScanButton => 'Digitalizar recibo';

  @override
  String get receiptScanButtonSub =>
      'Lê o valor, a data e a loja a partir da câmara ou da galeria';

  @override
  String get receiptScanAnalyzing => 'A analisar o recibo...';

  @override
  String get receiptScanAnalyzingSub =>
      'Se saíres da app, avisamos-te com uma notificação';

  @override
  String get receiptScanConfirmHint =>
      'Dados lidos do recibo: verifica os campos e toca em Guardar.';

  @override
  String get receiptScanMissingAmountHint =>
      'Não foi possível ler o total com certeza: introduz o valor ou tira uma foto mais nítida.';

  @override
  String receiptScanErrorInvalidKey(String provider) {
    return '$provider recusou a chave API. Verifica-a em Definições → Avançadas.';
  }

  @override
  String receiptScanErrorQuota(String provider) {
    return 'Limite de pedidos de $provider atingido. Tenta mais tarde.';
  }

  @override
  String receiptScanErrorNetwork(String provider) {
    return '$provider não responde: verifica a ligação e tenta daqui a pouco.';
  }

  @override
  String get receiptScanErrorGeneric =>
      'Não foi possível ler o recibo. Tenta com uma foto mais nítida.';

  @override
  String get receiptScanNotifTitle => 'Leitura do recibo concluída';

  @override
  String get receiptScanNotifReadyFallback => 'Abre a app para confirmar';

  @override
  String get receiptScanNotifError =>
      'Não foi possível ler o recibo. Abre a app para tentar de novo.';

  @override
  String get settingsOcrRowTitle => 'OCR no dispositivo';

  @override
  String get settingsOcrRowSubAndroid =>
      'O telemóvel lê o recibo sozinho. É grátis e a foto fica aqui.';

  @override
  String get settingsOcrRowSubIos =>
      'O telemóvel lê o recibo sozinho. É grátis e a foto fica aqui.';

  @override
  String get settingsOcrEnhanceTitle => 'Melhorar a legibilidade da imagem';

  @override
  String get settingsOcrEnhanceSub =>
      'Endireita e clareia a foto, para se ler melhor';

  @override
  String get settingsReceiptEngineTitle => 'Leitor predefinido';

  @override
  String get receiptScanButtonSubOcr =>
      'Tira uma foto: o telemóvel escreve o valor, a data e a loja';

  @override
  String get receiptScanAnalyzingOcr => 'A ler o recibo com OCR...';

  @override
  String get receiptScanAnalyzingOcrSub =>
      'O telemóvel trata disso: a foto fica aqui';

  @override
  String get receiptScanErrorOcrEmpty =>
      'Nenhum texto legível encontrado. Tenta uma foto mais nítida e bem iluminada.';

  @override
  String get settingsSectionCalendar => 'Calendário';

  @override
  String get settingsCalendarSyncRow => 'Calendários do dispositivo';

  @override
  String get settingsCalendarSyncRowSub =>
      'Vê aqui também os eventos do Google, iCloud e Outlook';

  @override
  String get settingsCalendarSyncBadge => 'Em breve';

  @override
  String get settingsCalendarSyncSubtitle =>
      'Vê na app os eventos que já tens no telemóvel. Os que crias aqui também aparecem no teu calendário.';

  @override
  String get calendarSyncNativeExplain =>
      'Dás permissão uma só vez: não precisas de voltar a entrar nas tuas contas e funciona também sem Internet.';

  @override
  String get calendarSyncGrantButton => 'Ligar calendários';

  @override
  String get calendarSyncConnectedToast => 'Calendários do dispositivo ligados';

  @override
  String calendarSyncRefreshedToast(int count) {
    return '$count eventos sincronizados do dispositivo';
  }

  @override
  String get calendarSyncToggleTitle => 'Sincronizar calendários';

  @override
  String get calendarSyncToggleSub =>
      'Mostra os eventos do dispositivo no Calendário e no Início';

  @override
  String get calendarSyncVisibleHeading => 'CALENDÁRIOS VISÍVEIS';

  @override
  String get calendarSyncRefreshAction => 'Atualizar';

  @override
  String get calendarSyncNoCalendarsFound =>
      'Nenhum calendário encontrado neste dispositivo. Adiciona primeiro uma conta Google, iCloud ou Outlook nas definições do sistema.';

  @override
  String get calendarSyncDefaultWriteHeading => 'GUARDAR NOVOS EVENTOS EM';

  @override
  String get settingsNotificationsRow => 'Notificações';

  @override
  String get settingsNotificationsOn => 'Ativado';

  @override
  String get settingsNotificationsOff => 'Desativado';

  @override
  String get notificationsEyebrow => 'Notificações';

  @override
  String get notificationsTitle => 'Acompanha o teu ciclo';

  @override
  String get notificationsSubtitle =>
      'Um aviso no dia do salário e quando um recibo está pronto. Mais nada.';

  @override
  String get notificationsBenefitPayday =>
      'Aviso no dia do salário, quando começa um novo ciclo';

  @override
  String get notificationsAllowButton => 'Ativar notificações';

  @override
  String get notificationsDisableButton => 'Desativar notificações';

  @override
  String get notificationsActiveBadge => 'Notificações ativadas';

  @override
  String get notificationsLaterButton => 'Agora não';

  @override
  String get notificationsDontAskAgainButton => 'Não perguntar mais';

  @override
  String get permissionDisableInApp => 'Desativar permissão';

  @override
  String get permissionOpenSystemSettings => 'Abrir definições do dispositivo';

  @override
  String get settingsUpdatesSection => 'Atualizações';

  @override
  String get settingsUpdatesRow => 'Atualizações da app';

  @override
  String get settingsUpdatesRowSub => 'Procura novas versões para Android';

  @override
  String get settingsUpdatesChannel => 'Canal estável';

  @override
  String settingsUpdatesFound(String version, int build) {
    return 'Nova versão disponível: v$version (build $build)';
  }

  @override
  String get settingsUpdatesCheckError =>
      'De momento não é possível procurar atualizações';

  @override
  String get wizardStepPasscodeTitle => 'Protege com um código';

  @override
  String get wizardStepPasscodeSubtitle =>
      'Define já um código de 4 ou 6 dígitos ou avança e configura-o mais tarde em Segurança.';

  @override
  String get wizardStepAiTitle => 'Digitaliza os teus recibos';

  @override
  String get wizardStepAiSubtitle =>
      'Tira uma foto ao recibo e a despesa preenche-se sozinha.';

  @override
  String get wizardAiSlide1Title => 'Uma foto e já está';

  @override
  String get wizardAiSlide1Body =>
      'Fotografa um recibo ou escolhe um da galeria: total, data, hora e loja preenchem-se sozinhos.';

  @override
  String get wizardAiSlide2Title =>
      'Queres mais precisão? Usa a inteligência artificial';

  @override
  String get wizardAiSlide2Body =>
      'Um serviço como o Gemini, o Claude ou o ChatGPT pode ler o recibo em vez do telemóvel. Precisas de uma chave API: um código pessoal que crias no site deles e colas aqui.';

  @override
  String get wizardAiSlide3Title => 'Controlo total e confirmação rápida';

  @override
  String get wizardAiSlide3Body =>
      'Confirmas sempre os dados antes de guardar. Podes mudar de serviço ou desligá-lo quando quiseres em Definições → Avançadas.';

  @override
  String get wizardReceiptsEyebrow => 'RECIBOS';

  @override
  String get wizardOcrSlideTitle => 'Tudo no telemóvel, sem chaves';

  @override
  String get wizardOcrSlideBody =>
      'O telemóvel reconhece o texto impresso no recibo e encontra o total, a data e a loja. A foto não é enviada a ninguém.';

  @override
  String get ocrIntroTitle => 'Como funciona o OCR';

  @override
  String get ocrIntroBody =>
      'OCR significa reconhecimento ótico de caracteres: o telemóvel transforma o texto de uma foto em palavras e números que a app pode usar.';

  @override
  String get ocrIntroStep1 =>
      'Tiras uma foto ao recibo ou escolhes uma da galeria.';

  @override
  String get ocrIntroStep2 =>
      'O telemóvel lê o texto e a app procura o total, a data e a loja.';

  @override
  String get ocrIntroStep3 => 'Verificas os dados e guardas a despesa.';

  @override
  String get ocrIntroNote =>
      'É grátis e a foto é lida no telemóvel. Com recibos desbotados ou amarrotados pode enganar-se: nesses casos a IA costuma ser mais precisa.';

  @override
  String get ocrIntroActivate => 'Ativar OCR';

  @override
  String get ocrIntroEnabled => 'OCR ativado';

  @override
  String get ocrIntroDeactivate => 'Desativar OCR';

  @override
  String get wizardProvidersActive => 'Leitores ativos';

  @override
  String get wizardOcrRowSub => 'O telemóvel trata disso, grátis';

  @override
  String get securityNotifDetailsRow => 'Mostrar o conteúdo das notificações';

  @override
  String get securityNotifDetailsSub =>
      'Se desativado, o valor e a loja não aparecem nas notificações';

  @override
  String get securitySectionTitle => 'Segurança';

  @override
  String get securityPasscodeRow => 'Bloqueio com código';

  @override
  String get securityPasscodeActive => 'Código ativado';

  @override
  String get securityPasscodeNotSet => 'Nenhum código definido';

  @override
  String get securitySetPasscode => 'Definir código';

  @override
  String get securityChangePasscode => 'Alterar código';

  @override
  String get securityRemovePasscode => 'Remover código';

  @override
  String securityCreatePinDynamic(int digits) {
    return 'Cria um código de $digits dígitos';
  }

  @override
  String securityPinDigitsOption(int digits) {
    return '$digits dígitos';
  }

  @override
  String get securityVerifyCurrentPinTitle => 'Introduz o código atual';

  @override
  String get securityVerifyToRemoveTitle => 'Introduz o código para o remover';

  @override
  String get securityTimeoutRow => 'Pedir código';

  @override
  String get securityTimeoutImmediate => 'Imediatamente';

  @override
  String get securityTimeout1Min => 'Após 1 minuto';

  @override
  String securityTimeoutMinutes(int minutes) {
    return 'Após $minutes minutos';
  }

  @override
  String get securityConfirmPinTitle => 'Confirma o código';

  @override
  String get securityEnterPinTitle => 'Introduz o código';

  @override
  String get securityPinWrong => 'Código incorreto, tenta de novo';

  @override
  String get securityPinMismatch => 'Os códigos não coincidem';

  @override
  String get securityPasscodeSavedToast => 'Código guardado';

  @override
  String get securityPasscodeRemovedToast => 'Código removido';

  @override
  String get securityBiometricLabel => 'Desbloqueio biométrico';

  @override
  String get securityFingerprintLabel => 'Impressão digital';

  @override
  String get securityBiometricNotEnrolledToast =>
      'Regista primeiro uma impressão digital ou um rosto nas definições do dispositivo';

  @override
  String get securityBiometricSub =>
      'Desbloqueia rapidamente a app com o rosto ou a impressão digital';

  @override
  String get securityBiometricReason =>
      'Autentica-te para desbloquear o Diamond-Aevum';

  @override
  String get securityShakeToHideRow => 'Agitar para ocultar valores';

  @override
  String get securityShakeToHideSub =>
      'Alguém a olhar? Agita o telemóvel e os valores desaparecem. Agita outra vez para os ver.';

  @override
  String get securityHideAmountsRow => 'Ocultar valores';

  @override
  String get securityHideAmountsSub => 'Em vez dos números vês pontos';

  @override
  String get exportRowTitle => 'Exportar dados';

  @override
  String get exportRowSub =>
      'Guarda uma cópia dos movimentos, para abrir no Excel';

  @override
  String get importRowTitle => 'Importar dados';

  @override
  String get importRowSub =>
      'Traz os movimentos de outra app, do banco ou do Excel';

  @override
  String get exportSheetTitle => 'Exportar movimentos';

  @override
  String get exportFormatLabel => 'Formato do ficheiro';

  @override
  String get exportPeriodLabel => 'Período a exportar';

  @override
  String get exportRange30 => 'Últimos 30 dias';

  @override
  String get exportRange60 => 'Últimos 60 dias';

  @override
  String get exportRange365 => 'Últimos 365 dias';

  @override
  String get exportRangeAll => 'Tudo';

  @override
  String get exportRangeCustom => 'Personalizado';

  @override
  String get exportDateFrom => 'De';

  @override
  String get exportDateTo => 'Até';

  @override
  String exportCountPreview(int count) {
    return '$count movimentos selecionados para exportar';
  }

  @override
  String get exportActionButton => 'Exportar ficheiro';

  @override
  String get exportNoTransactions => 'Sem movimentos no período escolhido.';

  @override
  String exportSuccessMessage(int count) {
    return '$count movimentos exportados';
  }

  @override
  String importSuccessMessage(int count) {
    return '$count movimentos importados';
  }

  @override
  String get avatarPickerTitle => 'Foto de perfil';

  @override
  String get avatarChangePhoto => 'Mudar foto de perfil';

  @override
  String get avatarChooseGallery => 'Galeria';

  @override
  String get avatarTakePhoto => 'Tirar foto';

  @override
  String get avatarCameraErrorToast =>
      'Não é possível abrir a câmara neste dispositivo';

  @override
  String get debugLogsTitle => 'Registos do sistema';

  @override
  String get debugLogsSub => 'Vê e exporta os registos guardados localmente';

  @override
  String get debugLogsExportAction => 'Exportar';

  @override
  String get debugLogsClearAction => 'Limpar registos';

  @override
  String get debugLogsExportedToast => 'Ficheiro de registos exportado';

  @override
  String get debugLogsClearedToast => 'Registos eliminados';

  @override
  String get debugLogsEmpty => 'Nenhum registo para o filtro escolhido';

  @override
  String get debugDistributionTitle => 'Canal Android (ANDROID_DISTRIBUTION)';

  @override
  String get debugDistributionSub =>
      'Simula o APK independente ou a versão Google Play';

  @override
  String get debugPlayIntro => 'Ver a animação de abertura';

  @override
  String get debugPlayIntroSub =>
      'Repete a animação do primeiro arranque sem tocar nos teus dados';

  @override
  String get debugTestUpdatePrompt => 'Testar aviso de atualização';

  @override
  String get debugTestUpdatePromptSub =>
      'Pré-visualização do aviso para a plataforma e o canal ativos';

  @override
  String get updatePromptTitle => 'Atualização disponível';

  @override
  String get updatePromptIosBody =>
      'Está disponível uma nova versão do Diamond-Aevum. Atualiza a app para teres as últimas funções e melhorias.';

  @override
  String get updatePromptPlayStoreBody =>
      'Está disponível no Google Play uma nova versão do Diamond-Aevum. Atualiza a app na loja.';

  @override
  String get updatePromptStandaloneBody =>
      'Está disponível uma nova versão. Podes descarregá-la e instalá-la diretamente na app.';

  @override
  String get updateStandaloneDownloadAction => 'Descarregar e atualizar';

  @override
  String get updateInstallNowAction => 'Instalar atualização';

  @override
  String get updateStandaloneReadyBody =>
      'APK descarregado: pronto a instalar.';

  @override
  String get updateChangelogTitle => 'Novidades';

  @override
  String get updateDownloadFailed =>
      'A transferência falhou. Tenta mais tarde.';

  @override
  String get updateInstallPermissionToast =>
      'Permite instalações desta fonte e toca novamente em Instalar.';

  @override
  String get permissionCameraGrantedToast => 'Acesso à câmara ativado';

  @override
  String get permissionCameraDeniedToast => 'Acesso à câmara recusado';

  @override
  String get permissionGalleryGrantedToast => 'Acesso às fotos ativado';

  @override
  String get permissionGalleryDeniedToast => 'Acesso às fotos recusado';

  @override
  String get avatarResetDefault => 'Predefinido';

  @override
  String get avatarTabMesh => 'Gradientes';

  @override
  String get avatarTabPalettes => 'Paletas de cores';

  @override
  String get avatarCropSquareTitle => 'Recorte quadrado 1:1';

  @override
  String get avatarCropSquareHint =>
      'Aproxima ou arrasta dentro do quadrado: no perfil a foto aparece redonda.';

  @override
  String get settingsThemesLightGroup => 'Temas claros';

  @override
  String get settingsThemesDarkGroup => 'Temas escuros';

  @override
  String get settingsThemesShowMore => 'Mostrar mais';

  @override
  String get settingsThemesShowLess => 'Mostrar menos';

  @override
  String get themeClassicWhite => 'Branco clássico';

  @override
  String get themeClassicDark => 'Escuro clássico';

  @override
  String get themeLightPorcelain => 'Porcelana';

  @override
  String get themeLightGlacier => 'Glaciar';

  @override
  String get themeLightCashmere => 'Caxemira';

  @override
  String get themeLightRoseQuartz => 'Quartzo rosa';

  @override
  String get themeLightBotanical => 'Botânico';

  @override
  String get themeLightBordeaux => 'Marfim rubi';

  @override
  String get themeLightPeachAqua => 'Pêssego e salva';

  @override
  String get themeLightSkyCream => 'Céu creme';

  @override
  String get themeDarkObsidian => 'Ardósia âmbar';

  @override
  String get themeDarkNightfall => 'Meia-noite';

  @override
  String get themeDarkPinewood => 'Pinhal';

  @override
  String get themeDarkVelvetPlum => 'Rubi noturno';

  @override
  String get themeDarkTwilight => 'Lavanda';

  @override
  String get themeDarkMochaGold => 'Champanhe';

  @override
  String get themeDarkCobalt => 'Cobalto';

  @override
  String get themeDarkEmerald => 'Esmeralda';

  @override
  String get settingsUpdatesAutoCheck => 'Verificação automática';

  @override
  String get settingsUpdatesAutoCheckSub =>
      'Ao abrir a app, ela diz-te se há uma versão nova';

  @override
  String get settingsUpdatesCheckNow => 'Procurar atualizações';

  @override
  String get settingsUpdatesUpToDate => 'O Diamond-Aevum está atualizado';

  @override
  String get catIncSalary => 'Salário';

  @override
  String get catIncGifts => 'Prendas';

  @override
  String get catIncOtherIncome => 'Outras receitas';

  @override
  String get catIncLoan => 'Empréstimo';

  @override
  String get catIncParentalLeave => 'Licença parental';

  @override
  String get catIncInsurance => 'Indemnização do seguro';

  @override
  String get catIncRefunds => 'Reembolsos';

  @override
  String get catIncSales => 'Vendas';

  @override
  String get catIncInvestments => 'Investimentos';

  @override
  String get catIncBonus => 'Bónus';

  @override
  String get catIncRent => 'Renda recebida';

  @override
  String get catIncOther => 'Outros';

  @override
  String get catExpGroceries => 'Alimentação';

  @override
  String get catExpHome => 'Casa';

  @override
  String get catExpLeisure => 'Lazer';

  @override
  String get catExpHealth => 'Saúde';

  @override
  String get catExpShopping => 'Compras';

  @override
  String get catExpTransport => 'Transportes';

  @override
  String get catExpStudy => 'Estudos';

  @override
  String get catExpGifts => 'Prendas';

  @override
  String get catExpBeauty => 'Beleza';

  @override
  String get catExpWork => 'Trabalho';

  @override
  String get catExpOther => 'Outros';

  @override
  String get catExpFuel => 'Combustível';

  @override
  String get settingsSectionPrivacy => 'Privacidade';

  @override
  String get settingsSectionFeedback => 'Feedback';

  @override
  String get privacyRowTitle => 'Política de privacidade';

  @override
  String get privacyRowSub => 'Que dados a app usa e para onde vão';

  @override
  String get legalNotesRowTitle => 'Notas legais';

  @override
  String get legalNotesRowSub =>
      'Dinheiro, recibos e marcas: o que deves saber';

  @override
  String get legalUpdated => 'Última atualização: 1 de janeiro de 2027';

  @override
  String get legalStorageTitle => 'Os teus dados ficam no dispositivo';

  @override
  String get legalStorageBody =>
      'Perfil, movimentos, orçamentos, categorias, eventos e preferências são guardados apenas neste dispositivo. O programador não tem servidores que os recebam, não os pode ver e não os recolhe. O teu código (em forma de hash) e as tuas chaves API ficam no armazenamento seguro do sistema.';

  @override
  String get legalNetworkTitle => 'Quando a app se liga à Internet';

  @override
  String get legalNetworkBody =>
      '• Atualizações: a app lê um ficheiro de versão no GitHub e, se quiseres, descarrega de lá a atualização. O GitHub recebe dados técnicos como o teu endereço IP.\n• Leitura com Gemini, Claude ou ChatGPT, só se a ativares: a foto do recibo é enviada à Google, à Anthropic ou à OpenAI com a tua chave API.\n• Modelo local, só se o ativares: a foto é enviada para o endereço que indicaste.\n• OCR no dispositivo Android: foto e texto são processados no telemóvel, mas o componente ML Kit da Google envia-lhe dados técnicos de utilização e desempenho. No iPhone, o reconhecimento usa o Apple Vision no dispositivo.\n• Utilizadores ativos, só se aceitares: uma vez por dia a app comunica ao site do programador que foi aberta e, da primeira vez, que é uma instalação nova. Não envia identificadores nem conteúdos teus: o site guarda apenas o número total de aberturas de cada dia. Como em qualquer ligação, a Cloudflare, que aloja o site, recebe o endereço IP; o programador não o guarda.\n• Feedback, só quando carregas em Enviar: o mesmo site recebe a mensagem, o email se o escreveres, o idioma, a versão da app e o sistema.';

  @override
  String get legalPermissionsTitle => 'Permissões';

  @override
  String get legalPermissionsBody =>
      'Câmara, fotos, calendário, notificações e biometria são opcionais e usados apenas nas funções respetivas. A app nunca recebe os dados da tua impressão digital ou do teu rosto. Podes retirar as permissões a qualquer momento nas definições do sistema.';

  @override
  String get legalRightsTitle => 'Tu controlas os teus dados';

  @override
  String get legalRightsBody =>
      'Podes editar os teus dados na app, exportar os movimentos em CSV ou Excel e eliminar tudo em Definições → Zona de perigo → Eliminar todos os dados. Aos dados tratados pela Google, Anthropic, OpenAI ou GitHub aplicam-se as respetivas políticas.';

  @override
  String get legalFinanceTitle => 'Sem aconselhamento financeiro';

  @override
  String get legalFinanceBody =>
      'O Diamond-Aevum é uma ferramenta de registo pessoal. Não dá aconselhamento financeiro, fiscal, contabilístico ou de investimento, não se liga a contas bancárias e não movimenta dinheiro.';

  @override
  String get legalReceiptsTitle => 'Recibos e leitura automática';

  @override
  String get legalReceiptsBody =>
      'Os valores lidos por IA ou OCR podem estar errados: verifica-os sempre antes de guardar. A digitalização não substitui o documento original: guarda-o quando precisares dele para garantias, deduções ou obrigações fiscais.';

  @override
  String get legalTrademarksTitle => 'Marcas';

  @override
  String get legalTrademarksBody =>
      'Google, Gemini, Claude, ChatGPT, Apple e os outros nomes e logótipos pertencem aos respetivos proprietários. O Diamond-Aevum é um projeto independente, não afiliado nem aprovado por eles.';

  @override
  String get legalContactTitle => 'Contacto';

  @override
  String get legalContactBody =>
      'Para dúvidas, usa Enviar feedback em Definições → Feedback: a mensagem chega em privado ao programador. Também podes abrir uma questão no GitHub, mas aí é pública: não incluas dados pessoais.\nEmail: app@stefanopislaru.com';

  @override
  String get legalContactLink => 'Abrir o projeto no GitHub';

  @override
  String get licensesRowTitle => 'Licenças de código aberto';

  @override
  String get licensesRowSub => 'Tipo de letra Inter, Flutter e bibliotecas';

  @override
  String get settingsSectionDanger => 'Zona de perigo';

  @override
  String get eraseRowTitle => 'Eliminar todos os dados';

  @override
  String get eraseRowSub => 'Apaga tudo e começa do zero';

  @override
  String get eraseConfirmTitle => 'Eliminar todos os dados?';

  @override
  String get eraseConfirmBody =>
      'Perfil, movimentos, orçamentos, categorias, eventos da app, foto, código, chaves API, preferências e registos serão eliminados deste dispositivo.\n\nOs ficheiros exportados e os eventos nos calendários do telemóvel ficam. Se quiseres uma cópia, exporta primeiro os teus dados.';

  @override
  String get eraseVerifyTitle => 'Introduz o código para eliminar os dados';

  @override
  String get eraseFinalTitle => 'Esta ação é irreversível';

  @override
  String get eraseFinalBody =>
      'Não será possível recuperar os dados. Queres eliminá-los definitivamente?';

  @override
  String get eraseFinalAction => 'Eliminar tudo';

  @override
  String get currencyCommonHeading => 'MAIS COMUNS';

  @override
  String get currencyAllHeading => 'TODAS AS MOEDAS';

  @override
  String get currencySearchHint => 'Procurar moeda ou país';

  @override
  String get currencySearchEmpty => 'Nenhuma moeda encontrada.';

  @override
  String get currencyNoConversionNote =>
      'Os valores já guardados não são convertidos.';

  @override
  String get calendarTypeEvent => 'Evento';

  @override
  String get calendarTypeChecklist => 'Lista';

  @override
  String get calendarTypeEventSub =>
      'Guardado no calendário do telemóvel, com aviso.';

  @override
  String get calendarTypeChecklistSub =>
      'Fica só nesta app e pode ser assinalada. Não envia avisos.';

  @override
  String get calendarReminderRow => 'Aviso';

  @override
  String get calendarReminderNone => 'Nenhum';

  @override
  String get calendarReminderAtTime => 'À hora do evento';

  @override
  String calendarReminderMinutesBefore(int count) {
    return '$count min antes';
  }

  @override
  String get calendarReminderHourBefore => '1 hora antes';

  @override
  String get calendarReminderDayBefore => '1 dia antes';

  @override
  String get calendarReminderDayBeforeAt9 => 'Na véspera, às 9:00';

  @override
  String calendarEventSavedToast(String name) {
    return 'Guardado no calendário $name';
  }

  @override
  String get calendarErrorPermission =>
      'Para guardar o evento no telemóvel é preciso acesso ao calendário. Permite-o ou escolhe Lista.';

  @override
  String get calendarErrorSave =>
      'O calendário do telemóvel não aceitou a alteração. Tenta de novo ou faz a alteração na app de calendário.';

  @override
  String get betaDialogTitle => 'Versão beta';

  @override
  String get betaDialogBody =>
      'O Diamond-Aevum ainda está em desenvolvimento: algumas coisas podem mudar ou não funcionar na perfeição. Por segurança, exporta de vez em quando os teus dados nas Definições.';

  @override
  String get aiKeyCheckingTitle => 'A testar a chave…';

  @override
  String aiKeyCheckingBody(String provider) {
    return 'Envio um pequeno pedido de teste a $provider.';
  }

  @override
  String get aiKeyWorkingTitle => 'A chave funciona';

  @override
  String aiKeyWorkingBody(String provider) {
    return '$provider respondeu. Já podes digitalizar recibos.';
  }

  @override
  String get aiKeyQuotaTitle => 'Chave válida, limite atingido';

  @override
  String aiKeyQuotaBody(String company) {
    return '$company reconhece a chave, mas os pedidos disponíveis acabaram por agora. Foi guardada: tenta mais tarde.';
  }

  @override
  String get aiKeyRejectedTitle => 'A chave não funciona';

  @override
  String aiKeyRejectedBody(String company) {
    return '$company recusou-a, por isso não foi guardada. Verifica se a copiaste por inteiro.';
  }

  @override
  String get aiKeyUnreachableTitle => 'Não consigo verificá-la';

  @override
  String aiKeyUnreachableBody(String provider) {
    return '$provider não respondeu. Verifica a ligação e tenta de novo.';
  }

  @override
  String get aiKeyFixAction => 'Corrigir a chave';

  @override
  String get aiKeyRetryAction => 'Tentar de novo';

  @override
  String get aiKeySaveAnywayAction => 'Guardar sem verificar';

  @override
  String get checklistNewTitle => 'Nova lista';

  @override
  String get checklistEditTitle => 'Editar lista';

  @override
  String get checklistTitleHint => 'Ex. compras, contas a pagar...';

  @override
  String get checklistItemsLabel => 'Itens';

  @override
  String checklistItemHint(int number) {
    return 'Item $number';
  }

  @override
  String get checklistAddItem => 'Adicionar item';

  @override
  String get paydayReminderRow => 'Aviso do salário';

  @override
  String get paydayReminderRowSub => 'Por volta das 9:00 no dia do salário';

  @override
  String get paydayReminderTitle => 'Hoje é dia de salário';

  @override
  String get paydayReminderBody =>
      'Começa um novo período. Quando chegar, regista a receita.';

  @override
  String get notificationsBenefitReceipt => 'Aviso quando um recibo foi lido';

  @override
  String get paydaySnoozeAction => 'Lembrar-me à noite';

  @override
  String get paydaySnoozedLabel =>
      'Lembro-te hoje à noite, por volta das 20:00.';

  @override
  String get paydayCardAdd => 'Registar receita';

  @override
  String get paydayEveningTitle => 'O salário já chegou?';

  @override
  String get paydayEveningBody => 'Se já chegou, regista a receita.';

  @override
  String get aiClaudeConsentDataBody =>
      '• Quando digitalizas um recibo, a foto sai do teu telemóvel e é enviada diretamente por HTTPS para a API da Anthropic com a tua chave API pessoal.\n• A app não usa servidores intermédios: os dados extraídos e a tua chave ficam guardados apenas no teu dispositivo.\n• Antes da foto, tapa dados sensíveis desnecessários (por ex. os números do cartão).';

  @override
  String aiConsentUsageHeading(String company) {
    return 'Como $company usa as fotos';
  }

  @override
  String get aiClaudeConsentUsageBody =>
      '• Segundo os termos comerciais da Anthropic, os dados enviados pela API não são usados para treinar os modelos, salvo se o autorizares.\n• A Anthropic guarda-os normalmente 30 dias, e mais tempo só em casos especiais como obrigações legais ou abusos.\n• O serviço é pago: os custos são cobrados na tua conta Anthropic.';

  @override
  String get aiChatGptConsentDataBody =>
      '• Quando digitalizas um recibo, a foto sai do teu telemóvel e é enviada diretamente por HTTPS para a API da OpenAI com a tua chave API pessoal.\n• A app não usa servidores intermédios: os dados extraídos e a tua chave ficam guardados apenas no teu dispositivo.\n• Antes da foto, tapa dados sensíveis desnecessários (por ex. os números do cartão).';

  @override
  String get aiChatGptConsentUsageBody =>
      '• Segundo os termos comerciais da OpenAI, os dados enviados pela API não são usados para treinar os modelos, salvo se o autorizares.\n• A OpenAI guarda-os normalmente 30 dias, e mais tempo só em casos especiais como obrigações legais ou abusos.\n• O serviço é pago: os custos são cobrados na tua conta OpenAI.';

  @override
  String aiTermsLinkLabel(String company) {
    return 'Ler os termos de $company';
  }

  @override
  String aiConsentCheckbox(String company) {
    return 'Tenho pelo menos 18 anos, aceito os termos de $company e compreendo que as fotos dos recibos são enviadas do meu dispositivo para $company.';
  }

  @override
  String aiEnableProviderRow(String provider) {
    return 'Ativar $provider';
  }

  @override
  String get aiKeyNoCreditTitle => 'Chave válida, sem crédito';

  @override
  String aiKeyNoCreditBody(String company) {
    return '$company reconhece a chave, mas a tua conta não tem crédito. Foi guardada: adiciona crédito para digitalizar.';
  }

  @override
  String receiptScanErrorNoCredit(String company) {
    return 'O crédito da tua conta $company acabou. Adiciona mais ou escolhe outro serviço.';
  }

  @override
  String get receiptScanErrorLocalModel =>
      'O modelo já não está disponível no servidor ou não lê imagens. Verifica-o em Definições → Avançadas.';

  @override
  String get localModelName => 'Modelo local';

  @override
  String get localModelShort => 'Local';

  @override
  String get localModelRowSub =>
      'Para especialistas: uma IA instalada no teu computador';

  @override
  String get localModelIntro =>
      'Usa um modelo que corre no teu computador, servidor ou telemóvel. A foto vai apenas para o endereço que indicares aqui.';

  @override
  String get localModelHelp =>
      'Funciona com Ollama, LM Studio, llama.cpp e outros programas compatíveis com a API da OpenAI. O modelo tem de saber ler imagens. O telemóvel e o computador têm de estar na mesma rede, e o programa tem de aceitar ligações da rede (no Ollama: OLLAMA_HOST=0.0.0.0).';

  @override
  String get localModelAddressLabel => 'Endereço do servidor';

  @override
  String get localModelKeyLabel => 'Chave API (opcional)';

  @override
  String get localModelModelLabel => 'Modelo';

  @override
  String get localModelModelHint => 'Nome do modelo';

  @override
  String get localModelFindAction => 'Procurar modelos';

  @override
  String get localModelNoneFound =>
      'O servidor responde, mas não tem modelos. Descarrega um ou escreve o nome.';

  @override
  String get localModelAddressInvalid =>
      'Endereço inválido. Exemplo: 192.168.1.10:11434';

  @override
  String get localModelAddressHttps =>
      'Fora da tua rede doméstica é preciso um endereço https; caso contrário, as fotos viajariam sem proteção.';

  @override
  String get localModelCheckingTitle => 'A testar o modelo…';

  @override
  String get localModelCheckingBody =>
      'O primeiro arranque pode demorar alguns minutos.';

  @override
  String get localModelWorkingTitle => 'O modelo funciona';

  @override
  String get localModelFailedTitle => 'O modelo não responde bem';

  @override
  String get localModelUnreachableTitle => 'Servidor inacessível';

  @override
  String get localModelUnreachableBody =>
      'Verifica se o programa está aberto, se o endereço está certo e se o telemóvel está na mesma rede.';

  @override
  String get localModelKeyRejected => 'O servidor recusou a chave API.';

  @override
  String get localModelMissing =>
      'O servidor não conhece este modelo. Verifica o nome ou o endereço.';

  @override
  String get localModelNoVision =>
      'Este modelo não lê imagens. Escolhe um que leia.';

  @override
  String get localModelIncompatible =>
      'O servidor respondeu de uma forma que a app não entende.';

  @override
  String get localModelFixAction => 'Editar os dados';

  @override
  String get localModelRemoveAction => 'Remover o modelo';

  @override
  String get localModelSavedToast => 'Modelo local guardado';

  @override
  String get localModelRemovedToast => 'Modelo local removido';

  @override
  String get importTitle => 'Importar movimentos';

  @override
  String get importReading => 'A ler o ficheiro…';

  @override
  String get importSaving => 'A guardar os movimentos…';

  @override
  String importFoundTitle(int count) {
    return '$count movimentos para importar';
  }

  @override
  String get importNothingTitle => 'Nada de novo para importar';

  @override
  String importPeriod(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String importIncomeLine(int count) {
    return 'Receitas ($count)';
  }

  @override
  String importExpenseLine(int count) {
    return 'Despesas ($count)';
  }

  @override
  String get importSkippedTitle => 'Linhas ignoradas';

  @override
  String get importSkippedDuplicates => 'Já existem na app';

  @override
  String get importSkippedTransfers => 'Transferências entre as tuas contas';

  @override
  String get importSkippedUnfinished => 'Pendentes, canceladas ou recusadas';

  @override
  String get importSkippedUnreadable => 'Sem data ou valor válido';

  @override
  String get importForeignTitle => 'Incluir valores noutras moedas';

  @override
  String importForeignSub(int count, String currencies) {
    return '$count movimentos em $currencies. O número fica igual, sem conversão.';
  }

  @override
  String importCreateCategories(int count) {
    return 'Criar as categorias em falta ($count)';
  }

  @override
  String get importMonthFirst => 'O mês vem antes do dia';

  @override
  String get importMonthFirstSub =>
      'As datas deste ficheiro podem ler-se de duas formas: verifica o período acima.';

  @override
  String get importColumnsTitle => 'Colunas do ficheiro';

  @override
  String get importColumnsHint =>
      'Se algo não bater certo, toca numa linha e escolhe a coluna correta.';

  @override
  String get importColumnsNeeded =>
      'Não reconheço todas as colunas. Indica pelo menos a data e o valor.';

  @override
  String get importColumnNone => 'Nenhuma';

  @override
  String importColumnNumber(int number) {
    return 'Coluna $number';
  }

  @override
  String get importFieldDate => 'Data';

  @override
  String get importFieldAmount => 'Valor';

  @override
  String get importFieldIncome => 'Valor das receitas';

  @override
  String get importFieldExpense => 'Valor das despesas';

  @override
  String get importFieldType => 'Receita ou despesa';

  @override
  String get importFieldCategory => 'Categoria';

  @override
  String get importFieldNote => 'Nota';

  @override
  String get importFieldCurrency => 'Moeda';

  @override
  String get importAction => 'Importar';

  @override
  String get importDoneTitle => 'Importação concluída';

  @override
  String get importErrorTitle => 'Não consigo ler o ficheiro';

  @override
  String get importErrorOldExcel =>
      'É um ficheiro Excel antigo (.xls) ou está protegido por palavra-passe. Abre-o com o Excel, Google Sheets ou LibreOffice, guarda-o como .xlsx ou CSV e tenta de novo.';

  @override
  String get importErrorEmpty => 'O ficheiro está vazio ou tem mais de 20 MB.';

  @override
  String get importErrorUnreadable =>
      'O conteúdo não é uma tabela que a app conheça. É preciso um ficheiro CSV, Excel (.xlsx) ou OpenDocument (.ods).';

  @override
  String get feedbackRowTitle => 'Enviar feedback';

  @override
  String get feedbackRowSub => 'Comunica um problema ou sugere uma função';

  @override
  String get languageSearchHint => 'Procurar um idioma';

  @override
  String get languageSearchEmpty => 'Nenhum idioma encontrado.';

  @override
  String get amountsHiddenToast => 'Dados ocultos';

  @override
  String get amountsShownToast => 'Dados visíveis';

  @override
  String get helpRowTitle => 'Como funciona a app';

  @override
  String get helpRowSub => 'O principal, em palavras simples';

  @override
  String get helpCycleTitle => 'De um salário ao outro';

  @override
  String get helpCycleBody =>
      'Escolhe o dia em que recebes. Se for o 27, para a app o mês vai de 27 a 26. O valor grande em Início é o que te resta: as receitas menos as despesas.';

  @override
  String get helpMoneyTitle => 'Receitas e despesas';

  @override
  String get helpMoneyBody =>
      'Em Finanças, carrega em Adicionar e escreve quanto gastaste ou recebeste. Em Gráfico vês para onde vai o dinheiro e podes pôr um limite a cada categoria.';

  @override
  String get helpReceiptsTitle => 'Recibos';

  @override
  String get helpReceiptsBody =>
      'Fotografa um recibo e a app tenta escrever sozinha o valor, a data e a loja. Pode enganar-se: confirma sempre antes de guardar.';

  @override
  String get helpCalendarTitle => 'Eventos e listas';

  @override
  String get helpCalendarBody =>
      'Em Calendário vês quanto gastaste em cada dia, apontas eventos e fazes listas para ir riscando.';

  @override
  String get helpDataTitle => 'Onde estão os teus dados';

  @override
  String get helpDataBody =>
      'Só neste telemóvel, sem conta. Se perderes o telemóvel ou apagares a app, perdes também os dados: guarda uma cópia de vez em quando com Exportar dados.';

  @override
  String get usageRowTitle => 'Contagem de utilizadores ativos';

  @override
  String get usageRowSub => 'Conta quem usa a app, sem nomes nem valores';

  @override
  String get usageStepTitle => 'Podemos contar-te entre quem usa a app?';

  @override
  String get usageStepSubtitle =>
      'Serve só para saber quantas pessoas usam o Diamond-Aevum. Mais nada.';

  @override
  String get usageSentTitle => 'O que é enviado, uma vez por dia';

  @override
  String get usageSentBody =>
      'Só que a app foi aberta e, da primeira vez, que é uma instalação nova.';

  @override
  String get usageNotSentTitle => 'O que não é enviado';

  @override
  String get usageNotSentBody =>
      'Nome, email, valores, movimentos, eventos e o que fazes na app.';

  @override
  String get usageChangeNote =>
      'Podes mudar de ideias quando quiseres em Definições → Privacidade.';

  @override
  String get usageAccept => 'Sim, contem comigo';

  @override
  String get usageDecline => 'Não, obrigado';

  @override
  String get feedbackIntro => 'A mensagem chega em privado ao programador.';

  @override
  String get feedbackMessageLabel => 'Mensagem';

  @override
  String get feedbackMessageHint =>
      'O que não funciona ou o que gostarias de ter?';

  @override
  String get feedbackEmailLabel => 'Email';

  @override
  String get feedbackEmailHint => 'Só se quiseres uma resposta';

  @override
  String feedbackAttached(String details) {
    return 'Com a mensagem seguem também o idioma, a versão da app e o sistema: $details.';
  }

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSentTitle => 'Obrigado!';

  @override
  String get feedbackSentBody => 'A mensagem chegou.';

  @override
  String get feedbackErrorEmail => 'Verifica o email: parece mal escrito.';

  @override
  String get feedbackErrorTooMany =>
      'Demasiados envios em pouco tempo. Tenta de novo daqui a alguns minutos.';

  @override
  String get feedbackErrorFailed =>
      'Não foi possível enviar. O texto continua aqui: verifica a ligação e tenta de novo.';

  @override
  String get recurringTitle => 'Pagamentos recorrentes';

  @override
  String get recurringIntro =>
      'Renda, assinaturas, contas: escreve-os uma vez e, no dia certo, a app junta-os sozinha aos movimentos. Não se move dinheiro, só se mantêm as tuas contas em dia.';

  @override
  String get recurringNoteHint => 'Ex. Renda';

  @override
  String get recurringEveryLabel => 'Repete-se';

  @override
  String get repeatWeek => 'Todas as semanas';

  @override
  String get repeatMonth => 'Todos os meses';

  @override
  String get repeatTwoMonths => 'A cada 2 meses';

  @override
  String get repeatThreeMonths => 'A cada 3 meses';

  @override
  String get repeatYear => 'Todos os anos';

  @override
  String get recurringNextLabel => 'Próxima vez';

  @override
  String get recurringDeleteNote => 'Os movimentos já adicionados ficam.';

  @override
  String recurringUpcoming(String amount) {
    return 'A pagar antes do salário: $amount';
  }

  @override
  String get widgetDescription => 'Quanto te resta até ao próximo salário';

  @override
  String get widgetStale => 'Abre a app para atualizar';

  @override
  String get securityWidgetRow => 'Mostrar valores no widget';

  @override
  String get securityWidgetSub =>
      'Se desativado, o widget mostra pontos: pode ser lido sem o código';

  @override
  String get helpRecurringTitle => 'Pagamentos recorrentes';

  @override
  String get helpRecurringBody =>
      'Em Finanças abre Pagamentos recorrentes e escreve o que pagas sempre igual, por exemplo a renda. No dia certo a app junta-o sozinha.';

  @override
  String get helpWidgetTitle => 'Widget';

  @override
  String get helpWidgetBody =>
      'Mantém premido o ecrã inicial do telemóvel, escolhe Widgets e procura Diamond Aevum: vês quanto te resta sem abrir a app.';

  @override
  String widgetPayday(String days) {
    return '$days até ao salário';
  }

  @override
  String widgetUpcoming(String amount) {
    return 'A pagar $amount';
  }

  @override
  String get emailRowSub => 'Ou escreve um email';

  @override
  String get emailCopiedToast => 'Endereço de email copiado';
}
