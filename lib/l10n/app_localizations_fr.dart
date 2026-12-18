// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Openshelf';

  @override
  String errorPrefix(String message) {
    return 'Erreur: $message';
  }

  @override
  String errorGeneric(String error) {
    return 'Erreur: $error';
  }

  @override
  String criticalStartError(String error) {
    return 'Erreur lors du démarrage de l\'application: $error';
  }

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navShelves => 'Étagères';

  @override
  String get navStats => 'Statistiques';

  @override
  String get libraryTitle => 'Bibliothèque';

  @override
  String get libraryEmpty => 'Votre bibliothèque est vide';

  @override
  String get libraryEmptyHint => 'Quel sera votre premier livre?';

  @override
  String get libraryAddFirstBook => 'Ajouter un premier livre';

  @override
  String get libraryNoResults => 'Aucun résultat';

  @override
  String get libraryNoResultsHint => 'Essayez d\'autres filtres';

  @override
  String get addBook => 'Ajouter un livre';

  @override
  String get displaySettings => 'Montrer dans la bibliothèque';

  @override
  String get displaySettingsDragHint => 'Faites glisser pour réorganiser';

  @override
  String get settingsButton => 'Paramètres';

  @override
  String get fieldAuthor => 'Auteur';

  @override
  String get fieldPublisher => 'Éditeur';

  @override
  String get fieldYear => 'Année de publication';

  @override
  String get fieldRating => 'Note';

  @override
  String get fieldTags => 'Étiquettes';

  @override
  String get fieldReadingProgress => 'Progrès de lecture';

  @override
  String get fieldStatusChip => 'Badge d\'état';

  @override
  String get searchHint => 'Recherche par titre...';

  @override
  String get filterAuthor => 'Auteur';

  @override
  String get filterIsbn => 'ISBN';

  @override
  String get filterPublisher => 'Éditeur';

  @override
  String get filterCollection => 'Collection';

  @override
  String get filterImprintLabel => 'Maison d\'édition';

  @override
  String imprintBookCount(int count) {
    return '$count livres';
  }

  @override
  String get filterTagsLabel => 'Catégories';

  @override
  String get done => 'OK';

  @override
  String get loading => 'Chargement...';

  @override
  String get loadingImport => 'Import de livres, veuillez patienter...';

  @override
  String get loadingExport => 'Export de livres, veuillez patienter...';

  @override
  String get exportProgressData => 'Export de données...';

  @override
  String get exportProgressMedia => 'Archivage des médias...';

  @override
  String get exportProgressCompress => 'Compression de la sauvegarde...';

  @override
  String get exportProgressFinalize => 'Ouverture du menu de partage...';

  @override
  String exportSaveSuccess(String path) {
    return 'Sauvegarde enregistrée dans $path';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Sauvegarder';

  @override
  String get delete => 'Supprimer';

  @override
  String get create => 'Créer';

  @override
  String get edit => 'Éditer';

  @override
  String get duplicate => 'Dupliquer';

  @override
  String get photo => 'Photo';

  @override
  String get url => 'URL';

  @override
  String get download => 'Télécharger';

  @override
  String get retry => 'Réessayer';

  @override
  String get share => 'Partager';

  @override
  String get saveToDevice => 'Enregistrer sur l\'appareil';

  @override
  String get addBookModalTitle => 'Ajouter un livre';

  @override
  String get addBookModalSubtitle =>
      'Choisissez comment vous souhaitez ajouter votre livre';

  @override
  String get addManually => 'Ajouter manuellement';

  @override
  String get addManuallySubtitle => 'Remplissez les données vous-même';

  @override
  String get searchBook => 'Rechercher un livre';

  @override
  String get searchBookSubtitle => 'Par titre, auteur ou ISBN';

  @override
  String get scanBarcode => 'Scanner un code-barres';

  @override
  String get scanBarcodeSubtitle => 'Pointez l\'appareil photo vers l\'ISBN';

  @override
  String get scanIsbnText => 'Scanner le numéro ISBN';

  @override
  String get scanIsbnTextSubtitle => 'Pointez vers le numéro imprimé';

  @override
  String get scanIsbnSelect => 'Appuyez sur un ISBN pour le sélectionner';

  @override
  String get scanOcrHoldMessage => 'Maintenez l\'image quelques secondes...';

  @override
  String get scanBarcodePermission =>
      'L\'autorisation de l\'appareil photo est requise pour scanner des codes';

  @override
  String get scanBatch => 'Scanner par lot';

  @override
  String get scanBatchSubtitle => 'Scannez plusieurs livres à la suite';

  @override
  String get searchHistoryTitle => 'Historique des recherches et scans';

  @override
  String get searchHistorySubtitle =>
      'Voir les recherches passées et les scans échoués/hors ligne';

  @override
  String get searchHistoryEmpty =>
      'Aucun historique de recherche ou de scan pour le moment';

  @override
  String get searchHistoryClear => 'Effacer l\'historique';

  @override
  String get searchHistoryTypeBarcode => 'Scan de code-barres';

  @override
  String get searchHistoryTypeBatch => 'Scan par lot';

  @override
  String get searchHistoryTypeText => 'Recherche textuelle';

  @override
  String get searchHistoryStatusSuccess => 'SUCCÈS';

  @override
  String get searchHistoryStatusFailed => 'ÉCHEC';

  @override
  String get searchHistoryStatusPending => 'EN ATTENTE';

  @override
  String get searchHistorySaved => 'Enregistré dans l\'historique';

  @override
  String get scanModeBarcode => 'Code-barres';

  @override
  String get scanModeIsbn => 'Numéro ISBN';

  @override
  String get bookFormNewTitle => 'Nouveau livre';

  @override
  String get bookFormEditTitle => 'Modifier le livre';

  @override
  String get tabMain => 'Principal';

  @override
  String get tabDetails => 'Détails';

  @override
  String get fieldTitle => 'Titre';

  @override
  String get fieldSubtitle => 'Sous-titre';

  @override
  String get fieldDescription => 'Synopsis';

  @override
  String get fieldIsbn => 'ISBN';

  @override
  String get fieldLanguage => 'Langue';

  @override
  String get fieldIsTranslation => 'Est-ce une traduction?';

  @override
  String get fieldOriginalTitle => 'Titre original';

  @override
  String get fieldOriginalLanguage => 'Langue originale';

  @override
  String get fieldTranslator => 'Traducteur';

  @override
  String get fieldReads => 'Lectures';

  @override
  String get fieldCopies => 'Exemplaires';

  @override
  String get fieldTotalPages => 'Nombre total de pages';

  @override
  String get fieldTotalBooks => 'Nombre total de livres';

  @override
  String get fieldCurrentPage => 'Page actuelle';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldCollection => 'Collection / Série';

  @override
  String get fieldCollectionNumber => 'Numéro dans la collection';

  @override
  String get sectionBasicInfo => 'Informations de base';

  @override
  String get sectionCategories => 'Catégories';

  @override
  String get sectionReadingStatus => 'État de lecture';

  @override
  String get sectionFormat => 'Format';

  @override
  String get sectionRating => 'Note';

  @override
  String get sectionImprint => 'Maison d\'édition';

  @override
  String get coverPickPhoto => 'Photo';

  @override
  String get coverPickUrl => 'URL';

  @override
  String get coverSearch => 'Rechercher';

  @override
  String get coverUrlDialogTitle => 'URL de la couverture';

  @override
  String get coverUrlHint => 'https://exemple.com/couverture.jpg';

  @override
  String get coverDownloadError => 'Impossible de télécharger l\'image';

  @override
  String get imageProcessError => 'Impossible de traiter l\'image';

  @override
  String get imageProcessing => 'Traitement de l\'image...';

  @override
  String get imagePreparing => 'Préparation de l\'image...';

  @override
  String get imageOptimizing => 'Optimisation de l\'image...';

  @override
  String get cropCoverTitle => 'Recadrer la couverture';

  @override
  String get cropImprintTitle => 'Recadrer le logo';

  @override
  String get tagSearchOrCreate => 'Rechercher ou créer une catégorie';

  @override
  String get tagCreateHint =>
      'Écrivez et appuyez sur Entrée para ajouter ou créer';

  @override
  String get tagNoCategories => 'Aucune catégorie créée pour le moment';

  @override
  String get imprintSearch => 'Rechercher une maison d\'édition';

  @override
  String get requiredField => 'Champ obligatorio';

  @override
  String get statusWantToRead => 'À lire';

  @override
  String get statusReading => 'En cours de lecture';

  @override
  String get statusRead => 'Lu';

  @override
  String get statusAbandoned => 'Abandonné';

  @override
  String get statusPaused => 'En pause';

  @override
  String get ownershipStatusBought => 'Acheté';

  @override
  String get ownershipStatusGifted => 'Offert';

  @override
  String get ownershipStatusBorrowed => 'Emprunté';

  @override
  String get ownershipStatusReturned => 'Rendu';

  @override
  String get ownershipStatusSold => 'Vendu';

  @override
  String get ownershipStatusOther => 'Autre';

  @override
  String get formatPaperback => 'Poche';

  @override
  String get formatHardcover => 'Relié';

  @override
  String get formatLeatherbound => 'Cuir';

  @override
  String get formatRustic => 'Broché';

  @override
  String get formatDigital => 'Numérique';

  @override
  String get formatOther => 'Autre';

  @override
  String get bookDetailNotFound => 'Livre non trouvé';

  @override
  String get bookDetailPagePickerTitle => 'Page actuelle';

  @override
  String get bookDetailNotesTitle => 'Notes personnelles';

  @override
  String get bookDetailNotesHint => 'Écrivez vos notes ici...';

  @override
  String get bookDetailNotesEmpty => 'Appuyez pour ajouter des notes...';

  @override
  String get bookDetailDeleteTitle => 'Supprimer le livre';

  @override
  String bookDetailDeleteConfirm(String title) {
    return 'Supprimer \"$title\"? Cette action est irréversible.';
  }

  @override
  String get bookDetailDuplicateTitle => 'Dupliquer le livre';

  @override
  String bookDetailDuplicateConfirm(String title) {
    return 'Voulez-vous créer une copie exacte de \"$title\"?';
  }

  @override
  String get bookDetailNewReadingWholeBook => 'Tout le livre';

  @override
  String get bookDetailNewReadingWholeBookDescription =>
      'Une relecture complète sera enregistrée à partir d\'aujourd\'hui.';

  @override
  String get bookDetailNewReadingSections => 'Sections';

  @override
  String bookDetailNewReadingSectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sections',
      one: '1 section',
    );
    return '$_temp0';
  }

  @override
  String bookDetailNewReadingReadCount(Object count) {
    return 'Lu ${count}x';
  }

  @override
  String get bookDetailNewReadingSelectSections =>
      'Sélectionner les sections à relire';

  @override
  String get bookDetailStartNewReadingPrompt =>
      'Voulez-vous commencer une nouvelle lecture?';

  @override
  String get bookDetailStartNewReadingTitle => 'Nouvelle lecture';

  @override
  String get bookDetailStartNewReadingButton =>
      'Commencer une nouvelle lecture';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get bookDetailDeleteReadPrompt =>
      'Supprimer la dernière lecture en cours? Les dates de cette session seront perdues.';

  @override
  String get bookDetailReadHistoryTitle => 'HISTORIQUE DES LECTURES';

  @override
  String get bookDetailReadOngoing => 'en cours';

  @override
  String bookDetailReadNumber(int number) {
    return 'Lecture $number';
  }

  @override
  String bookDetailReadEditDialogTitle(Object number) {
    return 'Modifier la lecture $number';
  }

  @override
  String get bookDetailReadDeleteConfirm =>
      'Supprimer cette entrée de l\'historique?';

  @override
  String get bookDetailReadNumberLabel => 'Numéro de lecture';

  @override
  String get bookDetailFieldPages => 'PAGES';

  @override
  String get bookDetailFieldCategories => 'CATÉGORIES';

  @override
  String get bookDetailFieldFormat => 'Format';

  @override
  String get bookDetailFieldRating => 'NOTE';

  @override
  String get bookDetailFieldImprintSection => 'MAISON D\'ÉDITION';

  @override
  String get bookDetailFieldPersonalNotes => 'NOTES PERSONNELLES';

  @override
  String get bookDetailFieldAdded => 'Ajouté';

  @override
  String get bookDetailFieldStarted => 'Début de lecture';

  @override
  String get bookDetailFieldFinished => 'Fin de lecture';

  @override
  String get fieldOwnershipStatus => 'État de propriété';

  @override
  String get ownershipHistoryTitle => 'HISTORIQUE DE PROPRIÉTÉ';

  @override
  String get ownershipLogEmpty => 'Aucun événement de propriété enregistré.';

  @override
  String get ownershipEventPerson => 'Personne / Qui';

  @override
  String get ownershipEventDate => 'Date';

  @override
  String get ownershipEventNotes => 'Notes';

  @override
  String pageProgress(String current, String total, String percent) {
    return '$current / $total p. · $percent%';
  }

  @override
  String pageProgressShort(String current, String total) {
    return '$current / $total';
  }

  @override
  String pageSuffix(int count) {
    return '$count p.';
  }

  @override
  String get pagesLabel => 'pages';

  @override
  String get shelvesTitle => 'Étagères';

  @override
  String get shelvesSectionByStatus => 'Par état';

  @override
  String get shelvesSectionMine => 'Étagères';

  @override
  String get shelvesSectionManagement => 'Gestion';

  @override
  String get shelfAllBooks => 'Tous les livres';

  @override
  String get shelfReading => 'En cours de lecture';

  @override
  String get shelfRead => 'Lus';

  @override
  String booksReadProgress(int readCount, int totalCount) {
    return '$readCount / $totalCount livres lus';
  }

  @override
  String get shelfWantToRead => 'À lire';

  @override
  String get shelfAbandoned => 'Abandonnés';

  @override
  String get shelfPaused => 'En pause';

  @override
  String get shelfNewTooltip => 'Nouvelle étagère';

  @override
  String get shelfEmpty => 'Vous n\'avez pas d\'étagères personnalisées';

  @override
  String get shelfEmptySubtitle =>
      'Organisez vos lectures comme vous le souhaitez';

  @override
  String get shelvesAddFirstShelf => 'Créer une étagère';

  @override
  String get shelfBooksEmpty => 'Aucun livre dans cette étagère';

  @override
  String get shelfBooksEmptyHint =>
      'Les livres correspondant à ses critères apparaîtront ici.';

  @override
  String get shelfStatusBooksEmpty => 'Il n\'y a pas de livres ici';

  @override
  String get shelfFormNew => 'Nouvelle étagère';

  @override
  String get shelfFormEdit => 'Modifier l\'étagère';

  @override
  String get shelfFormNameLabel => 'Nom de l\'étagère';

  @override
  String get collectionNameLabel => 'Nom de la collection';

  @override
  String get shelfFormSectionStatus => 'État de lecture';

  @override
  String get shelfFormSectionTitle => 'Titre';

  @override
  String get shelfFormSectionAuthor => 'Auteur';

  @override
  String get shelfFormSectionPublisher => 'Éditeur';

  @override
  String get shelfFormSectionIsbn => 'ISBN';

  @override
  String get shelfFormSectionCollection => 'Collection';

  @override
  String get shelfFormSectionCategories => 'Catégories';

  @override
  String get shelfFormSectionImprint => 'Maison d\'édition';

  @override
  String get shelfFormHintTitle => 'Rechercher dans le titre';

  @override
  String get shelfFormHintAuthor => 'Nom de l\'auteur';

  @override
  String get shelfFormHintPublisher => 'Nom de l\'éditeur';

  @override
  String get shelfFormHintIsbn => 'ISBN';

  @override
  String get shelfFormHintCollection => 'Nom de la collection';

  @override
  String get shelfFormStatusAny => 'N\'importe lequel';

  @override
  String get shelfOptionEdit => 'Modifier l\'étagère';

  @override
  String get shelfOptionDelete => 'Supprimer';

  @override
  String get shelfStatusLabelReading => 'En cours de lecture';

  @override
  String get shelfStatusLabelRead => 'Lus';

  @override
  String get shelfStatusLabelWantToRead => 'À lire';

  @override
  String get shelfStatusLabelAbandoned => 'Abandonnés';

  @override
  String get shelfStatusLabelPaused => 'En pause';

  @override
  String get managementCategories => 'Catégories';

  @override
  String get managementCategoryCount => 'Nb de livres';

  @override
  String get managementImprints => 'Maisons d\'édition';

  @override
  String get managementCollections => 'Collections';

  @override
  String get managementCategoryCloudCurve => 'Courbe algorithmique (Livres)';

  @override
  String get tagNone => 'Aucune catégorie pour le moment';

  @override
  String get tagNoneSubtitle =>
      'Les catégories vous aident à trouver des livres et à construire une carte mentale de votre bibliothèque';

  @override
  String get categoriesAddFirst => 'Nouvelle catégorie';

  @override
  String get tagNew => 'Nouvelle catégorie';

  @override
  String get tagNewDialogTitle => 'Nouvelle catégorie';

  @override
  String get tagNameLabel => 'Nom';

  @override
  String get tagColorLabel => 'Couleur';

  @override
  String get tagDeleteTitle => 'Supprimer la catégorie';

  @override
  String tagDeleteConfirm(String name) {
    return 'Supprimer \"$name\"?';
  }

  @override
  String get imprintNone => 'Aucune maison d\'édition pour le moment';

  @override
  String get imprintNoneSubtitle =>
      'Regroupez vos livres par éditeurs ou leurs marques';

  @override
  String get imprintsAddFirst => 'Ajouter une maison d\'édition';

  @override
  String get imprintNew => 'Nouvelle maison d\'édition';

  @override
  String get imprintNewDialogTitle => 'Nouvelle maison d\'édition';

  @override
  String get imprintEditDialogTitle => 'Modifier la maison d\'édition';

  @override
  String get imprintNameLabel => 'Nom de la maison d\'édition';

  @override
  String get imprintAddImageHint => 'Appuyez pour ajouter une image';

  @override
  String get imprintChangeImageHint => 'Appuyez pour changer l\'image';

  @override
  String get imprintUrlDialogTitle => 'URL de l\'image';

  @override
  String get imprintUrlHint => 'https://exemple.com/image.jpg';

  @override
  String get imprintDeleteTitle => 'Supprimer la maison d\'édition';

  @override
  String imprintDeleteConfirm(String name) {
    return 'Supprimer \"$name\"?';
  }

  @override
  String get imprintNoImprints => 'Aucune maison d\'édition créée';

  @override
  String get collectionNone => 'Aucune collection pour le moment';

  @override
  String get collectionNoneSubtitle =>
      'Créez des collections et organisez vos livres';

  @override
  String get collectionsAddFirst => 'Nouvelle collection';

  @override
  String get collectionDeleteTitle => 'Supprimer la collection';

  @override
  String collectionDeleteConfirm(String name) {
    return 'Supprimer \"$name\"?';
  }

  @override
  String get onboardingWelcomeTitle => 'Bienvenue sur Openshelf';

  @override
  String get onboardingWelcomeSub =>
      'Votre bibliothèque personnelle, réimaginée';

  @override
  String get onboardingOrganizeTitle => 'Organisez votre monde';

  @override
  String get onboardingOrganizeSub =>
      'Créez des étagères intelligentes et des collections thématiques';

  @override
  String get onboardingProgressTitle => 'Suivez vos progrès';

  @override
  String get onboardingProgressSub =>
      'Objectifs de lecture et statistiques détaillées';

  @override
  String get onboardingAddTitle => 'Ajoutez instantanément';

  @override
  String get onboardingAddSub =>
      'Scannez des codes-barres ou recherchez dans le cloud';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer maintenant';

  @override
  String get settingsApplyIcon => 'Appliquer le changement d\'icône';

  @override
  String get settingsDynamicIcon => 'Icône d\'application dynamique';

  @override
  String get settingsDynamicIconSub =>
      'Changez l\'icône de l\'écran d\'accueil pour qu\'elle corresponde à la couleur choisie (L\'application redémarrera)';

  @override
  String get settingsLibraryColumns => 'Colonnes de la bibliothèque';

  @override
  String get settingsLibraryColumnsSub =>
      'Ajustez le nombre de livres par ligne dans la vue en grille';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système (automatique)';

  @override
  String get settingsLanguageSpanish => 'Espagnol';

  @override
  String get settingsLanguageEnglish => 'Anglais';

  @override
  String get settingsLanguageFrench => 'Français';

  @override
  String get settingsLanguageItalian => 'Italien';

  @override
  String get settingsLanguageCatalan => 'Catalan';

  @override
  String get settingsLanguagePortuguese => 'Portugais (Portugal)';

  @override
  String get settingsLanguagePortugueseBR => 'Portugais (Brésil)';

  @override
  String get settingsLanguageRussian => 'Russe';

  @override
  String get settingsThemeMode => 'Mode du thème';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsAccentColor => 'Couleur d\'accentuation';

  @override
  String get settingsAccentColorHint =>
      'Appuyez sur une couleur para l\'appliquer';

  @override
  String get settingsSectionStorage => 'Stockage';

  @override
  String get settingsCoversFolder => 'Dossier des couvertures';

  @override
  String get settingsDatabase => 'Base de données';

  @override
  String get settingsDefaultDir => 'Répertoire par défaut';

  @override
  String get settingsDbMoveTitle => 'Déplacer la base de données';

  @override
  String get settingsDbMoveContent =>
      'Le déplacement de la base de données nécessite un redémarrage de l\'application. Les données seront copiées dans le nouveau répertoire. Continuer?';

  @override
  String get settingsDbMoveConfirm => 'Déplacer et redémarrer';

  @override
  String get settingsSectionSearch => 'Recherche de livres';

  @override
  String get settingsSearchServer => 'Serveur';

  @override
  String get settingsSearchServerHint =>
      'Sera utilisé pour rechercher des livres par ISBN ou titre';

  @override
  String get settingsSectionData => 'Gestion des données';

  @override
  String get dataManagementOpenShelf => 'OpenShelf';

  @override
  String get dataManagementBookshelf => 'Bookshelf';

  @override
  String get dataManagementGoodreads => 'Goodreads';

  @override
  String get dataManagementLibraryThing => 'LibraryThing';

  @override
  String get dataManagementImport => 'Importer des livres';

  @override
  String get dataManagementExport => 'Exporter des livres';

  @override
  String dataManagementImportHint(String source) {
    return 'Importer depuis un CSV de $source';
  }

  @override
  String dataManagementImportHintJson(Object source) {
    return 'Importer depuis un JSON de $source';
  }

  @override
  String dataManagementExportHint(String source) {
    return 'Exporter vers un CSV de $source';
  }

  @override
  String dataManagementExportHintJson(Object source) {
    return 'Exporter vers un JSON de $source';
  }

  @override
  String get dataManagementRestoreBackup => 'Restaurer une sauvegarde';

  @override
  String get dataManagementRestoreBackupHint =>
      'Restaurer depuis un CSV/ZIP d\'OpenShelf';

  @override
  String get dataManagementCreateBackup => 'Créer une sauvegarde';

  @override
  String get dataManagementCreateBackupHint =>
      'Exportation complète avec option de couvertures';

  @override
  String get settingsImportBookshelf => 'Importer depuis Bookshelf';

  @override
  String get settingsImportBookshelfHint =>
      'Importer des livres desde un fichier CSV';

  @override
  String get settingsExportCsv => 'Exporter la bibliothèque';

  @override
  String get settingsExportCsvHint =>
      'Exporter tous les livres vers un fichier CSV';

  @override
  String get settingsFullBackup => 'Restaurer la bibliothèque';

  @override
  String get settingsFullBackupHint =>
      'Restaurer les livres depuis une sauvegarde CSV';

  @override
  String get settingsAllFilesAccess => 'Accès à tous les fichiers';

  @override
  String get settingsAllFilesAccessSub =>
      'Requis pour déplacer la base de données vers des dossiers externes (Android 11+)';

  @override
  String get settingsAllFilesAccessInfo =>
      'Cette autorisation permet à Openshelf de gérer des fichiers en dehors de son répertoire privé. Il est nécessaire de déplacer la base de données vers un dossier personnalisé.';

  @override
  String get settingsAutoNoCoverTitle => 'Étagère sans couvertures';

  @override
  String get settingsAutoNoCoverSub =>
      'Crée automatiquement une étagère si des couvertures sont manquantes';

  @override
  String get noCoverShelfTitle => 'Livres sans couverture';

  @override
  String get settingsCompressImagesTitle =>
      'Compresser automatiquement les couvertures';

  @override
  String get settingsCompressImagesSub =>
      'Réduit le poids des images lors de l\'enregistrement ou de l\'importation';

  @override
  String get settingsBatchCompressTitle =>
      'Optimiser la bibliothèque maintenant';

  @override
  String get settingsBatchCompressSub =>
      'Compresse toutes les couvertures existantes qui ne sont pas optimisées';

  @override
  String settingsBatchCompressSuccess(int count) {
    return '$count couvertures ont été optimisées.';
  }

  @override
  String get exportTitle => 'Exporter la bibliothèque';

  @override
  String get exportCoversPrompt =>
      'Voulez-vous inclure les images des couvertures dans la sauvegarde? (Un fichier ZIP sera créé avec le CSV)';

  @override
  String get importRestoreCoversTitle => 'Restaurer les couvertures';

  @override
  String get importRestoreCoversPrompt =>
      'Avez-vous également un fichier ZIP avec les couvertures à restaurer?';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get devDeleteAllBooks => 'SUPPRIMER TOUS LES LIVRES (DEV)';

  @override
  String get settingsDevClearDbSub =>
      'Outil de développement: nettoyer la base de données';

  @override
  String get settingsDevDbCleared => 'Base de données nettoyée';

  @override
  String get settingsImportSelectBackup =>
      'Sélectionner la sauvegarde Openshelf';

  @override
  String get settingsImportSelectCovers =>
      'Sélectionner le ZIP des couvertures Openshelf';

  @override
  String get devDeleteConfirmTitle => 'Vider la bibliothèque?';

  @override
  String get devDeleteConfirmContent =>
      'Cela supprimera définitivement TOUS les livres et catégories. Uniquement pour les tests. Continuer?';

  @override
  String importSuccess(int count) {
    return 'Importation terminée: $count livres ajoutés.';
  }

  @override
  String importPartial(int added, int skipped) {
    return 'Importation partielle: $added ajoutés, $skipped ignorés.';
  }

  @override
  String get settingsApiKeyTitle => 'Clé API Google Books';

  @override
  String get settingsApiKeyConfigured =>
      'Clé configurée. Google Books está disponible.';

  @override
  String get settingsApiKeyMissing =>
      'Sans clé, Google Books utilisera Open Library comme alternative.';

  @override
  String get settingsApiKeyHint => 'AIza...';

  @override
  String get settingsApiKeyShow => 'Afficher';

  @override
  String get settingsApiKeyHide => 'Masquer';

  @override
  String get settingsApiKeySave => 'Enregistrer la clé';

  @override
  String get settingsApiKeySaved => 'Clé enregistrée';

  @override
  String get settingsApiKeyClear => 'Effacer la clé';

  @override
  String get settingsApiKeyHowTo => 'Comment l\'obtenir';

  @override
  String get settingsApiKeyInstructionsTitle =>
      'Comment obtenir une clé Google Books';

  @override
  String get settingsApiKeyStep1 =>
      'Ouvrez console.cloud.google.com et connectez-vous avec votre compte Google.';

  @override
  String get settingsApiKeyStep2 =>
      'Créez un nouveau projet (le nom n\'a pas d\'importance).';

  @override
  String get settingsApiKeyStep3 =>
      'Allez dans API et services → Bibliothèque, recherchez \"Books API\" et activez-la.';

  @override
  String get settingsApiKeyStep4 =>
      'Allez dans API et services → Identifiants → Créer des identifiants → Clave de API.';

  @override
  String get settingsApiKeyStep5 =>
      'Optionnel mais recommandé: restreignez la clé à la Books API uniquement.';

  @override
  String get settingsApiKeyStep6 =>
      'Copiez la clé résultante (commence par \"AIza…\") et collez-la dans le champ ci-dessus.';

  @override
  String get settingsApiKeyNote =>
      'La clé est gratuite et permet jusqu\'à 1 000 recherches quotidiennes. Elle n\'est partagée avec personne: elle est enregistrée uniquement sur cet appareil.';

  @override
  String get bookSearchHint => 'Titre, auteur ou ISBN...';

  @override
  String get bookSearchPrompt => 'Recherchez par titre, auteur ou ISBN';

  @override
  String bookSearchNoResults(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String bookSearchProvidersNotice(String providers) {
    return 'Résultats de: $providers.';
  }

  @override
  String get bookSearchRecommended => 'RECOMMANDÉ PAR OPENSHELF';

  @override
  String get bookSearchRecommendedSource => 'Recommandé par Openshelf';

  @override
  String get bookSearchServerOpenLibrary => 'Open Library';

  @override
  String get bookSearchServerGoogleBooks => 'Google Books';

  @override
  String get bookSearchServerInventaire => 'Inventaire.io';

  @override
  String get bookSearchServerAnnasArchive => 'Anna\'s Archive';

  @override
  String get searchTabStatus => 'État';

  @override
  String get searchTabImprint => 'Maison d\'édition';

  @override
  String get searchTabCategory => 'Catégorie';

  @override
  String get searchTabCollection => 'Collection';

  @override
  String searchFilterStatus(String value) {
    return 'État: $value';
  }

  @override
  String searchFilterImprint(String value) {
    return 'Maison d\'éd.: $value';
  }

  @override
  String searchFilterCategory(String value) {
    return 'Cat.: $value';
  }

  @override
  String searchFilterCollection(String value) {
    return 'Col.: $value';
  }

  @override
  String searchActiveFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtres actifs',
      one: '1 filtre actif',
    );
    return '$_temp0';
  }

  @override
  String get searchSaveAsShelf => 'Enregistrer comme étagère';

  @override
  String get shelfShowInLibrary => 'Afficher dans la bibliothèque';

  @override
  String get searchClearAll => 'Tout effacer';

  @override
  String get addedToLibrary => 'Ajouté à la bibliothèque';

  @override
  String get errorDuplicateIsbn => 'Déjà dans la bibliothèque';

  @override
  String get bookDuplicateTitle => 'Livre en double';

  @override
  String bookDuplicateContent(String isbn) {
    return 'Vous avez déjà un livre avec l\'ISBN $isbn dans votre bibliothèque.';
  }

  @override
  String get bookSearchErrorNoApiKey =>
      'Google Books nécessite une clé API.\nConfigurez-la dans Paramètres → Recherche de livres.';

  @override
  String get bookSearchErrorRateLimit =>
      'Google Books a limité les requêtes.\nAttendez un moment et réessayez.';

  @override
  String get bookSearchErrorNetwork =>
      'Impossible de se connecter à un serveur.\nVérifiez votre connexion et réessayez.';

  @override
  String get coverPickerTitle => 'Couvertures';

  @override
  String coverPickerIsbnLabel(String isbn) {
    return 'ISBN $isbn';
  }

  @override
  String get coverPickerNoResults => 'Aucune couverture trouvée pour ce livre.';

  @override
  String get coverPickerNetworkError =>
      'Impossible de se connecter. Vérifiez votre connexion.';

  @override
  String coverPickerProgress(int loaded, int total) {
    return '$loaded / $total';
  }

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get statsPlaceholder => 'Vos statistiques apparaîtront ici';

  @override
  String get statsEmptySubtitle =>
      'Ajoutez des widgets pour voir vos habitudes de lecture, vos objectifs et vos records personnels.';

  @override
  String get statsAddFirstWidget => 'Ajouter un premier widget';

  @override
  String get statsAddWidgetTitle => 'Ajouter un widget';

  @override
  String get statsGoalTargetShelf => 'Étagère cible';

  @override
  String searchFilterIsbnLabel(String isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String searchFilterLanguageLabel(String language) {
    return 'Langue: $language';
  }

  @override
  String searchFilterAuthorLabel(String author) {
    return 'Auteur: $author';
  }

  @override
  String searchFilterSubtitleLabel(String subtitle) {
    return 'Sous-titre : $subtitle';
  }

  @override
  String searchFilterTranslatorLabel(String translator) {
    return 'Traducteur : $translator';
  }

  @override
  String searchFilterPublisherLabel(String publisher) {
    return 'Éditeur: $publisher';
  }

  @override
  String get statsGoalTitle => 'OBJECTIF';

  @override
  String get statsGoalFullTitle => 'OBJECTIF DE LECTURE';

  @override
  String get statsGoalUnitBooks => 'livres';

  @override
  String get statsGoalUnitPages => 'p.';

  @override
  String statsGoalRemaining(int count) {
    return '$count restant(s)';
  }

  @override
  String get statsGoalCompleted => 'Terminé!';

  @override
  String get statsGoalNew => 'Nouvel objectif';

  @override
  String get statsGoalEdit => 'Modifier l\'objectif';

  @override
  String get statsGoalDelete => 'Supprimer';

  @override
  String get statsGoalNameLabel => 'Nom (ex: Défi 2026)';

  @override
  String get statsGoalTypeLabel => 'Type';

  @override
  String get statsGoalTypeBooks => 'Livres lus';

  @override
  String get statsGoalTypePages => 'Pages lues';

  @override
  String get statsGoalTargetLabel => 'Objectif numérique';

  @override
  String get statsGoalFromLabel => 'Du';

  @override
  String get statsGoalToLabel => 'Au';

  @override
  String get statsPagesTitle => 'PAGES';

  @override
  String get statsPagesSub => 'pages lues';

  @override
  String get statsStreakTitle => 'SÉRIE';

  @override
  String get statsStreakSub => 'jours consécutifs';

  @override
  String get statsStatusTitle => 'ÉTATS';

  @override
  String get statsAddedTitle => 'LIVRES AJOUTÉS';

  @override
  String get statsAddedNoData => 'Aucune donnée';

  @override
  String get statsCategoriesTitle => 'CATÉGORIES';

  @override
  String get statsYearsTitle => 'ANNÉES DE PUBLICATION';

  @override
  String get statsReadingTitle => 'LECTURE';

  @override
  String get statsReadingNowTitle => 'LECTURE EN COURS';

  @override
  String get statsReadingNone => 'Rien en cours';

  @override
  String get statsReadByYearTitle => 'LIVRES LUS PAR AN';

  @override
  String get statsCollectionsTitle => 'COLLECTIONS';

  @override
  String get statsLastAddedTitle => 'DERNIERS AJOUTS';

  @override
  String get statsDailyReadingTitle => 'LECTURE QUOTIDIENNE';

  @override
  String get statsAvgPagesTitle => 'MOYENNE DE PAGES';

  @override
  String get statsAvgPagesSub => 'pages par livre';

  @override
  String get statsOptPagesTitle => 'Total de pages';

  @override
  String get statsOptPagesSub => 'Total de pages lues';

  @override
  String get statsOptStreakTitle => 'Série';

  @override
  String get statsOptStreakSub => 'Jours consécutifs de lecture';

  @override
  String get statsOptGoalTitle => 'Objectif de lecture';

  @override
  String get statsOptGoalSub => 'Livres, étagères ou collections';

  @override
  String get statsOptStatusTitle => 'États de lecture';

  @override
  String get statsOptStatusSub => 'Livres par état';

  @override
  String get statsOptCurrentTitle => 'Livre actuel';

  @override
  String get statsOptCurrentSub => 'Progrès de la lecture en cours';

  @override
  String get statsOptAddedTimeTitle => 'Livres ajoutés';

  @override
  String get statsOptAddedTimeSub => 'Graphique temporel des acquisitions';

  @override
  String get statsOptCategoriesTitle => 'Catégories';

  @override
  String get statsOptCategoriesSub => 'Répartition par genres';

  @override
  String get statsOptYearsTitle => 'Année de publication';

  @override
  String get statsOptYearsSub => 'Histogramme historique';

  @override
  String get statsOptReadYearTitle => 'Lus par an';

  @override
  String get statsOptReadYearSub => 'Graphique de lecture annuelle';

  @override
  String get statsOptCollectionsTitle => 'Collections';

  @override
  String get statsOptCollectionsSub => 'Livres par collection';

  @override
  String get statsOptLastAddedTitle => 'Derniers ajouts';

  @override
  String get statsOptLastAddedSub => 'Nouveautés';

  @override
  String get statsOptAvgPagesTitle => 'Longueur moyenne';

  @override
  String get statsOptAvgPagesSub => 'Nombre moyen de pages par livre';

  @override
  String get statsOptReadListTitle => 'Liste des lus';

  @override
  String get statsOptReadListSub => 'Livres lus sur une période';

  @override
  String get statsOptAvgCompletionTitle => 'Temps de lecture';

  @override
  String get statsOptAvgCompletionSub => 'Temps moyen pour terminer un livre';

  @override
  String get statsOptDailyReadingTitle => 'Lecture quotidienne';

  @override
  String get statsOptDailyReadingSub => 'Pages lues par jour';

  @override
  String statsAvgCompletionValue(int days) {
    return '$days jours';
  }

  @override
  String get statsPeriodThisMonth => 'Lus ce mois-ci';

  @override
  String get statsPeriodLast3Months => 'Derniers 3 mois';

  @override
  String get statsPeriodThisYear => 'Lus cette année';

  @override
  String get statsPeriodLast3Years => 'Derniers 3 ans';

  @override
  String get tabMore => 'plus';

  @override
  String get sortTitle => 'Trier';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get permissionRequired => 'Autorisation nécessaire';

  @override
  String get paginationMarkersAndIndices => 'Sections et marqueurs';

  @override
  String get paginationSaveProgress => 'Enregistrer le progrès';

  @override
  String get paginationAllPagesAssigned =>
      'Toutes les pages ont déjà été assignées.';

  @override
  String get paginationChooseColor => 'Choisir une couleur';

  @override
  String paginationSegmentRequired(Object index) {
    return 'Segment $index: Tous les campos de page sont obligatoires.';
  }

  @override
  String paginationSegmentStartGreater(Object index) {
    return 'Segment $index: Le début ne peut pas être supérieur à la fin.';
  }

  @override
  String paginationSegmentExceedsTotal(int index, int total) {
    return 'Segment $index: Les valeurs dépassent le total de pages ($total).';
  }

  @override
  String paginationSegmentOverlap(String index1, String index2) {
    return 'Le segment $index1 chevauche le segment $index2';
  }

  @override
  String get paginationAdvancedConfig => 'Configuration avancée';

  @override
  String get paginationBlocksSegments => 'BLOCS / SEGMENTS';

  @override
  String get paginationNoSegmentsDefined =>
      'Aucun segment défini. La plage 1-N est utilisée par défaut.';

  @override
  String get paginationAddBlock => 'Ajouter un bloc';

  @override
  String get paginationAllPagesAssignedNote =>
      'Note: Vous avez déjà assigné toutes les pages disponibles.';

  @override
  String paginationPagesRemainingWarning(int count) {
    return 'Avertissement: Il reste $count pages physiques non assignées.';
  }

  @override
  String get paginationPhysicalTotalNote =>
      'Note: Le total de pages fait référence aux pages physiques du livre (nombre total de feuilles).';

  @override
  String get paginationCorrectErrors => 'CORRIGEZ LES ERREURS SUIVANTES:';

  @override
  String get paginationMarkersLabels => 'MARQUEURS / ÉTIQUETTES';

  @override
  String get paginationMarkerDefaultName => 'Marqueur';

  @override
  String get paginationSegmentsDefaultName => 'Bloc';

  @override
  String get paginationAddMarker => 'Ajouter un marqueur';

  @override
  String get paginationLabelOptional => 'Étiquette (optionnel)';

  @override
  String get paginationType => 'Type:';

  @override
  String get paginationArabic => 'Arabe';

  @override
  String get paginationRoman => 'Romain';

  @override
  String get paginationOffset => 'Décalage';

  @override
  String get paginationMarkerLabel => 'Étiquette du marqueur';

  @override
  String get paginationVisualPage => 'Page visuelle';

  @override
  String get paginationVisualPageHint => 'Ex: xiv ou 501';

  @override
  String paginationPhysicalLabel(Object page) {
    return 'Physique: $page';
  }

  @override
  String get paginationAdjustsAutomatically => 'S\'ajuste automatiquement';

  @override
  String get paginationVisualMode => 'Mode visuel';

  @override
  String get paginationRestartFromZero =>
      'Recommencer la numérotation à 0 en mode visuel';

  @override
  String paginationEquivalentPhysical(int start, int end) {
    return 'Équivaut aux pages physiques: $start - $end';
  }

  @override
  String paginationSectionLabel(int index) {
    return 'Section $index';
  }

  @override
  String paginationProgress(String current, String total) {
    return '$current / $total';
  }

  @override
  String get searchModeBasic => 'De base';

  @override
  String get searchModeAdvanced => 'Avancée';

  @override
  String get searchModeBoolean => 'Booléenne';

  @override
  String get searchAddCondition => 'Ajouter une condition';

  @override
  String get searchPreview => 'Aperçu';

  @override
  String get searchFieldTitle => 'Titre';

  @override
  String get searchFieldAuthor => 'Auteur';

  @override
  String get searchFieldPublisher => 'Éditeur';

  @override
  String get searchFieldIsbn => 'ISBN';

  @override
  String get searchFieldLanguage => 'Langue';

  @override
  String get searchFieldOriginalTitle => 'Titre original';

  @override
  String get searchFieldOriginalLanguage => 'Langue originale';

  @override
  String get searchFieldYear => 'Année';

  @override
  String get searchFieldPages => 'Pages';

  @override
  String get searchFieldStatus => 'Statut';

  @override
  String get searchFieldCategory => 'Catégorie';

  @override
  String get searchFieldImprint => 'Collection';

  @override
  String get searchFieldCollection => 'Série';

  @override
  String get searchFieldNoCover => 'Sans couverture';

  @override
  String get searchFieldNotes => 'Notes';

  @override
  String get searchFieldHasNotes => 'Contient des notes';

  @override
  String get searchOpContains => 'contient';

  @override
  String get searchOpExactly => 'est exactement';

  @override
  String get searchOpStartsWith => 'commence par';

  @override
  String get searchOpIncludes => 'contient';

  @override
  String get searchOpNotIncludes => 'ne contient pas';

  @override
  String get searchOpIncludesAll => 'contient tout';

  @override
  String get searchOpEquals => '=';

  @override
  String get searchOpNotEquals => '≠';

  @override
  String get searchOpGreaterThan => '>';

  @override
  String get searchOpLessThan => '<';

  @override
  String get searchOpBetween => 'entre';

  @override
  String get searchOpIs => 'est';

  @override
  String get searchOpIsNot => 'n\'est pas';

  @override
  String get paginationCurrentPageShort => 'P.';

  @override
  String get paginationStartPhysical => 'Début (Physique)';

  @override
  String get paginationEndPhysical => 'Fin (Physique)';

  @override
  String get paginationStartVisual => 'Début (Visuel)';

  @override
  String get paginationEndVisual => 'Fin (Visuel)';

  @override
  String get paginationAdvancedButton => 'Avancé';

  @override
  String get unknownAuthor => 'Inconnu';

  @override
  String get storagePermissionExplanation =>
      'Pour sélectionner une couverture, vous devez accorder l\'accès au stockage. Vous pouvez le faire dans les paramètres de l\'application.';

  @override
  String get cameraPermissionExplanation =>
      'Pour prendre une photo, vous devez accorder l\'accès à l\'appareil photo. Vous pouvez le faire dans les paramètres de l\'application.';

  @override
  String get settingsAutoPruneTagsTitle => 'Nettoyer les catégories orphelines';

  @override
  String get settingsAutoPruneTagsSub =>
      'Supprimer automatiquement les catégories qui ne sont utilisées par aucun livre';

  @override
  String get settingsExcludedPruneTagsTitle => 'Catégories exclues';

  @override
  String settingsExcludedPruneTagsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories protégées',
      one: '1 catégorie protégée',
      zero: 'Aucune catégorie exclue',
    );
    return '$_temp0';
  }

  @override
  String get settingsPruneWarningTitle => 'Catégories orphelines détectées';

  @override
  String get settingsPruneWarningContent =>
      'L\'activation de cette option supprimera les catégories suivantes car elles ne sont utilisées par aucun livre. Voulez-vous continuer ?';

  @override
  String get settingsAutomationTitle => 'Automatisation';

  @override
  String get removeFromCollection => 'Retirer de la collection';

  @override
  String get removeFromImprint => 'Retirer de la maison d\'édition';

  @override
  String get removeFromCategory => 'Retirer de la catégorie';

  @override
  String get workEditionsEmpty =>
      'Impossible de charger les éditions supplémentaires.';

  @override
  String get workEditionsUseGeneral => 'Utiliser les métadonnées générales';

  @override
  String workEditionsCount(int count) {
    return '$count éd.';
  }

  @override
  String get settingsLanguageGerman => 'Allemand';

  @override
  String bulkSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '1 sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get bulkActionEdit => 'Modification groupée';

  @override
  String get bulkActionDuplicate => 'Dupliquer';

  @override
  String get bulkActionDelete => 'Supprimer';

  @override
  String get bulkDeleteTitle => 'Supprimer des livres';

  @override
  String bulkDeleteConfirm(int count) {
    return 'Supprimer les $count livres sélectionnés ? Cette action est irréversible.';
  }

  @override
  String bulkEditTitle(int count) {
    return 'Modifier $count livres';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return '$count livres mis à jour';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return '$count livres dupliqués';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return '$count livres supprimés';
  }

  @override
  String get padlockLockedHint => 'Champ verrouillé (pas de modification)';

  @override
  String get padlockUnlockedHint => 'Champ déverrouillé (sera appliqué à tous)';

  @override
  String get bulkNotesMode => 'Mode de notes';

  @override
  String get bulkNotesModeOverwrite => 'Remplacer la note existante';

  @override
  String get bulkNotesModeAppend => 'Ajouter à la fin de la note';

  @override
  String get bulkEditNoFieldsUnlocked =>
      'Déverrouillez au moins un champ pour appliquer les modifications';

  @override
  String get authorMultiHelpTitle => 'Auteurs multiples';

  @override
  String get authorMultiHelpContent =>
      'Vous pouvez saisir plusieurs auteurs en les séparant par un point-virgule (;), une barre oblique (/) ou une virgule (,). La saisie semi-automatique suggérera des noms pour chaque auteur.';

  @override
  String get translatorMultiHelpTitle => 'Traducteurs multiples';

  @override
  String get translatorMultiHelpContent =>
      'Vous pouvez saisir plusieurs traducteurs en les séparant par un point-virgule (;), une barre oblique (/) ou une virgule (,). La saisie semi-automatique suggérera des noms pour chaque traducteur.';

  @override
  String get narratorMultiHelpTitle => 'Plusieurs narrateurs';

  @override
  String get narratorMultiHelpContent =>
      'Vous pouvez indiquer plusieurs narrateurs en les séparant par un point-virgule (;), une barre oblique (/) ou une virgule (,). La saisie automatique vous proposera des noms individuels pour chaque narrateur.';

  @override
  String get padlockResetTitle => 'Verrouiller le champ ?';

  @override
  String get padlockResetContent =>
      'Les modifications apportées à ce champ seront perdues. Voulez-vous continuer ?';

  @override
  String get storageDbMoveSuccess =>
      'Base de données déplacée avec succès. Redémarrage de l\'application...';

  @override
  String get storageDbErrorNotWritable =>
      'Le dossier sélectionné n\'est pas accessible en écriture. Essayez un autre emplacement.';

  @override
  String get storageDbErrorNeedsAllFiles =>
      'Le dossier sélectionné n\'est pas accessible en écriture. Sur Android 11+, activez « Accès à tous les fichiers » dans les paramètres de stockage pour utiliser des dossiers externes.';

  @override
  String get storageDbErrorSameFolder =>
      'La base de données se trouve déjà dans le dossier sélectionné.';

  @override
  String get storageDbErrorSourceMissing =>
      'Le fichier de la base de données actuelle est introuvable.';

  @override
  String get storageDbErrorCloseFailed =>
      'La base de données n\'a pas pu être fermée en toute sécurité. Rien n\'a été déplacé ; veuillez réessayer.';

  @override
  String get storageDbErrorCopyFailed =>
      'La copie de la base de données a échoué. Vos données n\'ont pas été modifiées. Redémarrage de l\'application...';

  @override
  String storageCoversMoved(int count) {
    return 'Couvertures déplacées : $count';
  }

  @override
  String get dbMissingTitle => 'Bibliothèque introuvable';

  @override
  String dbMissingBody(String path) {
    return 'La base de données de la bibliothèque est introuvable dans le dossier personnalisé :\n$path\n\nSi elle se trouve sur un stockage amovible, reconnectez-le et réessayez. Vous pouvez aussi revenir à l\'emplacement par défaut, qui ouvrira la bibliothèque qui s\'y trouve ou en créera une vide.';
  }

  @override
  String get dbMissingUseDefault => 'Utiliser l\'emplacement par défaut';

  @override
  String get bookFormFinishDateRequired =>
      'La date de fin est obligatoire lorsque le statut est Lu';

  @override
  String get ownershipEventDeleteConfirm =>
      'Supprimer cette entrée de l\'historique de possession ?';

  @override
  String get mediaTypeReading => 'Lecture';

  @override
  String get mediaTypeAudio => 'Audio';

  @override
  String get mediaTypeBoth => 'Les deux';

  @override
  String get fieldNarrator => 'Narrateur';

  @override
  String get fieldPlatform => 'Plateforme';

  @override
  String get fieldDuration => 'Durée totale';

  @override
  String get fieldAudioPosition => 'Position actuelle';

  @override
  String get durationInvalid => 'Utilisez hh:mm ou un nombre d\'heures';

  @override
  String get audioPositionBeyondDuration =>
      'La position dépasse la durée totale';

  @override
  String get audioProgressTitle => 'Progrès d\'écoute';

  @override
  String get audioDurationMissing =>
      'Indiquez la durée totale dans la fiche du livre pour suivre la progression';

  @override
  String audioProgress(String current, String total, String percent) {
    return '$current / $total · $percent %';
  }

  @override
  String get fieldAudioPublisher => 'Éditeur audio';

  @override
  String get fieldAudioIdentifier => 'ISBN / ASIN audio';

  @override
  String get mixedStartTitle => 'Où commencez-vous ?';

  @override
  String get mixedStartPage => 'Page de départ';

  @override
  String get mixedStartPosition => 'Position de départ';

  @override
  String mixedLastAudio(String position) {
    return 'Dernière écoute : $position';
  }

  @override
  String mixedLastPage(String page) {
    return 'Dernière page lue : $page';
  }

  @override
  String get mixedOverlapWarning =>
      'Vous commencez avant l\'endroit où vous vous étiez arrêté dans ce support : ce passage ne sera compté qu\'une fois.';

  @override
  String get mixedSkip => 'Reprendre là où je m\'étais arrêté';

  @override
  String get mixedContinue => 'Continuer';

  @override
  String get mixedInvalidPage => 'Saisissez une page valide';

  @override
  String get mixedSuggested => 'Estimation d\'après les sections';

  @override
  String get audioAnchorStart => 'Début dans l\'audio';

  @override
  String get audioAnchorEnd => 'Fin dans l\'audio';

  @override
  String get audioAnchorMarker => 'Position dans l\'audio';

  @override
  String get audioSectionStart => 'Début';

  @override
  String get audioSectionEnd => 'Fin';

  @override
  String get audioSectionsButton => 'Sections';

  @override
  String get fieldMediaType => 'Support';

  @override
  String get statsListeningTitle => 'ÉCOUTE';

  @override
  String get statsListeningSub => 'temps écouté';

  @override
  String get statsDailyListeningTitle => 'ÉCOUTE QUOTIDIENNE';

  @override
  String get statsOptListeningTitle => 'Temps écouté';

  @override
  String get statsOptListeningSub => 'Total des heures de livre audio écoutées';

  @override
  String get statsOptDailyListeningTitle => 'Écoute quotidienne';

  @override
  String get statsOptDailyListeningSub => 'Heures écoutées par jour';

  @override
  String get statsGoalTypeListening => 'Heures écoutées';

  @override
  String get statsGoalTargetTimeLabel => 'Objectif (hh:mm ou heures)';

  @override
  String statsGoalRemainingTime(String time) {
    return 'Encore $time';
  }

  @override
  String get statsHeatmapTitle => 'ACTIVITÉ';

  @override
  String get statsOptHeatmapTitle => 'Carte d\'activité';

  @override
  String get statsOptHeatmapSub =>
      'Calendrier des jours de lecture et d\'écoute';

  @override
  String get statsHeatmapAll => 'Tout';

  @override
  String get statsHeatmapPages => 'Pages';

  @override
  String get statsHeatmapListening => 'Écoute';

  @override
  String statsHeatmapActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours actifs',
      one: '1 jour actif',
    );
    return '$_temp0';
  }

  @override
  String get statsRangeAllTime => 'Depuis toujours';

  @override
  String get statsRangeThisMonth => 'Ce mois-ci';

  @override
  String get statsRangeLast3Months => '3 derniers mois';

  @override
  String get statsRangeThisYear => 'Cette année';

  @override
  String get statsRangeLast3Years => '3 dernières années';

  @override
  String get statsAvgPagesSubRead => 'pages par livre lu';

  @override
  String get statsBooksReadTitle => 'LIVRES LUS';

  @override
  String get statsBooksReadSub => 'lectures terminées';

  @override
  String get statsOptBooksReadTitle => 'Livres lus';

  @override
  String get statsOptBooksReadSub => 'Lectures terminées sur une période';

  @override
  String get statsHeatmapScale => 'Seuil d\'intensité';

  @override
  String get statsHeatmapScalePages =>
      'Pages par jour pour l\'intensité maximale';

  @override
  String get statsHeatmapScaleListening =>
      'Écoute par jour pour l\'intensité maximale';

  @override
  String get statsHeatmapScaleAutoHint => 'Automatique';

  @override
  String get statsHeatmapScaleHelp =>
      'Vide : le jour le plus actif fixe le maximum. L\'échelle est logarithmique, donc les jours ordinaires restent visibles même après un jour exceptionnel.';

  @override
  String get settingsLanguageChinese => 'Chinois simplifié';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingWelcomeBody =>
      'Tout reste sur votre appareil, sans compte ni publicité. En quelques étapes, vous pouvez importer votre bibliothèque et configurer l\'app à votre goût.';

  @override
  String get onboardingLibraryTitle => 'Importez votre bibliothèque';

  @override
  String get onboardingLibraryText =>
      'Importez depuis une autre app ou restaurez une sauvegarde Openshelf. Vous pouvez aussi commencer avec une bibliothèque vide.';

  @override
  String get onboardingLibraryEmpty =>
      'Votre bibliothèque est vide. Vous pourrez ajouter des livres plus tard en scannant ou en cherchant.';

  @override
  String onboardingLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Votre bibliothèque contient $count livres',
      one: 'Votre bibliothèque contient 1 livre',
    );
    return '$_temp0';
  }

  @override
  String get onboardingSourcesTitle => 'D\'où viennent les livres';

  @override
  String get onboardingSourcesText =>
      'Quand vous scannez ou cherchez un livre, Openshelf interroge ces sources ouvertes. Vous pouvez les activer, les désactiver et les réordonner dans les Paramètres.';

  @override
  String get onboardingSourceOpenLibrary =>
      'Le catalogue ouvert d\'Internet Archive. C\'est la source principale, sans configuration.';

  @override
  String get onboardingSourceGoogleBooks =>
      'Élargit la couverture. Fonctionne mieux avec votre propre clé gratuite, qui est facultative.';

  @override
  String get onboardingSourceInventaire =>
      'Base de données libre et collaborative, fondée sur Wikidata.';

  @override
  String get onboardingAppearanceTitle => 'Langue et thème';

  @override
  String get onboardingAppearanceText =>
      'Choisissez l\'apparence de l\'app. Vous pourrez la modifier à tout moment.';

  @override
  String get onboardingDoneTitle => 'Tout est prêt';

  @override
  String get onboardingDoneText =>
      'Vous pouvez modifier tout cela à tout moment dans les Paramètres.';

  @override
  String get onboardingTipsSwitch =>
      'Afficher des conseils pendant l\'utilisation';

  @override
  String get onboardingTipsSwitchSub =>
      'De courtes astuces la première fois que vous ouvrez chaque écran.';

  @override
  String get tipLibraryAddTitle => 'Ajouter des livres';

  @override
  String get tipLibraryAddText =>
      'Scannez un code-barres, cherchez par titre ou ISBN, ou parcourez votre historique de recherche.';

  @override
  String get tipLibrarySearchTitle => 'Recherche';

  @override
  String get tipLibrarySearchText =>
      'Tapez pour trouver des livres par titre, auteur ou ISBN. En haut, vous choisissez le mode : simple, avancé ou booléen.';

  @override
  String get tipLibrarySelectTitle => 'Sélection multiple';

  @override
  String get tipLibrarySelectText =>
      'Appuyez longuement sur un livre pour en sélectionner plusieurs et les dupliquer, les supprimer ou les modifier en une fois.';

  @override
  String get tipDetailProgressTitle => 'Noter votre progression';

  @override
  String get tipDetailProgressText =>
      'Touchez ici pour noter où vous en êtes de la lecture ou de l\'écoute. Chaque avancée rejoint l\'historique et les statistiques.';

  @override
  String get tipDetailSectionsTitle => 'Sections et repères';

  @override
  String get tipDetailSectionsText =>
      'Vous voyez ici la progression de chaque section et les repères du livre. Touchez une section pour y reprendre la lecture.';

  @override
  String get tipDetailRereadsTitle => 'Relectures et historique';

  @override
  String get tipDetailRereadsText =>
      'Dans Détails, vous pouvez commencer une relecture, complète ou de quelques sections, et consulter l\'historique de lecture et de possession.';

  @override
  String get tipFormMediaTitle => 'Format et support';

  @override
  String get tipFormMediaText =>
      'Indiquez si le livre est à lire, à écouter ou les deux. Le format physique se choisit juste en dessous.';

  @override
  String get tipFormPaginationTitle => 'Pagination avancée';

  @override
  String get tipFormPaginationText =>
      'Découpez le livre en sections avec leur propre numérotation (romaine, arabe) et ajoutez des repères pour suivre la progression partie par partie.';

  @override
  String get tipFormImprintsTitle => 'Maisons d\'édition et collections';

  @override
  String get tipFormImprintsText =>
      'Dans Détails, vous indiquez la maison d\'édition, les collections et les catégories du livre.';

  @override
  String get tipShelvesSmartTitle => 'Étagères intelligentes';

  @override
  String get tipShelvesSmartText =>
      'Créez des étagères à partir de filtres : elles se mettent à jour seules quand vous ajoutez des livres qui correspondent.';

  @override
  String get tipShelvesCategoriesTitle =>
      'Catégories, maisons d\'édition et collections';

  @override
  String get tipShelvesCategoriesText =>
      'D\'ici, vous gérez vos catégories, les maisons d\'édition que vous sélectionnez et vos collections.';

  @override
  String get tipStatsAddTitle => 'Ajouter des widgets';

  @override
  String get tipStatsAddText =>
      'Choisissez les statistiques à afficher : pages, séries, objectifs, carte d\'activité et plus.';

  @override
  String get tipStatsArrangeTitle => 'Organiser';

  @override
  String get tipStatsArrangeText =>
      'Touchez ici pour déplacer, redimensionner ou retirer des widgets. Touchez à nouveau pour terminer.';

  @override
  String get tipStatsConfigureTitle => 'Régler chaque widget';

  @override
  String get tipStatsConfigureText =>
      'Certains widgets ont un menu ⋮ pour choisir la période, ce qu\'ils mesurent ou leur seuil. Touchez un objectif pour le modifier.';

  @override
  String get tipNext => 'Suivant';

  @override
  String get tipDone => 'Compris';

  @override
  String get tipSkipAll => 'Passer les conseils';

  @override
  String get settingsShowTipsAgain => 'Afficher à nouveau les conseils';

  @override
  String get settingsShowTipsAgainSub =>
      'Afficher à nouveau les astuces de chaque écran';

  @override
  String get settingsTipsReset =>
      'Les conseils réapparaîtront à l\'ouverture de chaque écran';

  @override
  String get tipLibrarySortTitle => 'Trier';

  @override
  String get tipLibrarySortText =>
      'Choisissez l\'ordre de la bibliothèque. Faites glisser les critères pour fixer leur priorité et changez le sens de chacun.';

  @override
  String get tipLibrarySettingsTitle => 'Réglages d\'affichage';

  @override
  String get tipLibrarySettingsText =>
      'C\'est ici que vous décidez ce qu\'affiche chaque livre dans la bibliothèque. Voyons cela.';

  @override
  String get tipDisplayFieldsTitle => 'Champs des livres';

  @override
  String get tipDisplayFieldsText =>
      'Activez les informations à afficher pour chaque livre et faites-les glisser par la poignée pour changer leur ordre.';

  @override
  String get tipDisplayAppSettingsTitle => 'Paramètres de l\'app';

  @override
  String get tipDisplayAppSettingsText =>
      'Ce bouton mène à tous les paramètres : apparence, recherche, stockage, importations et sauvegardes.';

  @override
  String get tipLibrarySearchAdvancedTitle => 'Recherche avancée';

  @override
  String get tipLibrarySearchAdvancedText =>
      'Cherchez dans des champs précis (titre, auteur, éditeur, ISBN, langue, notes ou dates de lecture) et filtrez dans ses onglets par statut, format et support, maison d\'édition, catégorie ou collection.';

  @override
  String get tipLibrarySearchBooleanTitle => 'Recherche booléenne';

  @override
  String get tipLibrarySearchBooleanText =>
      'Enchaînez des conditions sur n\'importe quel champ et choisissez comment elles se combinent, pour ce que les filtres ne couvrent pas. Une recherche filtrée peut être enregistrée comme étagère.';

  @override
  String get whatsNewTitle => 'Nouveautés';

  @override
  String whatsNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get whatsNewFullNotes =>
      'Les notes complètes de chaque version se trouvent sur la page des releases d\'Openshelf sur GitHub.';

  @override
  String get whatsNewShowTips => 'Afficher les conseils dans l\'app';

  @override
  String get whatsNewClose => 'Fermer';

  @override
  String get whatsNew16AudioTitle => 'Livres audio et mode mixte';

  @override
  String get whatsNew16AudioText =>
      'Suivez vos livres en papier, en audio ou les deux. La progression mixte combine pages et temps, avec un segment par support.';

  @override
  String get whatsNew16ListeningTitle => 'Statistiques d\'écoute';

  @override
  String get whatsNew16ListeningText =>
      'Temps écouté, une carte d\'activité et des objectifs d\'écoute à côté de ceux de lecture.';

  @override
  String get whatsNew16RereadsTitle => 'Relectures par sections';

  @override
  String get whatsNew16RereadsText =>
      'Les relectures fonctionnent aussi par sections, et l\'historique sépare les pages lues du temps écouté.';

  @override
  String get whatsNew16FiltersTitle => 'Filtrer par support';

  @override
  String get whatsNew16FiltersText =>
      'La recherche avancée et les étagères intelligentes filtrent par papier, audio ou mixte.';

  @override
  String get whatsNew16CropTitle => 'Recadrage 2:3';

  @override
  String get whatsNew16CropText =>
      'Nouveau format portrait 2:3 pour recadrer les couvertures.';

  @override
  String get whatsNew17TipsTitle => 'Conseils dans l\'app';

  @override
  String get whatsNew17TipsText =>
      'Chaque écran peut expliquer ses commandes la première fois que vous l\'ouvrez. Activez-les ci-dessous ou dans les paramètres.';

  @override
  String get whatsNew17StatsTitle => 'Statistiques par période';

  @override
  String get whatsNew17StatsText =>
      'Les widgets de pages et de moyenne de pages choisissent leur période, un nouveau widget compte les livres lus et la carte d\'activité a un seuil réglable.';

  @override
  String get whatsNew17ChineseTitle => 'Chinois simplifié';

  @override
  String get whatsNew17ChineseText =>
      'Openshelf est désormais disponible en chinois simplifié, et ce qui n\'est pas encore traduit dans une langue s\'affiche en anglais.';
}
