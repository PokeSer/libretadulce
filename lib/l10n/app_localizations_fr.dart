// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Libreta Dulce';

  @override
  String get loadingApp => 'Chargement de l\'appli';

  @override
  String get loginTitle => 'Libreta Dulce';

  @override
  String get loginSubtitle =>
      'Votre assistant personnel pour le suivi quotidien des glucides et des rations.';

  @override
  String get loginButtonGoogle => 'Continuer avec Google';

  @override
  String get loginIniciandoSesion => 'Connexion en cours';

  @override
  String get loginPrivacyText =>
      'Vos données de santé sont protégées\net liées uniquement à votre compte personnel.';

  @override
  String get navCalculator => 'Calculateur';

  @override
  String get navFoods => 'Aliments';

  @override
  String get navGlobal => 'Global';

  @override
  String get navHistory => 'Historique';

  @override
  String get navProfile => 'Profil';

  @override
  String get navAdminTooltip => 'Administration Globale';

  @override
  String get calcTitle => 'Calculateur et Assiette';

  @override
  String get calcGramsMode => 'J\'ai les grammes\n(Je veux les Rations)';

  @override
  String get calcRationsMode => 'Je veux des Rations\n(Donnez-moi les grammes)';

  @override
  String get calcSearchFood => 'Appuyez pour chercher un aliment...';

  @override
  String get calcSearchFoodAccessibility => 'Chercher un aliment';

  @override
  String get calcFoodAccessibility => 'Aliment';

  @override
  String calcSelectedFood(String foodName) {
    return 'Aliment sélectionné : $foodName. Appuyez pour changer.';
  }

  @override
  String calcCarbsPer100g(String carbs) {
    return '${carbs}g de glucides / 100g';
  }

  @override
  String get calcFavoritesTitle => 'Favoris Rapides';

  @override
  String get calcInputGramsLabel => 'Quantité en grammes';

  @override
  String get calcInputRationsLabel => 'Rations à consommer';

  @override
  String get calcInputGramsSuffix => 'grammes';

  @override
  String get calcInputRationsSuffix => 'rations';

  @override
  String get calcResultTitle => 'RÉSULTAT';

  @override
  String get calcResultInverseTitle => 'VOUS DEVEZ PESER';

  @override
  String get calcGramsHC => 'Glucides (g)';

  @override
  String get calcRations => 'Rations';

  @override
  String calcOfFood(String foodName) {
    return 'de $foodName';
  }

  @override
  String get calcAddToPlate => 'Ajouter à l\'assiette';

  @override
  String get calcMyPlate => 'Mon Assiette Actuelle';

  @override
  String get calcClear => 'Vider';

  @override
  String calcGramsConsumed(String grams) {
    return '${grams}g consommés';
  }

  @override
  String calcRacShort(String rac) {
    return '$rac Rac.';
  }

  @override
  String calcHC(String carbs) {
    return '${carbs}g HC';
  }

  @override
  String calcFats(String fats) {
    return '${fats}g lipides';
  }

  @override
  String calcProteins(String proteins) {
    return '${proteins}g protéines';
  }

  @override
  String get calcDeleteFromPlate => 'Retirer de l\'assiette';

  @override
  String get calcTotalPlate => 'TOTAL ASSIETTE :';

  @override
  String calcTotalRac(String rac) {
    return '$rac Rac.';
  }

  @override
  String calcTotalHC(String carbs) {
    return '${carbs}g HC';
  }

  @override
  String calcTotalFats(String fats) {
    return '${fats}g lipides';
  }

  @override
  String calcTotalProteins(String proteins) {
    return '${proteins}g protéines';
  }

  @override
  String get calcMealTypeLabel => 'Type de repas :';

  @override
  String get calcTimeLabel => 'Heure';

  @override
  String get calcDateLabel => 'Date';

  @override
  String get calcBolusTitle => 'Bolus d\'Insuline';

  @override
  String get calcGlucoseLabel => 'Glycémie actuelle (optionnel)';

  @override
  String get calcGlucoseHint => 'Ex. : 145';

  @override
  String get calcGlucoseSuffix => 'mg/dL';

  @override
  String get calcBolusMeal => 'Bolus repas';

  @override
  String get calcBolusCorrection => 'Correction';

  @override
  String get calcBolusTotal => 'Total';

  @override
  String get calcBolusUnitSuffix => 'unités';

  @override
  String get calcNoFoodsMessage =>
      'Ajoutez des aliments à l\'assiette pour voir le bolus.';

  @override
  String get calcNoMealTypeMessage =>
      'Sélectionnez le type de repas pour calculer le bolus.';

  @override
  String get calcCalculating => 'Calcul en cours...';

  @override
  String get calcConfigureMessage =>
      'Configurez vos paramètres d\'insuline pour voir le bolus recommandé.';

  @override
  String get calcConfigureButton => 'Configurer';

  @override
  String get calcSaveHistory => 'Enregistrer dans l\'Historique Quotidien';

  @override
  String get calcSaveTitle => 'Enregistrer dans l\'Historique';

  @override
  String calcSaveSuccessBolus(String mealType, String bolus) {
    return 'Enregistré comme $mealType. Bolus : $bolus unités';
  }

  @override
  String calcSaveSuccess(String mealType) {
    return 'Enregistré comme $mealType avec succès';
  }

  @override
  String calcSaveError(String error) {
    return 'Erreur lors de l\'enregistrement : $error';
  }

  @override
  String get calcUndo => 'Annuler';

  @override
  String calcItemRemoved(Object name) {
    return '$name supprimé';
  }

  @override
  String get calcMustLogin => 'Vous devez vous connecter';

  @override
  String get calcGramsModeAccessibility =>
      'J\'ai les grammes, calculer les rations';

  @override
  String get calcRationsModeAccessibility =>
      'Je veux manger des rations, calculer les grammes';

  @override
  String calcRepeatLastMeal(String mealType) {
    return 'Répéter le dernier $mealType';
  }

  @override
  String get calcRepeatLastMealTooltip => 'Recommencer repas';

  @override
  String get calcSaveAsTemplate => 'Enregistrer comme modèle';

  @override
  String get calcTemplateNameHint => 'Ex : Mon petit-déjeuner habituel';

  @override
  String get calcTemplateNameRequired =>
      'Veuillez entrer un nom pour le modèle';

  @override
  String get calcTemplateSaved => 'Modèle enregistré';

  @override
  String get calcLoadTemplate => 'Charger un modèle';

  @override
  String get calcNoTemplates => 'Aucun modèle enregistré';

  @override
  String calcTemplateLoaded(String name) {
    return 'Modèle \"$name\" chargé';
  }

  @override
  String get calcDeleteTemplate => 'Supprimer le modèle';

  @override
  String calcDeleteTemplateConfirm(String name) {
    return 'Supprimer \"$name\" ?';
  }

  @override
  String get mealTypeBreakfast => 'Petit-déjeuner';

  @override
  String get mealTypeMidMorning => 'Collation du matin';

  @override
  String get mealTypeLunch => 'Déjeuner';

  @override
  String get mealTypeAfternoonSnack => 'Goûter';

  @override
  String get mealTypeDinner => 'Dîner';

  @override
  String get mealTypeSnack => 'Collation / Autre';

  @override
  String get historyDaily => 'Quotidien';

  @override
  String get historyWeekly => 'Hebdomadaire';

  @override
  String get historyExportButton => 'Exporter';

  @override
  String get historyExportOptionsTitle => 'Exporter les données';

  @override
  String get historyPdfExportOption => 'Rapport PDF';

  @override
  String get historyPdfExportSubtitle =>
      'Document professionnel pour votre médecin';

  @override
  String get historyCsvExportOption => 'Feuille CSV';

  @override
  String get historyCsvExportSubtitle =>
      'Pour analyse dans Excel ou Google Sheets';

  @override
  String get historyPdfButton => 'Rapport PDF';

  @override
  String get historyPdfTitle => 'Rapport de Contrôle Glycémique';

  @override
  String historyPdfSubtitle(String name, String date) {
    return 'Patient : $name · Généré : $date';
  }

  @override
  String get historyPdfFileName => 'rapport_libretadulce.pdf';

  @override
  String get historyPdfAvgCarbs => 'Moy. glucides/jour';

  @override
  String get historyPdfAvgGlucose => 'Glycémie moyenne';

  @override
  String get historyPdfAvgInsulin => 'Moy. insuline/dose';

  @override
  String get historyPdfDays => 'Jours';

  @override
  String get historyPdfMeals => 'Repas';

  @override
  String get historyPdfPeriod => 'Période';

  @override
  String get historyPdfFood => 'Aliment';

  @override
  String get historyPdfMealType => 'Type';

  @override
  String get historyPdfGlucose => 'Glycémie';

  @override
  String get historyPdfDateRangeTitle => 'Sélectionner les dates';

  @override
  String get historyPdfFrom => 'Du';

  @override
  String get historyPdfTo => 'Au';

  @override
  String get historyPdfGenerate => 'Générer le PDF';

  @override
  String get historyPdfDisclaimer =>
      'Ce rapport a été généré par Libreta Dulce. Les données proviennent des enregistrements de l\'utilisateur et ne remplacent pas le jugement médical professionnel. Consultez toujours votre équipe soignante.';

  @override
  String get historyPdfError => 'Erreur lors de la génération du PDF';

  @override
  String get historyPdfEmpty => 'Aucune donnée pour générer le rapport';

  @override
  String get historyExportAccessibility => 'Exporter l\'historique en CSV';

  @override
  String get historyPrevDay => 'Jour précédent';

  @override
  String get historyNextDay => 'Jour suivant';

  @override
  String get historyToday => 'AUJOURD\'HUI';

  @override
  String get historyDailyAccessibility => 'Vue quotidienne';

  @override
  String get historyWeeklyAccessibility => 'Vue hebdomadaire';

  @override
  String get historyLoading => 'Chargement de l\'historique';

  @override
  String historyErrorLoading(String error) {
    return 'Erreur : $error';
  }

  @override
  String get historyNoRecords => 'Aucun enregistrement pour ce jour.';

  @override
  String get historyMustLogin => 'Vous devez vous connecter';

  @override
  String get historyTotalRations => 'Total Rations';

  @override
  String get historyTotalCarbs => 'Total Glucides';

  @override
  String get historyTotalFats => 'Lipides';

  @override
  String get historyTotalProteins => 'Protéines';

  @override
  String get historySubtotal => 'SOUS-TOTAL :';

  @override
  String historyRationsCarbs(String rac, String carbs) {
    return '$rac Rations (${carbs}g HC)';
  }

  @override
  String get historyBolus => 'BOLUS :';

  @override
  String historyBolusUnits(String bolus) {
    return '$bolus unités d\'insuline';
  }

  @override
  String get historyDeleteTitle => 'Supprimer le Repas';

  @override
  String get historyDeleteConfirm =>
      'Êtes-vous sûr de vouloir supprimer cet enregistrement de l\'historique ?';

  @override
  String get historyDeleteButton => 'Supprimer';

  @override
  String get historyCancelButton => 'Annuler';

  @override
  String get historyDeleteSuccess => 'Enregistrement supprimé';

  @override
  String historyDeleteTooltip(String mealType) {
    return 'Supprimer $mealType';
  }

  @override
  String get historyEditButton => 'Modifier';

  @override
  String get historyEditTitle => 'Modifier l\'entrée';

  @override
  String get historyEditSave => 'Enregistrer';

  @override
  String get historyEditSuccess => 'Entrée mise à jour';

  @override
  String get historyEditGramsLabel => 'Grammes';

  @override
  String get historyNoData7Days => 'Aucune donnée dans les 7 derniers jours.';

  @override
  String get historyLast7Days => '7 derniers jours';

  @override
  String get historyGlucoseInRange => 'Dans la cible';

  @override
  String get historyGlucoseHigh => 'Élevée';

  @override
  String get historyGlucoseLow => 'Basse';

  @override
  String historyChartTooltip(String day, String carbs) {
    return '$day\n${carbs}g HC';
  }

  @override
  String get historyExportEmpty => 'Aucune donnée à exporter.';

  @override
  String get historyCsvHeader =>
      'Date,Heure,Type de repas,Aliment,Grammes,Rations,Glucides (g)';

  @override
  String get historyShareSubject => 'Historique Libreta Dulce';

  @override
  String historyExportError(String error) {
    return 'Erreur lors de l\'export : $error';
  }

  @override
  String historyGramsFood(String grams, String name) {
    return '${grams}g de $name';
  }

  @override
  String historyRacShort(String rac) {
    return '$rac Rac.';
  }

  @override
  String get profileNotLoggedIn => 'Non connecté';

  @override
  String profilePhotoAccessibility(String name) {
    return 'Photo de profil de $name';
  }

  @override
  String get profileDefaultName => 'Utilisateur';

  @override
  String get profileAboutTitle => 'À propos de Libreta Dulce';

  @override
  String get profileAboutSubtitle =>
      'Fait avec amour par et pour les diabétiques';

  @override
  String get profileAboutDialogTitle => 'Libreta Dulce';

  @override
  String get profileAboutDialogText =>
      'Bonjour, je suis un développeur indépendant et j\'ai créé cette appli pour aider à gérer les glucides et les rations au quotidien. Si vous avez des suggestions ou trouvez des bugs, n\'hésitez pas à les partager.';

  @override
  String get profileAboutDialogClose => 'Fermer';

  @override
  String get profileInsulinSettings => 'Paramètres d\'Insuline';

  @override
  String get profileInsulinSettingsDesc =>
      'Ratio, facteur de correction et glycémie cible';

  @override
  String get profileLogout => 'Déconnexion';

  @override
  String get profileLogoutConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get profileLogoutCancel => 'Annuler';

  @override
  String get profileLogoutButton => 'Se déconnecter';

  @override
  String get profileLogoutDialogTitle => 'Déconnexion';

  @override
  String get adminTitle => 'Demandes et Panneau Global';

  @override
  String get adminTabRequests => 'Nouvelles Demandes';

  @override
  String get adminTabGlobal => 'Données Globales';

  @override
  String get adminApproved => 'Aliment approuvé et publié';

  @override
  String get adminRejected => 'Demande rejetée';

  @override
  String get adminDeleted => 'Aliment supprimé globalement';

  @override
  String get adminEditTitle => 'Modifier l\'Aliment Global';

  @override
  String get adminNameLabel => 'Nom';

  @override
  String get adminCarbsLabel => 'Glucides pour 100g';

  @override
  String get adminCancelButton => 'Annuler';

  @override
  String get adminSaveButton => 'Enregistrer';

  @override
  String get adminUpdated => 'Aliment mis à jour';

  @override
  String get adminNoRequests =>
      'Tout est bon ! Aucune nouvelle demande d\'aliment en attente.';

  @override
  String get adminNoName => 'Sans nom';

  @override
  String adminCarbsInfo(String carbs) {
    return 'Glucides : ${carbs}g / 100g';
  }

  @override
  String adminUrlInfo(String url) {
    return 'Lien/Info suppl. : $url';
  }

  @override
  String get adminRejectButton => 'Rejeter';

  @override
  String get adminApproveButton => 'Approuver';

  @override
  String get adminEmptyGlobal => 'La base de données globale est vide.';

  @override
  String get adminGlobalFood => 'Aliment global';

  @override
  String get adminEditGlobal => 'Modifier global';

  @override
  String get adminDeleteGlobal => 'Supprimer l\'aliment global';

  @override
  String get adminDeleteConfirm => 'Supprimer l\'aliment ?';

  @override
  String get adminDeleteWarning =>
      'Cela le retirera de la base de données publique. Les utilisateurs ne pourront plus le rechercher.';

  @override
  String get adminDeleteButton => 'Supprimer';

  @override
  String get adminLoadingRequests => 'Chargement des demandes';

  @override
  String get globalSearch => 'Rechercher dans la base globale...';

  @override
  String get globalLoading => 'Chargement des aliments globaux';

  @override
  String get globalNoResults => 'Aucun aliment trouvé.';

  @override
  String get globalGlobalFood => 'Aliment global';

  @override
  String get globalCopyToMyFoods => 'Copier dans Mes Aliments';

  @override
  String get globalSuggestProduct => 'Suggérer un Produit';

  @override
  String get globalScanning => 'Recherche OpenFoodFacts...';

  @override
  String get globalFound => 'Produit trouvé !';

  @override
  String get globalNotFound => 'Produit introuvable';

  @override
  String get globalRequestTitle => 'Nouvel aliment';

  @override
  String get globalRequestDesc =>
      'Votre demande sera examinée par un humain avant d\'être ajoutée à la base de données globale.';

  @override
  String get globalRequestName => 'Nom du produit';

  @override
  String get globalRequestBrand => 'Marque ou Description';

  @override
  String get globalRequestCarbs => 'Glucides pour 100g';

  @override
  String get globalRequestUrl => 'Lien du produit (Optionnel)';

  @override
  String get globalRequestCancel => 'Annuler';

  @override
  String get globalRequestSent => 'Demande envoyée. Merci !';

  @override
  String get globalRequestSend => 'Envoyer la Demande';

  @override
  String globalAddedToMyFoods(String name) {
    return '$name ajouté à vos aliments';
  }

  @override
  String get globalScanTooltip => 'Scanner le code-barres';

  @override
  String get globalNotFoundDB => 'Produit introuvable dans la base de données';

  @override
  String get globalConnectionError => 'Erreur de connexion';

  @override
  String globalErrorFirebase(String error) {
    return 'Erreur Firebase : $error';
  }

  @override
  String get serviceError => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get foodsAddTitle => 'Ajouter un aliment';

  @override
  String get foodsScanTooltip => 'Scanner le code-barres';

  @override
  String get foodsNameLabel => 'Nom (ex. Pomme)';

  @override
  String get foodsBrandLabel => 'Marque ou Desc. (Optionnel)';

  @override
  String get foodsCarbsLabel => 'Glucides pour 100g *';

  @override
  String get foodsCarbsSuffix => 'g';

  @override
  String get foodsKcalLabel => 'Kcal';

  @override
  String get foodsProteinLabel => 'Protéines';

  @override
  String get foodsFatLabel => 'Lipides';

  @override
  String get foodsCancel => 'Annuler';

  @override
  String get foodsSave => 'Enregistrer';

  @override
  String get foodsNameRequired => 'Le nom de l\'aliment est requis.';

  @override
  String get foodsCarbsRequired => 'Les glucides pour 100g sont requis.';

  @override
  String get foodsCarbsInvalid =>
      'La valeur des glucides n\'est pas un nombre valide.';

  @override
  String get foodsSearch => 'Chercher un aliment...';

  @override
  String get foodsMustLogin => 'Vous devez vous connecter';

  @override
  String get foodsLoadingError =>
      'Erreur lors du chargement de la base de données.';

  @override
  String get foodsEmpty =>
      'Vous n\'avez pas encore d\'aliments enregistrés.\nAjoutez votre premier !';

  @override
  String foodsDeleteConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer \"$name\" ?';
  }

  @override
  String get foodsAddToFavorites => 'Ajouter aux favoris';

  @override
  String get foodsRemoveFromFavorites => 'Retirer des favoris';

  @override
  String foodsDeleteTooltip(String name) {
    return 'Supprimer $name';
  }

  @override
  String get foodsPhotoAdd => 'Ajouter une photo';

  @override
  String get foodsPhotoRemove => 'Supprimer la photo';

  @override
  String get foodsPhotoCamera => 'Appareil photo';

  @override
  String get foodsPhotoGallery => 'Galerie';

  @override
  String get foodsDetailTitle => 'Valeurs pour 100g :';

  @override
  String foodsDetailCarbs(String value) {
    return 'Glucides : ${value}g';
  }

  @override
  String foodsDetailCalories(String value) {
    return 'Calories : ${value}kcal';
  }

  @override
  String foodsDetailProtein(String value) {
    return 'Protéines : ${value}g';
  }

  @override
  String foodsDetailFat(String value) {
    return 'Lipides : ${value}g';
  }

  @override
  String get foodsDetailClose => 'Fermer';

  @override
  String get foodsNewFood => 'Nouvel Aliment';

  @override
  String get foodsFavoriteAccessibility => 'Favori';

  @override
  String get foodsFoodAccessibility => 'Aliment';

  @override
  String get foodsSearchAccessibility => 'Aliment global';

  @override
  String get insulinTitle => 'Paramètres d\'Insuline';

  @override
  String get insulinDesc =>
      'Ces valeurs sont personnelles et privées. Les configurer permet à l\'appli de calculer le bolus d\'insuline recommandé.';

  @override
  String get insulinRatioTitle => 'Ratio d\'insuline (unités par ration)';

  @override
  String get insulinRatioBase => 'Ratio de base *';

  @override
  String get insulinRatioHint => 'Ex. : 1,5';

  @override
  String get insulinRatioSuffix => 'unités / ration';

  @override
  String get insulinRatioRequired => 'Le ratio de base est requis';

  @override
  String get insulinInvalidNumber => 'Saisissez un nombre valide';

  @override
  String get insulinMealRatios => 'Ratios spécifiques par repas (optionnel)';

  @override
  String get insulinFactorTitle => 'Facteur de correction';

  @override
  String get insulinFactorLabel => 'Facteur de correction *';

  @override
  String get insulinFactorHint => 'Ex. : 40';

  @override
  String get insulinFactorSuffix => 'mg/dL par unité';

  @override
  String get insulinFactorRequired => 'Le facteur de correction est requis';

  @override
  String get insulinMustBePositive => 'Doit être supérieur à 0';

  @override
  String calcHypoWarning(String value) {
    return 'Glycémie basse ($value). Traite d\'abord l\'hypoglycémie et vérifie si tu dois faire le bolus.';
  }

  @override
  String calcIobLine(String iob, String applied) {
    return 'Insuline active : $iob U · déduite de la correction : $applied U';
  }

  @override
  String get insulinIobTitle => 'Insuline active et alertes';

  @override
  String get insulinIobEnabled => 'Déduire l\'insuline active de la correction';

  @override
  String get insulinIobEnabledDesc =>
      'Utilise les bolus enregistrés dans l\'app. Les bolus non enregistrés ne sont pas pris en compte.';

  @override
  String get insulinDurationLabel => 'Durée d\'action de l\'insuline';

  @override
  String get insulinDurationSuffix => 'heures';

  @override
  String get insulinHypoThresholdLabel => 'Seuil d\'hypoglycémie';

  @override
  String get insulinHypoThresholdDesc =>
      'En dessous de cette valeur, la calculatrice affiche une alerte.';

  @override
  String get calcChooseMealTypeForBolus =>
      'Choisis le type de repas pour calculer le bolus avec son ratio';

  @override
  String get calcSettingsImplausible =>
      'Ton objectif ou ton facteur de correction semblent être dans une autre unité. Vérifie les réglages avant d\'utiliser le bolus.';

  @override
  String insulinOutOfRange(String min, String max) {
    return 'Valeur hors limites ($min–$max)';
  }

  @override
  String get insulinFactorSuffixMmol => 'mmol/L par U';

  @override
  String get insulinGlucoseTargetTitle => 'Glycémie cible *';

  @override
  String get insulinGlucoseTargetLabel => 'Glycémie cible *';

  @override
  String get insulinGlucoseTargetHint => 'Ex. : 100';

  @override
  String get insulinGlucoseTargetSuffix => 'mg/dL';

  @override
  String get insulinGlucoseTargetRequired => 'La glycémie cible est requise';

  @override
  String get insulinHalfUnits => 'Stylo demi-unités';

  @override
  String get insulinHalfUnitsDesc =>
      'Permet des doses par incréments de 0,5 unité';

  @override
  String get insulinRoundDown => 'Arrondir le bolus à l\'inférieur';

  @override
  String get insulinRoundDownDesc =>
      'Tronque le bolus au lieu d\'arrondir au plus proche. Utile si vous dosez par paliers (ex. : 1 unité par 50 mg/dL)';

  @override
  String get insulinSaving => 'Enregistrement...';

  @override
  String get insulinSave => 'Enregistrer les Paramètres';

  @override
  String get insulinSaved => 'Paramètres d\'insuline enregistrés';

  @override
  String get insulinOptionalHint =>
      'Laissez vide pour utiliser le ratio de base';

  @override
  String get foodSearchTitle => 'Chercher un Aliment';

  @override
  String get foodSearchClose => 'Fermer la recherche';

  @override
  String get foodSearchHint => 'Ex. Pomme, pain, riz...';

  @override
  String get foodSearchEmptyList =>
      'Vous n\'avez pas encore d\'aliments dans votre liste.';

  @override
  String foodSearchNoResults(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String get barcodeTitle => 'Scanner le code-barres';

  @override
  String get barcodeScannedFood => 'Aliment scanné';

  @override
  String get confirmDeleteTitle => 'Confirmer la suppression';

  @override
  String get confirmDeleteCancel => 'Annuler';

  @override
  String get confirmDeleteButton => 'Supprimer';

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateDownload => 'Télécharger';

  @override
  String get updateDownloading => 'Téléchargement de la mise à jour...';

  @override
  String get updateError =>
      'Échec du téléchargement. Visitez github.com/PokeSer/libretadulce/releases';

  @override
  String get updateWhatIsNew => 'Nouveautés';

  @override
  String get profileThemeLabel => 'Thème de l\'app';

  @override
  String get profileThemeSystem => 'Système';

  @override
  String get profileThemeLight => 'Clair';

  @override
  String get profileThemeDark => 'Sombre';

  @override
  String get profileSettingsSectionApp => 'Application';

  @override
  String get profileSettingsSectionHealth => 'Santé';

  @override
  String get profileSettings => 'Paramètres';

  @override
  String get insulinGlucoseUnit => 'Unité de glycémie';

  @override
  String get insulinGlucoseUnitDesc => 'Basculer entre mg/dL et mmol/L';

  @override
  String get insulinGlucoseUnitLabel => 'Utiliser mmol/L au lieu de mg/dL';

  @override
  String get calcTabGrams => 'Grammes';

  @override
  String get calcTabRations => 'Rations';

  @override
  String get photoTitle => 'Analyser la photo de l\'assiette';

  @override
  String get photoTakeButton => 'Prendre une photo de l\'assiette';

  @override
  String get photoAnalyzing => 'Analyse IA en cours...';

  @override
  String get photoAnalyzingHint =>
      'L\'IA identifie les aliments et estime les valeurs nutritionnelles';

  @override
  String get photoNoFoodDetected =>
      'Impossible d\'analyser la photo. Essayez une image plus nette avec un bon éclairage.';

  @override
  String photoError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get photoRetry => 'Réessayer';

  @override
  String get photoEmptyHint =>
      'Prenez une photo de votre assiette pour l\'analyse IA';

  @override
  String get photoEmptySubtitle =>
      'L\'IA identifiera les aliments, estimera les portions et calculera les valeurs nutritionnelles';

  @override
  String get photoResultsTitle => 'Aliments détectés';

  @override
  String get photoResultsHint =>
      'Ajustez les grammes si nécessaire et ajoutez à l\'assiette';

  @override
  String get photoConfidence => 'confiance';

  @override
  String get photoAddButton => 'Ajouter';

  @override
  String photoAddToPlate(String name) {
    return 'Ajouter $name à l\'assiette';
  }

  @override
  String get photoDone => 'Terminé';

  @override
  String get photoGramsLabel => 'Grammes';

  @override
  String get photoNoNutrition => 'Pas de données nutritionnelles';

  @override
  String get photoCameraButton => 'Analyser l\'assiette avec l\'IA';

  @override
  String get photoApiKeyMissing =>
      'Pour utiliser l\'analyse IA, vous avez besoin d\'une clé API. Configurez-la dans les paramètres.';

  @override
  String get photoConfigureKey => 'Aller aux paramètres';

  @override
  String get photoPrivacyTitle => 'Confidentialité';

  @override
  String get photoPrivacyText =>
      'La photo de votre assiette sera envoyée au fournisseur d\'IA choisi dans les paramètres pour analyse. Consultez la politique de confidentialité de votre fournisseur. Acceptez-vous ?';

  @override
  String get photoPrivacyCancel => 'Annuler';

  @override
  String get photoPrivacyAccept => 'Accepter';

  @override
  String get photoTipTitle => 'Conseil pour une meilleure photo';

  @override
  String get photoTipBody =>
      'Pour de meilleurs résultats, gardez une distance appropriée de l\'assiette et assurez-vous que tous les aliments sont visibles. Une vue du dessus avec un bon éclairage fonctionne le mieux.';

  @override
  String get photoTipChecklist =>
      '• Montrez l\'assiette entière\n• Bon éclairage naturel\n• Distance d\'environ 30-40 cm\n• Aucun autre objet autour';

  @override
  String get photoTipCancel => 'Annuler';

  @override
  String get photoTipContinue => 'Compris, prendre photo';

  @override
  String get photoTipDontShowAgain => 'Ne plus afficher ce conseil';

  @override
  String get photoGalleryButton => 'Choisir depuis la galerie';

  @override
  String get photoAiNotesTitle => 'Note sur cette assiette';

  @override
  String get photoDisclaimerTitle => 'Valeurs estimées par IA';

  @override
  String get photoDisclaimerText =>
      'Ces valeurs sont des approximations générées par IA. Pour un comptage précis des glucides, utilisez toujours une balance de cuisine et vérifiez les étiquettes nutritionnelles.';

  @override
  String get photoAddFoodsTitle => 'Ajoutez chaque aliment à votre assiette :';

  @override
  String get photoTableFood => 'Aliment';

  @override
  String get photoTableGrams => 'Grammes';

  @override
  String get photoTableCarbs => 'Glucides';

  @override
  String get photoTableRations => 'Rations';

  @override
  String get photoTableGI => 'IG';

  @override
  String get photoTableProtein => 'Protéines';

  @override
  String get photoTableFat => 'Lipides';

  @override
  String get photoTableFiber => 'Fibres';

  @override
  String get photoTableTotal => 'TOTAL';

  @override
  String get photoAddAllToPlate => 'Tout ajouter à l\'assiette';

  @override
  String get photoAllAdded => 'Tout ajouté';

  @override
  String get photoAddedToPlate => 'Ajouté';

  @override
  String get photoBolusTitle => 'Bolus d\'insuline estimé';

  @override
  String photoBolusEstimation(String units, String carbs) {
    return 'Selon vos réglages, pour ${carbs}g de glucides vous auriez besoin de $units d\'insuline. N\'oubliez pas que ce calcul n\'inclut pas la correction glycémique.';
  }

  @override
  String get photoBolusReminder =>
      'Ceci est une estimation. Vérifiez toujours votre glycémie actuelle pour appliquer la correction nécessaire et consultez votre médecin pour toute question sur votre traitement.';

  @override
  String get profileAiProviderPickerTitle => 'Fournisseur d\'IA';

  @override
  String get profileAiProviderGemini => 'Gemini (Google)';

  @override
  String get profileAiProviderGroq => 'Groq';

  @override
  String get profileAiProviderOpenRouter => 'OpenRouter';

  @override
  String get profileAiProviderOpenAI => 'OpenAI';

  @override
  String get profileAiProviderCustom => 'Personnalisé';

  @override
  String get profileAiProviderCustomDesc =>
      'Tout service compatible avec l\'API OpenAI';

  @override
  String profileAiProviderAt(String url) {
    return 'Obtenez votre clé sur $url';
  }

  @override
  String get profileAiModelPickerTitle => 'Modèle d\'IA';

  @override
  String get profileAiModelNone => 'Non sélectionné';

  @override
  String get profileAiModelFetching => 'Récupération des modèles...';

  @override
  String get profileAiModelFetchError =>
      'Impossible de récupérer la liste des modèles';

  @override
  String get profileAiModelManualLabel => 'Identifiant du modèle';

  @override
  String get profileAiModelManualHint =>
      'Saisissez l\'identifiant exact (ex. llama3.2)';

  @override
  String get profileAiModelVisionHint =>
      'L\'analyse de photos nécessite un modèle avec vision';

  @override
  String get profileAiModelSaved => 'Modèle enregistré';

  @override
  String get profileAiKeyLabel => 'Clé API';

  @override
  String profileAiKeyHint(String url) {
    return 'Collez ici votre clé API $url';
  }

  @override
  String get profileAiKeyHintCustom => 'Collez votre clé API ici';

  @override
  String get profileAiKeySaved => 'Clé API enregistrée';

  @override
  String get profileAiCustomUrlLabel => 'URL de base personnalisée';

  @override
  String get profileAiCustomUrlHint => 'ex. http://localhost:1234/v1';

  @override
  String get historyAiAnalyzeButton => 'Analyser avec l\'IA';

  @override
  String get historyAiAnalyzing => 'Analyse du repas...';

  @override
  String get historyAiGlycemicProfile => 'Profil glycémique';

  @override
  String get historyAiGlycemicHigh => 'ÉLEVÉ';

  @override
  String get historyAiGlycemicMedium => 'MODÉRÉ';

  @override
  String get historyAiGlycemicLow => 'FAIBLE';

  @override
  String get historyAiInsulinTiming => 'Timing de l\'insuline';

  @override
  String get historyAiTips => 'Conseils';

  @override
  String get historyAiPostMeal => 'Après le repas';

  @override
  String get historyAiDeleteAnalysis => 'Supprimer l\'analyse';

  @override
  String get historyAiError => 'Analyse échouée. Veuillez réessayer.';

  @override
  String get historyAiNoKey =>
      'Configurez votre clé API dans les paramètres pour utiliser cette fonction.';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get aiErrorNoApiKey =>
      'Aucune clé API configurée. Ajoutez-en une dans les paramètres.';

  @override
  String get aiErrorImageTooLarge =>
      'Image trop grande. Utilisez une photo plus petite.';

  @override
  String get aiErrorInvalidApiKey =>
      'Clé API non valide. Vérifiez votre clé dans les paramètres.';

  @override
  String get aiErrorQuotaExceeded =>
      'Limite quotidienne de requêtes atteinte. Réessayez demain.';

  @override
  String get aiErrorNoModelAccess =>
      'Votre clé API n\'a pas accès à ce modèle. Consultez le portail de votre fournisseur.';

  @override
  String get aiErrorModelNotSelected =>
      'Sélectionnez un modèle d\'IA dans les paramètres.';

  @override
  String get aiErrorServiceUnavailable =>
      'Service temporairement indisponible. Réessayez dans un instant.';

  @override
  String get aiErrorTimeout =>
      'L\'analyse prend trop de temps. Veuillez réessayer.';

  @override
  String get aiErrorNetwork =>
      'Erreur réseau. Vérifiez votre connexion et réessayez.';

  @override
  String get aiErrorBlockedContent =>
      'La photo n\'a pas pu être analysée. Assurez-vous qu\'elle montre de la nourriture, pas des personnes ni du contenu sensible.';

  @override
  String get aiErrorNoFood =>
      'Aucun aliment détecté. Essayez une photo plus nette de l\'assiette entière vue de dessus.';

  @override
  String get aiErrorCouldNotProcess =>
      'Impossible de traiter le résultat. Réessayez avec une photo plus nette.';

  @override
  String get aiErrorEmptyResponse =>
      'Aucune réponse reçue. Veuillez réessayer.';

  @override
  String get aiErrorUnknown =>
      'Une erreur s\'est produite. Veuillez réessayer.';
}
