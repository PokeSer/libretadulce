// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Libreta Dulce';

  @override
  String get loadingApp => 'Carregando aplicativo';

  @override
  String get loginTitle => 'Libreta Dulce';

  @override
  String get loginSubtitle =>
      'Seu assistente pessoal para o controle diário de carboidratos e porções.';

  @override
  String get loginButtonGoogle => 'Entrar com Google';

  @override
  String get loginIniciandoSesion => 'Entrando';

  @override
  String get loginPrivacyText =>
      'Seus dados de saúde estão protegidos\ne vinculados apenas à sua conta pessoal.';

  @override
  String get navCalculator => 'Calculadora';

  @override
  String get navFoods => 'Alimentos';

  @override
  String get navGlobal => 'Global';

  @override
  String get navHistory => 'Histórico';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navAdminTooltip => 'Administração Global';

  @override
  String get calcTitle => 'Calculadora & Prato';

  @override
  String get calcGramsMode => 'Tenho as gramas\n(Quero Porções)';

  @override
  String get calcRationsMode => 'Quero Porções\n(Diga-me as gramas)';

  @override
  String get calcSearchFood => 'Toque para buscar alimento...';

  @override
  String get calcSearchFoodAccessibility => 'Buscar alimento';

  @override
  String get calcFoodAccessibility => 'Alimento';

  @override
  String calcSelectedFood(String foodName) {
    return 'Alimento selecionado: $foodName. Toque para alterar.';
  }

  @override
  String calcCarbsPer100g(String carbs) {
    return '${carbs}g carboidratos / 100g';
  }

  @override
  String get calcFavoritesTitle => 'Favoritos Rápidos';

  @override
  String get calcInputGramsLabel => 'Quantidade em gramas';

  @override
  String get calcInputRationsLabel => 'Porções a comer';

  @override
  String get calcInputGramsSuffix => 'gramas';

  @override
  String get calcInputRationsSuffix => 'porções';

  @override
  String get calcResultTitle => 'RESULTADO';

  @override
  String get calcResultInverseTitle => 'DEVE PESAR';

  @override
  String get calcGramsHC => 'Carboidratos (g)';

  @override
  String get calcRations => 'Porções';

  @override
  String calcOfFood(String foodName) {
    return 'de $foodName';
  }

  @override
  String get calcAddToPlate => 'Adicionar ao prato atual';

  @override
  String get calcMyPlate => 'Meu Prato Atual';

  @override
  String get calcClear => 'Limpar';

  @override
  String calcGramsConsumed(String grams) {
    return '${grams}g consumidos';
  }

  @override
  String calcRacShort(String rac) {
    return '$rac Porç.';
  }

  @override
  String calcHC(String carbs) {
    return '${carbs}g CHO';
  }

  @override
  String calcFats(String fats) {
    return '${fats}g gorduras';
  }

  @override
  String calcProteins(String proteins) {
    return '${proteins}g proteínas';
  }

  @override
  String get calcDeleteFromPlate => 'Remover do prato';

  @override
  String get calcTotalPlate => 'TOTAL DO PRATO:';

  @override
  String calcTotalRac(String rac) {
    return '$rac Porç.';
  }

  @override
  String calcTotalHC(String carbs) {
    return '${carbs}g CHO';
  }

  @override
  String calcTotalFats(String fats) {
    return '${fats}g gorduras';
  }

  @override
  String calcTotalProteins(String proteins) {
    return '${proteins}g proteínas';
  }

  @override
  String get calcMealTypeLabel => 'Tipo de refeição:';

  @override
  String get calcTimeLabel => 'Hora';

  @override
  String get calcDateLabel => 'Data';

  @override
  String get calcBolusTitle => 'Bolus de Insulina';

  @override
  String get calcGlucoseLabel => 'Glicemia atual (opcional)';

  @override
  String get calcGlucoseHint => 'Ex.: 145';

  @override
  String get calcGlucoseSuffix => 'mg/dL';

  @override
  String get calcBolusMeal => 'Bolus refeição';

  @override
  String get calcBolusCorrection => 'Correção';

  @override
  String get calcBolusTotal => 'Total';

  @override
  String get calcBolusUnitSuffix => 'unidades';

  @override
  String get calcNoFoodsMessage =>
      'Adicione alimentos ao prato para ver o bolus.';

  @override
  String get calcNoMealTypeMessage =>
      'Selecione o tipo de refeição para calcular o bolus.';

  @override
  String get calcCalculating => 'Calculando...';

  @override
  String get calcConfigureMessage =>
      'Configure suas definições de insulina para ver o bolus recomendado.';

  @override
  String get calcConfigureButton => 'Configurar';

  @override
  String get calcSaveHistory => 'Salvar no Histórico Diário';

  @override
  String get calcSaveTitle => 'Salvar no Histórico';

  @override
  String calcSaveSuccessBolus(String mealType, String bolus) {
    return 'Salvo como $mealType. Bolus: $bolus unidades';
  }

  @override
  String calcSaveSuccess(String mealType) {
    return 'Salvo como $mealType com sucesso';
  }

  @override
  String calcSaveError(String error) {
    return 'Erro ao salvar: $error';
  }

  @override
  String get calcUndo => 'Desfazer';

  @override
  String calcItemRemoved(Object name) {
    return '$name removido';
  }

  @override
  String get calcMustLogin => 'Você precisa iniciar sessão';

  @override
  String get calcGramsModeAccessibility => 'Tenho as gramas, calcular porções';

  @override
  String get calcRationsModeAccessibility =>
      'Quero comer porções, calcular gramas';

  @override
  String calcRepeatLastMeal(String mealType) {
    return 'Repetir último $mealType';
  }

  @override
  String get calcRepeatLastMealTooltip => 'Repetir refeição';

  @override
  String get calcSaveAsTemplate => 'Salvar como modelo';

  @override
  String get calcTemplateNameHint => 'Ex: Meu café da manhã habitual';

  @override
  String get calcTemplateNameRequired => 'Digite um nome para o modelo';

  @override
  String get calcTemplateSaved => 'Modelo salvo';

  @override
  String get calcLoadTemplate => 'Carregar modelo';

  @override
  String get calcNoTemplates => 'Nenhum modelo salvo ainda';

  @override
  String calcTemplateLoaded(String name) {
    return 'Modelo \"$name\" carregado';
  }

  @override
  String get calcDeleteTemplate => 'Excluir modelo';

  @override
  String calcDeleteTemplateConfirm(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get mealTypeBreakfast => 'Café da manhã';

  @override
  String get mealTypeMidMorning => 'Lanche da manhã';

  @override
  String get mealTypeLunch => 'Almoço';

  @override
  String get mealTypeAfternoonSnack => 'Lanche da tarde';

  @override
  String get mealTypeDinner => 'Jantar';

  @override
  String get mealTypeSnack => 'Lanche / Outro';

  @override
  String get historyDaily => 'Diário';

  @override
  String get historyWeekly => 'Semanal';

  @override
  String get historyExportButton => 'Exportar';

  @override
  String get historyExportOptionsTitle => 'Exportar dados';

  @override
  String get historyPdfExportOption => 'Relatório PDF';

  @override
  String get historyPdfExportSubtitle =>
      'Documento profissional para o seu médico';

  @override
  String get historyCsvExportOption => 'Folha CSV';

  @override
  String get historyCsvExportSubtitle =>
      'Para análise no Excel ou Google Sheets';

  @override
  String get historyPdfButton => 'Relatório PDF';

  @override
  String get historyPdfTitle => 'Relatório de Controle Glicêmico';

  @override
  String historyPdfSubtitle(String name, String date) {
    return 'Paciente: $name · Gerado: $date';
  }

  @override
  String get historyPdfFileName => 'relatorio_libretadulce.pdf';

  @override
  String get historyPdfAvgCarbs => 'Média HC/dia';

  @override
  String get historyPdfAvgGlucose => 'Glicemia média';

  @override
  String get historyPdfAvgInsulin => 'Média insulina/dose';

  @override
  String get historyPdfDays => 'Dias';

  @override
  String get historyPdfMeals => 'Refeições';

  @override
  String get historyPdfPeriod => 'Período';

  @override
  String get historyPdfFood => 'Alimento';

  @override
  String get historyPdfMealType => 'Tipo';

  @override
  String get historyPdfGlucose => 'Glicemia';

  @override
  String get historyPdfDateRangeTitle => 'Selecionar datas';

  @override
  String get historyPdfFrom => 'De';

  @override
  String get historyPdfTo => 'Até';

  @override
  String get historyPdfGenerate => 'Gerar PDF';

  @override
  String get historyPdfDisclaimer =>
      'Este relatório foi gerado pelo Libreta Dulce. Os dados provêm dos registros do utilizador e não substituem o julgamento médico profissional. Consulte sempre a sua equipa de saúde.';

  @override
  String get historyPdfError => 'Erro ao gerar o PDF';

  @override
  String get historyPdfEmpty => 'Sem dados para gerar o relatório';

  @override
  String get historyExportAccessibility => 'Exportar histórico para CSV';

  @override
  String get historyPrevDay => 'Dia anterior';

  @override
  String get historyNextDay => 'Dia seguinte';

  @override
  String get historyToday => 'HOJE';

  @override
  String get historyDailyAccessibility => 'Visualização diária';

  @override
  String get historyWeeklyAccessibility => 'Visualização semanal';

  @override
  String get historyLoading => 'Carregando histórico';

  @override
  String historyErrorLoading(String error) {
    return 'Erro: $error';
  }

  @override
  String get historyNoRecords => 'Nenhum registro para este dia.';

  @override
  String get historyMustLogin => 'Você precisa iniciar sessão';

  @override
  String get historyTotalRations => 'Total de Porções';

  @override
  String get historyTotalCarbs => 'Total de Carboidratos';

  @override
  String get historyTotalFats => 'Gorduras';

  @override
  String get historyTotalProteins => 'Proteínas';

  @override
  String get historySubtotal => 'SUBTOTAL:';

  @override
  String historyRationsCarbs(String rac, String carbs) {
    return '$rac Porções (${carbs}g CHO)';
  }

  @override
  String get historyBolus => 'BOLUS:';

  @override
  String historyBolusUnits(String bolus) {
    return '$bolus unidades de insulina';
  }

  @override
  String get historyDeleteTitle => 'Excluir Refeição';

  @override
  String get historyDeleteConfirm =>
      'Tem certeza que deseja excluir este registro do histórico?';

  @override
  String get historyDeleteButton => 'Excluir';

  @override
  String get historyCancelButton => 'Cancelar';

  @override
  String get historyDeleteSuccess => 'Registro excluído';

  @override
  String historyDeleteTooltip(String mealType) {
    return 'Excluir $mealType';
  }

  @override
  String get historyEditButton => 'Editar';

  @override
  String get historyEditTitle => 'Editar entrada';

  @override
  String get historyEditSave => 'Salvar alterações';

  @override
  String get historyEditSuccess => 'Entrada atualizada';

  @override
  String get historyEditGramsLabel => 'Gramas';

  @override
  String get historyNoData7Days => 'Sem dados nos últimos 7 dias.';

  @override
  String get historyLast7Days => 'Últimos 7 dias';

  @override
  String get historyGlucoseInRange => 'No alvo';

  @override
  String get historyGlucoseHigh => 'Alta';

  @override
  String get historyGlucoseLow => 'Baixa';

  @override
  String historyChartTooltip(String day, String carbs) {
    return '$day\n${carbs}g CHO';
  }

  @override
  String get historyExportEmpty => 'Sem dados para exportar.';

  @override
  String get historyCsvHeader =>
      'Data,Hora,Tipo de Refeição,Alimento,Gramas,Porções,Carboidratos (g)';

  @override
  String get historyShareSubject => 'Histórico Libreta Dulce';

  @override
  String historyExportError(String error) {
    return 'Erro ao exportar: $error';
  }

  @override
  String historyGramsFood(String grams, String name) {
    return '${grams}g de $name';
  }

  @override
  String historyRacShort(String rac) {
    return '$rac Porç.';
  }

  @override
  String get profileNotLoggedIn => 'Não conectado';

  @override
  String profilePhotoAccessibility(String name) {
    return 'Foto de perfil de $name';
  }

  @override
  String get profileDefaultName => 'Usuário';

  @override
  String get profileAboutTitle => 'Sobre o Libreta Dulce';

  @override
  String get profileAboutSubtitle => 'Feito com amor por e para diabéticos';

  @override
  String get profileAboutDialogTitle => 'Libreta Dulce';

  @override
  String get profileAboutDialogText =>
      'Olá, sou um desenvolvedor independente e criei este aplicativo para ajudar no controle diário de carboidratos e porções. Se tiver sugestões ou encontrar erros, por favor compartilhe.';

  @override
  String get profileAboutDialogClose => 'Fechar';

  @override
  String get profileInsulinSettings => 'Configurações de Insulina';

  @override
  String get profileInsulinSettingsDesc =>
      'Proporção, fator de correção e meta de glicose';

  @override
  String get profileLogout => 'Sair';

  @override
  String get profileLogoutConfirm => 'Tem certeza que deseja sair?';

  @override
  String get profileLogoutCancel => 'Cancelar';

  @override
  String get profileLogoutButton => 'Sair';

  @override
  String get profileLogoutDialogTitle => 'Sair';

  @override
  String get adminTitle => 'Solicitações & Painel Global';

  @override
  String get adminTabRequests => 'Novas Solicitações';

  @override
  String get adminTabGlobal => 'Dados Globais';

  @override
  String get adminApproved => 'Alimento aprovado e publicado';

  @override
  String get adminRejected => 'Solicitação rejeitada';

  @override
  String get adminDeleted => 'Alimento excluído globalmente';

  @override
  String get adminEditTitle => 'Editar Alimento Global';

  @override
  String get adminNameLabel => 'Nome';

  @override
  String get adminCarbsLabel => 'Carboidratos por 100g';

  @override
  String get adminCancelButton => 'Cancelar';

  @override
  String get adminSaveButton => 'Salvar';

  @override
  String get adminUpdated => 'Alimento atualizado';

  @override
  String get adminNoRequests =>
      'Tudo certo! Nenhuma nova solicitação pendente.';

  @override
  String get adminNoName => 'Sem nome';

  @override
  String adminCarbsInfo(String carbs) {
    return 'Carboidratos: ${carbs}g / 100g';
  }

  @override
  String adminUrlInfo(String url) {
    return 'Link/Informações extras: $url';
  }

  @override
  String get adminRejectButton => 'Rejeitar';

  @override
  String get adminApproveButton => 'Aprovar';

  @override
  String get adminEmptyGlobal => 'O banco de dados global está vazio.';

  @override
  String get adminGlobalFood => 'Alimento global';

  @override
  String get adminEditGlobal => 'Editar global';

  @override
  String get adminDeleteGlobal => 'Excluir alimento global';

  @override
  String get adminDeleteConfirm => 'Excluir alimento?';

  @override
  String get adminDeleteWarning =>
      'Isso removerá o alimento do banco de dados público. Os usuários não poderão mais buscá-lo.';

  @override
  String get adminDeleteButton => 'Excluir';

  @override
  String get adminLoadingRequests => 'Carregando solicitações';

  @override
  String get globalSearch => 'Buscar no banco de dados global...';

  @override
  String get globalLoading => 'Carregando alimentos globais';

  @override
  String get globalNoResults => 'Nenhum alimento encontrado.';

  @override
  String get globalGlobalFood => 'Alimento global';

  @override
  String get globalCopyToMyFoods => 'Copiar para Meus Alimentos';

  @override
  String get globalSuggestProduct => 'Sugerir Produto';

  @override
  String get globalScanning => 'Buscando OpenFoodFacts...';

  @override
  String get globalFound => 'Alimento encontrado!';

  @override
  String get globalNotFound => 'Produto não encontrado';

  @override
  String get globalRequestTitle => 'Novo alimento';

  @override
  String get globalRequestDesc =>
      'Sua solicitação será revisada por uma pessoa antes de ser adicionada ao banco de dados global.';

  @override
  String get globalRequestName => 'Nome do produto';

  @override
  String get globalRequestBrand => 'Marca ou Descrição';

  @override
  String get globalRequestCarbs => 'Carboidratos por 100g';

  @override
  String get globalRequestUrl => 'Link do produto (Opcional)';

  @override
  String get globalRequestCancel => 'Cancelar';

  @override
  String get globalRequestSent => 'Solicitação enviada. Obrigado!';

  @override
  String get globalRequestSend => 'Enviar Solicitação';

  @override
  String globalAddedToMyFoods(String name) {
    return '$name adicionado aos seus alimentos';
  }

  @override
  String get globalScanTooltip => 'Escanear código de barras';

  @override
  String get globalNotFoundDB => 'Produto não encontrado no banco de dados';

  @override
  String get globalConnectionError => 'Erro de conexão';

  @override
  String globalErrorFirebase(String error) {
    return 'Erro do Firebase: $error';
  }

  @override
  String get serviceError => 'Ocorreu um erro. Tente novamente.';

  @override
  String get foodsAddTitle => 'Adicionar alimento';

  @override
  String get foodsScanTooltip => 'Escanear código de barras';

  @override
  String get foodsNameLabel => 'Nome (ex.: Maçã)';

  @override
  String get foodsBrandLabel => 'Marca ou Desc. (Opcional)';

  @override
  String get foodsCarbsLabel => 'Carboidratos por 100g *';

  @override
  String get foodsCarbsSuffix => 'g';

  @override
  String get foodsKcalLabel => 'Kcal';

  @override
  String get foodsProteinLabel => 'Proteína';

  @override
  String get foodsFatLabel => 'Gordura';

  @override
  String get foodsCancel => 'Cancelar';

  @override
  String get foodsSave => 'Salvar';

  @override
  String get foodsNameRequired => 'O nome do alimento é obrigatório.';

  @override
  String get foodsCarbsRequired => 'Carboidratos por 100g são obrigatórios.';

  @override
  String get foodsCarbsInvalid =>
      'O valor de carboidratos não é um número válido.';

  @override
  String get foodsSearch => 'Buscar alimento...';

  @override
  String get foodsMustLogin => 'Você precisa iniciar sessão';

  @override
  String get foodsLoadingError => 'Erro ao carregar banco de dados.';

  @override
  String get foodsEmpty =>
      'Você ainda não tem alimentos salvos.\nAdicione o primeiro!';

  @override
  String foodsDeleteConfirm(String name) {
    return 'Tem certeza que deseja excluir \"$name\"?';
  }

  @override
  String get foodsAddToFavorites => 'Adicionar aos favoritos';

  @override
  String get foodsRemoveFromFavorites => 'Remover dos favoritos';

  @override
  String foodsDeleteTooltip(String name) {
    return 'Excluir $name';
  }

  @override
  String get foodsPhotoAdd => 'Adicionar foto';

  @override
  String get foodsPhotoRemove => 'Remover foto';

  @override
  String get foodsPhotoCamera => 'Câmera';

  @override
  String get foodsPhotoGallery => 'Galeria';

  @override
  String get foodsDetailTitle => 'Valores por 100g:';

  @override
  String foodsDetailCarbs(String value) {
    return 'Carboidratos: ${value}g';
  }

  @override
  String foodsDetailCalories(String value) {
    return 'Calorias: ${value}kcal';
  }

  @override
  String foodsDetailProtein(String value) {
    return 'Proteína: ${value}g';
  }

  @override
  String foodsDetailFat(String value) {
    return 'Gordura: ${value}g';
  }

  @override
  String get foodsDetailClose => 'Fechar';

  @override
  String get foodsNewFood => 'Novo Alimento';

  @override
  String get foodsFavoriteAccessibility => 'Favorito';

  @override
  String get foodsFoodAccessibility => 'Alimento';

  @override
  String get foodsSearchAccessibility => 'Alimento global';

  @override
  String get insulinTitle => 'Configurações de Insulina';

  @override
  String get insulinDesc =>
      'Estes valores são pessoais e privados. Configurá-los permite que o aplicativo calcule o bolus de insulina recomendado.';

  @override
  String get insulinRatioTitle => 'Proporção de insulina (unidades por porção)';

  @override
  String get insulinRatioBase => 'Proporção base *';

  @override
  String get insulinRatioHint => 'Ex.: 1,5';

  @override
  String get insulinRatioSuffix => 'unidades / porção';

  @override
  String get insulinRatioRequired => 'A proporção base é obrigatória';

  @override
  String get insulinInvalidNumber => 'Insira um número válido';

  @override
  String get insulinMealRatios => 'Proporções por refeição (opcional)';

  @override
  String get insulinFactorTitle => 'Fator de correção';

  @override
  String get insulinFactorLabel => 'Fator de correção *';

  @override
  String get insulinFactorHint => 'Ex.: 40';

  @override
  String get insulinFactorSuffix => 'mg/dL por unidade';

  @override
  String get insulinFactorRequired => 'O fator de correção é obrigatório';

  @override
  String get insulinMustBePositive => 'Deve ser maior que 0';

  @override
  String calcHypoWarning(String value) {
    return 'Glicemia baixa ($value). Trata primeiro a hipoglicemia e verifica se deves administrar o bólus.';
  }

  @override
  String calcIobLine(String iob, String applied) {
    return 'Insulina ativa: $iob U · subtraída da correção: $applied U';
  }

  @override
  String get insulinIobTitle => 'Insulina ativa e avisos';

  @override
  String get insulinIobEnabled => 'Subtrair a insulina ativa da correção';

  @override
  String get insulinIobEnabledDesc =>
      'Usa os bólus registados na app. Os bólus não registados não são considerados.';

  @override
  String get insulinDurationLabel => 'Duração da insulina';

  @override
  String get insulinDurationSuffix => 'horas';

  @override
  String get insulinHypoThresholdLabel => 'Limiar de hipoglicemia';

  @override
  String get insulinHypoThresholdDesc =>
      'Abaixo deste valor a calculadora mostra um aviso.';

  @override
  String get calcChooseMealTypeForBolus =>
      'Escolhe o tipo de refeição para calcular o bólus com o seu rácio';

  @override
  String get calcSettingsImplausible =>
      'O teu objetivo ou fator de correção parecem estar noutra unidade. Revê as definições antes de usar o bólus.';

  @override
  String insulinOutOfRange(String min, String max) {
    return 'Valor fora do intervalo ($min–$max)';
  }

  @override
  String get insulinFactorSuffixMmol => 'mmol/L por U';

  @override
  String get insulinGlucoseTargetTitle => 'Meta de glicose *';

  @override
  String get insulinGlucoseTargetLabel => 'Meta de glicose *';

  @override
  String get insulinGlucoseTargetHint => 'Ex.: 100';

  @override
  String get insulinGlucoseTargetSuffix => 'mg/dL';

  @override
  String get insulinGlucoseTargetRequired => 'A meta de glicose é obrigatória';

  @override
  String get insulinHalfUnits => 'Caneta de meia unidade';

  @override
  String get insulinHalfUnitsDesc =>
      'Permite doses com incrementos de 0,5 unidade';

  @override
  String get insulinRoundDown => 'Arredondar bolus para baixo';

  @override
  String get insulinRoundDownDesc =>
      'Trunca o bolus em vez de arredondar para o valor mais próximo. Útil para dosagem por faixas (ex.: 1 unidade por 50 mg/dL)';

  @override
  String get insulinSaving => 'Salvando...';

  @override
  String get insulinSave => 'Salvar Configurações';

  @override
  String get insulinSaved => 'Configurações de insulina salvas';

  @override
  String get insulinOptionalHint => 'Deixe vazio para usar a proporção base';

  @override
  String get foodSearchTitle => 'Buscar Alimento';

  @override
  String get foodSearchClose => 'Fechar busca';

  @override
  String get foodSearchHint => 'Ex.: Maçã, pão, arroz...';

  @override
  String get foodSearchEmptyList =>
      'Você ainda não tem alimentos na sua lista.';

  @override
  String foodSearchNoResults(String query) {
    return 'Nenhum resultado para \"$query\"';
  }

  @override
  String get barcodeTitle => 'Escanear código de barras';

  @override
  String get barcodeScannedFood => 'Alimento escaneado';

  @override
  String get confirmDeleteTitle => 'Confirmar exclusão';

  @override
  String get confirmDeleteCancel => 'Cancelar';

  @override
  String get confirmDeleteButton => 'Excluir';

  @override
  String get updateAvailable => 'Atualização disponível';

  @override
  String updateVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get updateLater => 'Depois';

  @override
  String get updateDownload => 'Baixar';

  @override
  String get updateDownloading => 'Baixando atualização...';

  @override
  String get updateError =>
      'Falha no download. Visite github.com/PokeSer/libretadulce/releases';

  @override
  String get updateWhatIsNew => 'Novidades';

  @override
  String get profileThemeLabel => 'Tema da app';

  @override
  String get profileThemeSystem => 'Sistema';

  @override
  String get profileThemeLight => 'Claro';

  @override
  String get profileThemeDark => 'Escuro';

  @override
  String get profileSettingsSectionApp => 'Aplicação';

  @override
  String get profileSettingsSectionHealth => 'Saúde';

  @override
  String get profileSettings => 'Configurações';

  @override
  String get insulinGlucoseUnit => 'Unidade de glicemia';

  @override
  String get insulinGlucoseUnitDesc => 'Alternar entre mg/dL e mmol/L';

  @override
  String get insulinGlucoseUnitLabel => 'Usar mmol/L em vez de mg/dL';

  @override
  String get calcTabGrams => 'Gramas';

  @override
  String get calcTabRations => 'Rações';

  @override
  String get photoTitle => 'Analisar foto do prato';

  @override
  String get photoTakeButton => 'Tirar foto ao prato';

  @override
  String get photoAnalyzing => 'A analisar com IA...';

  @override
  String get photoAnalyzingHint =>
      'A IA está a identificar alimentos e a estimar valores nutricionais';

  @override
  String get photoNoFoodDetected =>
      'Não foi possível analisar a foto. Tente uma imagem mais nítida com boa iluminação.';

  @override
  String photoError(String error) {
    return 'Erro: $error';
  }

  @override
  String get photoRetry => 'Tentar novamente';

  @override
  String get photoEmptyHint => 'Tire uma foto do seu prato para análise com IA';

  @override
  String get photoEmptySubtitle =>
      'A IA irá identificar os alimentos, estimar as porções e calcular os valores nutricionais';

  @override
  String get photoResultsTitle => 'Alimentos detetados';

  @override
  String get photoResultsHint =>
      'Ajuste as gramas se necessário e adicione ao prato';

  @override
  String get photoConfidence => 'confiança';

  @override
  String get photoAddButton => 'Adicionar';

  @override
  String photoAddToPlate(String name) {
    return 'Adicionar $name ao prato';
  }

  @override
  String get photoDone => 'Concluído';

  @override
  String get photoGramsLabel => 'Gramas';

  @override
  String get photoNoNutrition => 'Sem dados nutricionais';

  @override
  String get photoCameraButton => 'Analisar prato com IA';

  @override
  String get photoApiKeyMissing =>
      'Para usar a análise com IA precisa de uma chave de API. Configure-a nas Definições.';

  @override
  String get photoConfigureKey => 'Ir para Definições';

  @override
  String get photoPrivacyTitle => 'Privacidade';

  @override
  String get photoPrivacyText =>
      'A foto do seu prato será enviada para o fornecedor de IA escolhido nas Definições para análise. Consulte a política de privacidade do seu fornecedor. Aceita?';

  @override
  String get photoPrivacyCancel => 'Cancelar';

  @override
  String get photoPrivacyAccept => 'Aceitar';

  @override
  String get photoTipTitle => 'Dica para uma foto melhor';

  @override
  String get photoTipBody =>
      'Para melhores resultados, mantenha uma distância adequada do prato e certifique-se de que todos os alimentos estejam visíveis. Uma vista de cima com boa iluminação funciona melhor.';

  @override
  String get photoTipChecklist =>
      '• Mostre o prato inteiro\n• Boa iluminação natural\n• Distância de cerca de 30-40 cm\n• Sem outros objetos ao redor';

  @override
  String get photoTipCancel => 'Cancelar';

  @override
  String get photoTipContinue => 'Entendido, tirar foto';

  @override
  String get photoTipDontShowAgain => 'Não mostrar este aviso novamente';

  @override
  String get photoGalleryButton => 'Escolher da galeria';

  @override
  String get photoAiNotesTitle => 'Nota sobre este prato';

  @override
  String get photoDisclaimerTitle => 'Valores estimados por IA';

  @override
  String get photoDisclaimerText =>
      'Estes valores são aproximações geradas por IA. Para uma contagem precisa de hidratos de carbono, use sempre uma balança de cozinha e verifique os rótulos nutricionais dos produtos.';

  @override
  String get photoAddFoodsTitle => 'Adicione cada alimento ao seu prato:';

  @override
  String get photoTableFood => 'Alimento';

  @override
  String get photoTableGrams => 'Gramas';

  @override
  String get photoTableCarbs => 'Hidratos';

  @override
  String get photoTableRations => 'Rações';

  @override
  String get photoTableGI => 'IG';

  @override
  String get photoTableProtein => 'Proteínas';

  @override
  String get photoTableFat => 'Gorduras';

  @override
  String get photoTableFiber => 'Fibras';

  @override
  String get photoTableTotal => 'TOTAL';

  @override
  String get photoAddAllToPlate => 'Adicionar tudo ao prato';

  @override
  String get photoAllAdded => 'Tudo adicionado';

  @override
  String get photoAddedToPlate => 'Adicionado';

  @override
  String get photoBolusTitle => 'Bolus de insulina estimado';

  @override
  String photoBolusEstimation(String units, String carbs) {
    return 'De acordo com as suas definições, para ${carbs}g de hidratos precisaria de $units de insulina. Lembre-se que este cálculo não inclui a correção glicémica.';
  }

  @override
  String get photoBolusReminder =>
      'Esta é uma estimativa. Verifique sempre a sua glicemia atual para aplicar a correção necessária e consulte o seu médico sobre qualquer dúvida na sua terapêutica.';

  @override
  String get profileAiProviderPickerTitle => 'Fornecedor de IA';

  @override
  String get profileAiProviderGemini => 'Gemini (Google)';

  @override
  String get profileAiProviderGroq => 'Groq';

  @override
  String get profileAiProviderOpenRouter => 'OpenRouter';

  @override
  String get profileAiProviderOpenAI => 'OpenAI';

  @override
  String get profileAiProviderCustom => 'Personalizado';

  @override
  String get profileAiProviderCustomDesc =>
      'Qualquer serviço compatível com a API da OpenAI';

  @override
  String profileAiProviderAt(String url) {
    return 'Obtenha a chave em $url';
  }

  @override
  String get profileAiModelPickerTitle => 'Modelo de IA';

  @override
  String get profileAiModelNone => 'Não selecionado';

  @override
  String get profileAiModelFetching => 'A obter modelos...';

  @override
  String get profileAiModelFetchError =>
      'Não foi possível obter a lista de modelos';

  @override
  String get profileAiModelManualLabel => 'Identificador do modelo';

  @override
  String get profileAiModelManualHint =>
      'Escreva o identificador exato (ex. llama3.2)';

  @override
  String get profileAiModelVisionHint =>
      'A análise de fotos requer um modelo com visão';

  @override
  String get profileAiModelSaved => 'Modelo guardado';

  @override
  String get profileAiKeyLabel => 'Chave de API';

  @override
  String profileAiKeyHint(String url) {
    return 'Cole aqui a sua chave de API do $url';
  }

  @override
  String get profileAiKeyHintCustom => 'Cole aqui a sua chave API';

  @override
  String get profileAiKeySaved => 'Chave API guardada';

  @override
  String get profileAiCustomUrlLabel => 'URL base personalizado';

  @override
  String get profileAiCustomUrlHint => 'ex. http://localhost:1234/v1';

  @override
  String get historyAiAnalyzeButton => 'Analisar com IA';

  @override
  String get historyAiAnalyzing => 'A analisar refeição...';

  @override
  String get historyAiGlycemicProfile => 'Perfil glicémico';

  @override
  String get historyAiGlycemicHigh => 'ALTO';

  @override
  String get historyAiGlycemicMedium => 'MODERADO';

  @override
  String get historyAiGlycemicLow => 'BAIXO';

  @override
  String get historyAiInsulinTiming => 'Timing da insulina';

  @override
  String get historyAiTips => 'Dicas';

  @override
  String get historyAiPostMeal => 'Após a refeição';

  @override
  String get historyAiDeleteAnalysis => 'Apagar análise';

  @override
  String get historyAiError => 'Não foi possível analisar. Tente novamente.';

  @override
  String get historyAiNoKey =>
      'Configure a sua chave de API nas Definições para usar esta função.';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get aiErrorNoApiKey =>
      'Nenhuma chave de API configurada. Adicione uma nas Definições.';

  @override
  String get aiErrorImageTooLarge =>
      'Imagem demasiado grande. Use uma foto mais pequena.';

  @override
  String get aiErrorInvalidApiKey =>
      'Chave de API inválida. Verifique a sua chave nas definições.';

  @override
  String get aiErrorQuotaExceeded =>
      'Limite diário de pedidos atingido. Tente novamente amanhã.';

  @override
  String get aiErrorNoModelAccess =>
      'A sua chave de API não tem acesso a este modelo. Consulte o portal do seu fornecedor.';

  @override
  String get aiErrorModelNotSelected =>
      'Selecione um modelo de IA nas Definições.';

  @override
  String get aiErrorServiceUnavailable =>
      'Serviço temporariamente indisponível. Tente novamente dentro de momentos.';

  @override
  String get aiErrorTimeout =>
      'A análise está a demorar demasiado. Tente novamente.';

  @override
  String get aiErrorNetwork =>
      'Erro de rede. Verifique a sua ligação e tente novamente.';

  @override
  String get aiErrorBlockedContent =>
      'Não foi possível analisar a foto. Certifique-se de que mostra comida, não pessoas ou conteúdo sensível.';

  @override
  String get aiErrorNoFood =>
      'Não foram detetados alimentos. Tente uma foto mais nítida do prato completo visto de cima.';

  @override
  String get aiErrorCouldNotProcess =>
      'Não foi possível processar o resultado. Tente novamente com uma foto mais nítida.';

  @override
  String get aiErrorEmptyResponse =>
      'Não foi recebida resposta. Tente novamente.';

  @override
  String get aiErrorUnknown => 'Ocorreu um erro. Tente novamente.';
}
