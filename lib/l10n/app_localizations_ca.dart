// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Openshelf';

  @override
  String errorPrefix(String message) {
    return 'Error: $message';
  }

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String criticalStartError(String error) {
    return 'Error en iniciar l\'aplicació: $error';
  }

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navShelves => 'Prestatgeries';

  @override
  String get navStats => 'Estadístiques';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get libraryEmpty => 'La teva biblioteca està buida';

  @override
  String get libraryEmptyHint => 'Quin serà el teu primer llibre?';

  @override
  String get libraryAddFirstBook => 'Afegir primer llibre';

  @override
  String get libraryNoResults => 'Sense resultats';

  @override
  String get libraryNoResultsHint => 'Prova amb altres filtres';

  @override
  String get addBook => 'Afegir llibre';

  @override
  String get displaySettings => 'Mostra a la biblioteca';

  @override
  String get displaySettingsDragHint => 'Arrossega per reordenar';

  @override
  String get settingsButton => 'Ajusts';

  @override
  String get fieldAuthor => 'Autor';

  @override
  String get fieldPublisher => 'Editorial';

  @override
  String get fieldYear => 'Any de publicació';

  @override
  String get fieldRating => 'Valoració';

  @override
  String get fieldTags => 'Etiquetes';

  @override
  String get fieldReadingProgress => 'Progrés de lectura';

  @override
  String get fieldStatusChip => 'Xip d\'estat';

  @override
  String get searchHint => 'Cerca per títol...';

  @override
  String get filterAuthor => 'Autor';

  @override
  String get filterIsbn => 'ISBN';

  @override
  String get filterPublisher => 'Editorial';

  @override
  String get filterCollection => 'Col·lecció';

  @override
  String get filterImprintLabel => 'Segell editorial';

  @override
  String imprintBookCount(int count) {
    return '$count llibres';
  }

  @override
  String get filterTagsLabel => 'Categories';

  @override
  String get done => 'Fet';

  @override
  String get loading => 'S\'està carregant...';

  @override
  String get loadingImport =>
      'S\'estan important els llibres, espera un moment...';

  @override
  String get loadingExport =>
      'S\'estan exportant els llibres, espera un moment...';

  @override
  String get exportProgressData => 'S\'estan exportant les dades...';

  @override
  String get exportProgressMedia =>
      'S\'estan preparant els fitxers multimèdia...';

  @override
  String get exportProgressCompress =>
      'S\'està comprimint la còpia de seguretat...';

  @override
  String get exportProgressFinalize => 'S\'està obrint el menú de compartir...';

  @override
  String exportSaveSuccess(String path) {
    return 'Còpia de seguretat desada a $path';
  }

  @override
  String get cancel => 'Cancel·lar';

  @override
  String get save => 'Desar';

  @override
  String get delete => 'Eliminar';

  @override
  String get create => 'Crear';

  @override
  String get edit => 'Editar';

  @override
  String get duplicate => 'Duplicar';

  @override
  String get photo => 'Foto';

  @override
  String get url => 'URL';

  @override
  String get download => 'Descarregar';

  @override
  String get retry => 'Reintentar';

  @override
  String get share => 'Compartir';

  @override
  String get saveToDevice => 'Desar al dispositiu';

  @override
  String get addBookModalTitle => 'Afegir llibre';

  @override
  String get addBookModalSubtitle => 'Tria com vols afegir el teu llibre';

  @override
  String get addManually => 'Afegir manualment';

  @override
  String get addManuallySubtitle => 'Omple les dades tu mateix';

  @override
  String get searchBook => 'Cercar llibre';

  @override
  String get searchBookSubtitle => 'Per títol, autor o ISBN';

  @override
  String get scanBarcode => 'Escanejar codi de barres';

  @override
  String get scanBarcodeSubtitle => 'Apunta la càmera a l\'ISBN';

  @override
  String get scanIsbnText => 'Escanejar número ISBN';

  @override
  String get scanIsbnTextSubtitle => 'Apunta al número imprès';

  @override
  String get scanIsbnSelect => 'Toca un ISBN per seleccionar-lo';

  @override
  String get scanOcrHoldMessage => 'Manté la imatge uns segons...';

  @override
  String get scanBarcodePermission =>
      'Es requereix permís de càmera per escanejar codis';

  @override
  String get scanBatch => 'Escanejar en lot';

  @override
  String get scanBatchSubtitle => 'Escaneja diversos llibres seguits';

  @override
  String get searchHistoryTitle => 'Historial de cerques i escanejos';

  @override
  String get searchHistorySubtitle =>
      'Cerca cerques passades i escanejos fallits o fora de línia';

  @override
  String get searchHistoryEmpty =>
      'Encara no hi ha cap historial de cerques o escanejos';

  @override
  String get searchHistoryClear => 'Netejar l\'historial';

  @override
  String get searchHistoryTypeBarcode => 'Escaneig de codi de barres';

  @override
  String get searchHistoryTypeBatch => 'Escaneig en lot';

  @override
  String get searchHistoryTypeText => 'Cerca de text';

  @override
  String get searchHistoryStatusSuccess => 'ÈXIT';

  @override
  String get searchHistoryStatusFailed => 'FALLIT';

  @override
  String get searchHistoryStatusPending => 'PENDENT';

  @override
  String get searchHistorySaved => 'Desat a l\'historial';

  @override
  String get scanModeBarcode => 'Codi de barres';

  @override
  String get scanModeIsbn => 'Número ISBN';

  @override
  String get bookFormNewTitle => 'Nou llibre';

  @override
  String get bookFormEditTitle => 'Editar llibre';

  @override
  String get tabMain => 'Principal';

  @override
  String get tabDetails => 'Detalls';

  @override
  String get fieldTitle => 'Títol';

  @override
  String get fieldSubtitle => 'Subtítol';

  @override
  String get fieldDescription => 'Sinopsi';

  @override
  String get fieldIsbn => 'ISBN';

  @override
  String get fieldLanguage => 'Idioma';

  @override
  String get fieldIsTranslation => 'És una traducció?';

  @override
  String get fieldOriginalTitle => 'Títol original';

  @override
  String get fieldOriginalLanguage => 'Idioma original';

  @override
  String get fieldTranslator => 'Traductor';

  @override
  String get fieldReads => 'Lectures';

  @override
  String get fieldCopies => 'Còpies';

  @override
  String get fieldTotalPages => 'Pàgines totals';

  @override
  String get fieldTotalBooks => 'Llibres totals';

  @override
  String get fieldCurrentPage => 'Pàgina actual';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldCollection => 'Col·lecció / Sèrie';

  @override
  String get fieldCollectionNumber => 'Número a la col·lecció';

  @override
  String get sectionBasicInfo => 'Informació bàsica';

  @override
  String get sectionCategories => 'Categories';

  @override
  String get sectionReadingStatus => 'Estat de lectura';

  @override
  String get sectionFormat => 'Format';

  @override
  String get sectionRating => 'Valoració';

  @override
  String get sectionImprint => 'Segell editorial';

  @override
  String get coverPickPhoto => 'Foto';

  @override
  String get coverPickUrl => 'URL';

  @override
  String get coverSearch => 'Cercar';

  @override
  String get coverUrlDialogTitle => 'URL de la portada';

  @override
  String get coverUrlHint => 'https://exemple.com/portada.jpg';

  @override
  String get coverDownloadError => 'No s\'ha pogut descarregar la imatge';

  @override
  String get imageProcessError => 'No s\'ha pogut processar la imatge';

  @override
  String get imageProcessing => 'Processant la imatge...';

  @override
  String get imagePreparing => 'Preparant la imatge...';

  @override
  String get imageOptimizing => 'Optimitzant la imatge...';

  @override
  String get cropCoverTitle => 'Retallar portada';

  @override
  String get cropImprintTitle => 'Retallar segell';

  @override
  String get tagSearchOrCreate => 'Cercar o crear categoria';

  @override
  String get tagCreateHint => 'Escriu i prem Retorn per afegir o crear';

  @override
  String get tagNoCategories => 'Encara no hi ha cap categoria creada';

  @override
  String get imprintSearch => 'Cercar segell editorial';

  @override
  String get requiredField => 'Camp obligatori';

  @override
  String get statusWantToRead => 'Per llegir';

  @override
  String get statusReading => 'Llegint';

  @override
  String get statusRead => 'Llegit';

  @override
  String get statusAbandoned => 'Abandonat';

  @override
  String get statusPaused => 'En pausa';

  @override
  String get ownershipStatusBought => 'Comprat';

  @override
  String get ownershipStatusGifted => 'Regalat';

  @override
  String get ownershipStatusBorrowed => 'Deixat';

  @override
  String get ownershipStatusReturned => 'Retornat';

  @override
  String get ownershipStatusSold => 'Venut';

  @override
  String get ownershipStatusOther => 'Altre';

  @override
  String get formatPaperback => 'Tapa blana';

  @override
  String get formatHardcover => 'Tapa dura';

  @override
  String get formatLeatherbound => 'Pell';

  @override
  String get formatRustic => 'Rústica';

  @override
  String get formatDigital => 'Digital';

  @override
  String get formatOther => 'Altre';

  @override
  String get bookDetailNotFound => 'Llibre no trobat';

  @override
  String get bookDetailPagePickerTitle => 'Pàgina actual';

  @override
  String get bookDetailNotesTitle => 'Notes personals';

  @override
  String get bookDetailNotesHint => 'Escriu les teves notes aquí...';

  @override
  String get bookDetailNotesEmpty => 'Toca per afegir notes...';

  @override
  String get bookDetailDeleteTitle => 'Eliminar llibre';

  @override
  String bookDetailDeleteConfirm(String title) {
    return 'Vols eliminar \"$title\"? Aquesta acció no es pot desfer.';
  }

  @override
  String get bookDetailDuplicateTitle => 'Duplicar llibre';

  @override
  String bookDetailDuplicateConfirm(String title) {
    return 'Vols crear una còpia exacta de \"$title\"?';
  }

  @override
  String get bookDetailNewReadingWholeBook => 'Tot el llibre';

  @override
  String get bookDetailNewReadingWholeBookDescription =>
      'Es registrarà una relectura completa a partir d\'avui.';

  @override
  String get bookDetailNewReadingSections => 'Seccions';

  @override
  String bookDetailNewReadingSectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seccions',
      one: '1 secció',
    );
    return '$_temp0';
  }

  @override
  String bookDetailNewReadingReadCount(Object count) {
    return 'Llegida ${count}x';
  }

  @override
  String get bookDetailNewReadingSelectSections =>
      'Seleccionar seccions per rellegir';

  @override
  String get bookDetailStartNewReadingPrompt =>
      'Vols començar una nova lectura?';

  @override
  String get bookDetailStartNewReadingTitle => 'Nova lectura';

  @override
  String get bookDetailStartNewReadingButton => 'Començar nova lectura';

  @override
  String get selectAll => 'Seleccionar-ho tot';

  @override
  String get bookDetailDeleteReadPrompt =>
      'Vols eliminar l\'última lectura en curs? Es perdran les dates d\'aquesta sessió.';

  @override
  String get bookDetailReadHistoryTitle => 'HISTORIAL DE LECTURES';

  @override
  String get bookDetailReadOngoing => 'en curs';

  @override
  String bookDetailReadNumber(int number) {
    return 'Lectura $number';
  }

  @override
  String bookDetailReadEditDialogTitle(Object number) {
    return 'Editar lectura $number';
  }

  @override
  String get bookDetailReadDeleteConfirm =>
      'Vols eliminar aquesta entrada de l\'historial?';

  @override
  String get bookDetailReadNumberLabel => 'Número de lectura';

  @override
  String get bookDetailFieldPages => 'PÀGINES';

  @override
  String get bookDetailFieldCategories => 'CATEGORIES';

  @override
  String get bookDetailFieldFormat => 'Format';

  @override
  String get bookDetailFieldRating => 'VALORACIÓ';

  @override
  String get bookDetailFieldImprintSection => 'SEGELL EDITORIAL';

  @override
  String get bookDetailFieldPersonalNotes => 'NOTES PERSONALS';

  @override
  String get bookDetailFieldAdded => 'Afegit';

  @override
  String get bookDetailFieldStarted => 'Inici lectura';

  @override
  String get bookDetailFieldFinished => 'Fi lectura';

  @override
  String get fieldOwnershipStatus => 'Estat de propietat';

  @override
  String get ownershipHistoryTitle => 'HISTORIAL DE PROPIETAT';

  @override
  String get ownershipLogEmpty =>
      'No hi ha cap esdeveniment de propietat registrat.';

  @override
  String get ownershipEventPerson => 'Persona / Qui';

  @override
  String get ownershipEventDate => 'Data';

  @override
  String get ownershipEventNotes => 'Notes';

  @override
  String pageProgress(String current, String total, String percent) {
    return '$current / $total pàgs. · $percent%';
  }

  @override
  String pageProgressShort(String current, String total) {
    return '$current / $total';
  }

  @override
  String pageSuffix(int count) {
    return '$count pàgs.';
  }

  @override
  String get pagesLabel => 'pàgines';

  @override
  String get shelvesTitle => 'Prestatgeries';

  @override
  String get shelvesSectionByStatus => 'Per estat';

  @override
  String get shelvesSectionMine => 'Prestatgeries';

  @override
  String get shelvesSectionManagement => 'Gestió';

  @override
  String get shelfAllBooks => 'Tots els llibres';

  @override
  String get shelfReading => 'Llegint';

  @override
  String get shelfRead => 'Llegits';

  @override
  String booksReadProgress(int readCount, int totalCount) {
    return '$readCount / $totalCount llibres llegits';
  }

  @override
  String get shelfWantToRead => 'Per llegir';

  @override
  String get shelfAbandoned => 'Abandonats';

  @override
  String get shelfPaused => 'En pausa';

  @override
  String get shelfNewTooltip => 'Nova prestatgeria';

  @override
  String get shelfEmpty => 'No tens cap prestatgeria personalitzada';

  @override
  String get shelfEmptySubtitle => 'Organitza les teves lectures com vulguis';

  @override
  String get shelvesAddFirstShelf => 'Crear prestatgeria';

  @override
  String get shelfBooksEmpty => 'Sense llibres en aquesta prestatgeria';

  @override
  String get shelfBooksEmptyHint =>
      'Els llibres que coincideixin amb els seus filtres apareixeran aquí.';

  @override
  String get shelfStatusBooksEmpty => 'No hi ha cap llibre aquí';

  @override
  String get shelfFormNew => 'Nova prestatgeria';

  @override
  String get shelfFormEdit => 'Editar prestatgeria';

  @override
  String get shelfFormNameLabel => 'Nom de la prestatgeria';

  @override
  String get collectionNameLabel => 'Nom de la col·lecció';

  @override
  String get shelfFormSectionStatus => 'Estat de lectura';

  @override
  String get shelfFormSectionTitle => 'Títol';

  @override
  String get shelfFormSectionAuthor => 'Autor';

  @override
  String get shelfFormSectionPublisher => 'Editorial';

  @override
  String get shelfFormSectionIsbn => 'ISBN';

  @override
  String get shelfFormSectionCollection => 'Col·lecció';

  @override
  String get shelfFormSectionCategories => 'Categories';

  @override
  String get shelfFormSectionImprint => 'Segell editorial';

  @override
  String get shelfFormHintTitle => 'Cerca al títol';

  @override
  String get shelfFormHintAuthor => 'Nom de l\'autor';

  @override
  String get shelfFormHintPublisher => 'Nom de l\'editorial';

  @override
  String get shelfFormHintIsbn => 'ISBN';

  @override
  String get shelfFormHintCollection => 'Nom de la col·lecció';

  @override
  String get shelfFormStatusAny => 'Qualsevol';

  @override
  String get shelfOptionEdit => 'Editar prestatgeria';

  @override
  String get shelfOptionDelete => 'Eliminar';

  @override
  String get shelfStatusLabelReading => 'Llegint';

  @override
  String get shelfStatusLabelRead => 'Llegits';

  @override
  String get shelfStatusLabelWantToRead => 'Per llegir';

  @override
  String get shelfStatusLabelAbandoned => 'Abandonats';

  @override
  String get shelfStatusLabelPaused => 'En pausa';

  @override
  String get managementCategories => 'Categories';

  @override
  String get managementCategoryCount => 'Núm. de llibres';

  @override
  String get managementImprints => 'Segells';

  @override
  String get managementCollections => 'Col·leccions';

  @override
  String get managementCategoryCloudCurve => 'Corba algorítmica (Llibres)';

  @override
  String get tagNone => 'Encara no hi ha cap categoria';

  @override
  String get tagNoneSubtitle =>
      'Les categories t\'ajuden a trobar llibres i a construir un mapa mental de la teva biblioteca';

  @override
  String get categoriesAddFirst => 'Nova categoria';

  @override
  String get tagNew => 'Nova categoria';

  @override
  String get tagNewDialogTitle => 'Nova categoria';

  @override
  String get tagNameLabel => 'Nom';

  @override
  String get tagColorLabel => 'Color';

  @override
  String get tagDeleteTitle => 'Eliminar categoria';

  @override
  String tagDeleteConfirm(String name) {
    return 'Vols eliminar \"$name\"?';
  }

  @override
  String get imprintNone => 'Encara no hi ha cap segell';

  @override
  String get imprintNoneSubtitle =>
      'Agrupa els teus llibres per editorials o els seus segells';

  @override
  String get imprintsAddFirst => 'Afegir segell';

  @override
  String get imprintNew => 'Nou segell';

  @override
  String get imprintNewDialogTitle => 'Nou segell editorial';

  @override
  String get imprintEditDialogTitle => 'Editar segell';

  @override
  String get imprintNameLabel => 'Nom del segell';

  @override
  String get imprintAddImageHint => 'Prem per afegir una imatge';

  @override
  String get imprintChangeImageHint => 'Prem per canviar la imatge';

  @override
  String get imprintUrlDialogTitle => 'URL de la imatge';

  @override
  String get imprintUrlHint => 'https://exemple.com/segell.jpg';

  @override
  String get imprintDeleteTitle => 'Eliminar segell';

  @override
  String imprintDeleteConfirm(String name) {
    return 'Vols eliminar \"$name\"?';
  }

  @override
  String get imprintNoImprints => 'No hi ha cap segell creat';

  @override
  String get collectionNone => 'Encara no hi ha cap col·lecció';

  @override
  String get collectionNoneSubtitle =>
      'Crea col·leccions i organitza els teus llibres';

  @override
  String get collectionsAddFirst => 'Nova col·lecció';

  @override
  String get collectionDeleteTitle => 'Eliminar col·lecció';

  @override
  String collectionDeleteConfirm(String name) {
    return 'Vols eliminar \"$name\"?';
  }

  @override
  String get onboardingWelcomeTitle => 'Benvingut a Openshelf';

  @override
  String get onboardingWelcomeSub => 'La teva biblioteca personal, reimaginada';

  @override
  String get onboardingOrganizeTitle => 'Organitza el teu món';

  @override
  String get onboardingOrganizeSub =>
      'Crea prestatgeries intel·ligents i col·leccions temàtiques';

  @override
  String get onboardingProgressTitle => 'Segueix el teu progrés';

  @override
  String get onboardingProgressSub =>
      'Objectius de lectura i estadístiques detallades';

  @override
  String get onboardingAddTitle => 'Afegeix a l\'instant';

  @override
  String get onboardingAddSub => 'Escaneja codis de barres o cerca al núvol';

  @override
  String get onboardingNext => 'Següent';

  @override
  String get onboardingStart => 'Comença ara';

  @override
  String get settingsApplyIcon => 'Aplicar canvi d\'icona';

  @override
  String get settingsDynamicIcon => 'Icona de l\'aplicació dinàmica';

  @override
  String get settingsDynamicIconSub =>
      'Canvia l\'icona de la pantalla d\'inici perquè coincideixi amb el color triat (L\'aplicació es reiniciarà)';

  @override
  String get settingsLibraryColumns => 'Columnes a la biblioteca';

  @override
  String get settingsLibraryColumnsSub =>
      'Ajusta el nombre de llibres per fila a la vista de quadrícula';

  @override
  String get settingsTitle => 'Ajusts';

  @override
  String get settingsSectionAppearance => 'Aparença';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema (automàtic)';

  @override
  String get settingsLanguageSpanish => 'Espanyol';

  @override
  String get settingsLanguageEnglish => 'Anglès';

  @override
  String get settingsLanguageFrench => 'Francès';

  @override
  String get settingsLanguageItalian => 'Italià';

  @override
  String get settingsLanguageCatalan => 'Català';

  @override
  String get settingsLanguagePortuguese => 'Portuguès (Portugal)';

  @override
  String get settingsLanguagePortugueseBR => 'Portuguès (Brasil)';

  @override
  String get settingsLanguageRussian => 'Rus';

  @override
  String get settingsThemeMode => 'Mode de tema';

  @override
  String get settingsThemeLight => 'Clar';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeDark => 'Fosc';

  @override
  String get settingsAccentColor => 'Color d\'accent';

  @override
  String get settingsAccentColorHint => 'Toca un color per aplicar-lo';

  @override
  String get settingsSectionStorage => 'Emmagatzematge';

  @override
  String get settingsCoversFolder => 'Carpeta de portades';

  @override
  String get settingsDatabase => 'Base de dades';

  @override
  String get settingsDefaultDir => 'Directori per defecte';

  @override
  String get settingsDbMoveTitle => 'Moure la base de dades';

  @override
  String get settingsDbMoveContent =>
      'Moure la base de dades requereix reiniciar l\'aplicació. Les dades es copiaran al nou directori. Vols continuar?';

  @override
  String get settingsDbMoveConfirm => 'Moure i reiniciar';

  @override
  String get settingsSectionSearch => 'Cerca de llibres';

  @override
  String get settingsSearchServer => 'Servidor';

  @override
  String get settingsSearchServerHint =>
      'S\'utilitzarà per cercar llibres per ISBN o títol';

  @override
  String get settingsSectionData => 'Gestió de dades';

  @override
  String get dataManagementOpenShelf => 'OpenShelf';

  @override
  String get dataManagementBookshelf => 'Bookshelf';

  @override
  String get dataManagementGoodreads => 'Goodreads';

  @override
  String get dataManagementLibraryThing => 'LibraryThing';

  @override
  String get dataManagementImport => 'Importar llibres';

  @override
  String get dataManagementExport => 'Exportar llibres';

  @override
  String dataManagementImportHint(String source) {
    return 'Importar des de CSV de $source';
  }

  @override
  String dataManagementImportHintJson(Object source) {
    return 'Importar des de JSON de $source';
  }

  @override
  String dataManagementExportHint(String source) {
    return 'Exportar a CSV de $source';
  }

  @override
  String dataManagementExportHintJson(Object source) {
    return 'Exportar a JSON de $source';
  }

  @override
  String get dataManagementRestoreBackup => 'Restaurar còpia de seguretat';

  @override
  String get dataManagementRestoreBackupHint =>
      'Restaurar des de CSV/ZIP de OpenShelf';

  @override
  String get dataManagementCreateBackup => 'Crear còpia de seguretat';

  @override
  String get dataManagementCreateBackupHint =>
      'Exportació completa amb opció de portades';

  @override
  String get settingsImportBookshelf => 'Importar des de Bookshelf';

  @override
  String get settingsImportBookshelfHint =>
      'Importar llibres des d\'un fitxer CSV';

  @override
  String get settingsExportCsv => 'Exportar biblioteca';

  @override
  String get settingsExportCsvHint =>
      'Exportar tots els llibres a un fitxer CSV';

  @override
  String get settingsFullBackup => 'Restaurar biblioteca';

  @override
  String get settingsFullBackupHint =>
      'Restaurar llibres des d\'una còpia de seguretat CSV';

  @override
  String get settingsAllFilesAccess => 'Accés a tots els fitxers';

  @override
  String get settingsAllFilesAccessSub =>
      'Necessari per moure la base de dades a carpetes externes (Android 11+)';

  @override
  String get settingsAllFilesAccessInfo =>
      'Aquest permís permet a Openshelf gestionar fitxers fora del seu directori privat. És necessari per moure la base de dades a una carpeta personalitzada.';

  @override
  String get settingsAutoNoCoverTitle => 'Prestatgeria sense portades';

  @override
  String get settingsAutoNoCoverSub =>
      'Crea automàticament una prestatgeria si falten portades';

  @override
  String get noCoverShelfTitle => 'Llibres sense portada';

  @override
  String get settingsCompressImagesTitle => 'Comprimir portades automàticament';

  @override
  String get settingsCompressImagesSub =>
      'Redueix el pes de les imatges en desar-les o importar-les';

  @override
  String get settingsBatchCompressTitle => 'Optimitzar la biblioteca ara';

  @override
  String get settingsBatchCompressSub =>
      'Comprimeix totes les portades existents que no estiguin optimitzades';

  @override
  String settingsBatchCompressSuccess(int count) {
    return 'S\'han optimitzat $count portades.';
  }

  @override
  String get exportTitle => 'Exportar biblioteca';

  @override
  String get exportCoversPrompt =>
      'Vols incloure les imatges de les portades a la còpia de seguretat? (Es crearà un fitxer ZIP juntament amb el CSV)';

  @override
  String get importRestoreCoversTitle => 'Restaurar portades';

  @override
  String get importRestoreCoversPrompt =>
      'Tens també un fitxer ZIP amb les portades per restaurar?';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get devDeleteAllBooks => 'ESBORRAR TOTS ELS LLIBRES (DEV)';

  @override
  String get settingsDevClearDbSub =>
      'Eina de desenvolupador: netejar base de dades';

  @override
  String get settingsDevDbCleared => 'Base de dades netejada';

  @override
  String get settingsImportSelectBackup =>
      'Seleccionar còpia de seguretat d\'Openshelf';

  @override
  String get settingsImportSelectCovers =>
      'Seleccionar ZIP de portades d\'Openshelf';

  @override
  String get devDeleteConfirmTitle => 'Vols buidar la biblioteca?';

  @override
  String get devDeleteConfirmContent =>
      'Això eliminará permanentment TOTS els llibres i categories. Només per a proves. Vols continuar?';

  @override
  String importSuccess(int count) {
    return 'Importació completada: s\'han afegit $count llibres.';
  }

  @override
  String importPartial(int added, int skipped) {
    return 'Importació parcial: $added afegits, $skipped omesos.';
  }

  @override
  String get settingsApiKeyTitle => 'Clau de l\'API de Google Books';

  @override
  String get settingsApiKeyConfigured =>
      'Clau configurada. Google Books està disponible.';

  @override
  String get settingsApiKeyMissing =>
      'Sense clau, Google Books utilitzarà Open Library com a alternativa.';

  @override
  String get settingsApiKeyHint => 'AIza...';

  @override
  String get settingsApiKeyShow => 'Mostra';

  @override
  String get settingsApiKeyHide => 'Amaga';

  @override
  String get settingsApiKeySave => 'Desar la clau';

  @override
  String get settingsApiKeySaved => 'Clau desada';

  @override
  String get settingsApiKeyClear => 'Esborrar la clau';

  @override
  String get settingsApiKeyHowTo => 'Com obtenir-la';

  @override
  String get settingsApiKeyInstructionsTitle =>
      'Com obtenir una clau de Google Books';

  @override
  String get settingsApiKeyStep1 =>
      'Obre console.cloud.google.com i inicia sessió amb el teu compte de Google.';

  @override
  String get settingsApiKeyStep2 =>
      'Crea un projecte nou (el nom és indiferent).';

  @override
  String get settingsApiKeyStep3 =>
      'Ves a API i serveis → Biblioteca, cerca \"Books API\" i activa-la.';

  @override
  String get settingsApiKeyStep4 =>
      'Ves a API i serveis → Credencials → Crear credencials → Clau d\'API.';

  @override
  String get settingsApiKeyStep5 =>
      'Opcional però recomanat: restringeix la clau només a la Books API.';

  @override
  String get settingsApiKeyStep6 =>
      'Copia la clau resultant (comença per \"AIza…\") i enganxa-la al camp de dalt.';

  @override
  String get settingsApiKeyNote =>
      'La clau és gratuïta i permet fins a 1.000 cerques diàries. No es comparteix amb ningú: es desa només en aquest dispositiu.';

  @override
  String get bookSearchHint => 'Títol, autor o ISBN...';

  @override
  String get bookSearchPrompt => 'Cerca per títol, autor o ISBN';

  @override
  String bookSearchNoResults(String query) {
    return 'Sense resultats per a \"$query\"';
  }

  @override
  String bookSearchProvidersNotice(String providers) {
    return 'Resultats de: $providers.';
  }

  @override
  String get bookSearchRecommended => 'RECOMANAT PER OPENSHELF';

  @override
  String get bookSearchRecommendedSource => 'Recomanat per Openshelf';

  @override
  String get bookSearchServerOpenLibrary => 'Open Library';

  @override
  String get bookSearchServerGoogleBooks => 'Google Books';

  @override
  String get bookSearchServerInventaire => 'Inventaire.io';

  @override
  String get bookSearchServerAnnasArchive => 'Anna\'s Archive';

  @override
  String get searchTabStatus => 'Estat';

  @override
  String get searchTabImprint => 'Segell';

  @override
  String get searchTabCategory => 'Categoria';

  @override
  String get searchTabCollection => 'Col·lecció';

  @override
  String searchFilterStatus(String value) {
    return 'Estat: $value';
  }

  @override
  String searchFilterImprint(String value) {
    return 'Segell: $value';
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
      other: '$count filtres actius',
      one: '1 filtre actiu',
    );
    return '$_temp0';
  }

  @override
  String get searchSaveAsShelf => 'Desar com a prestatgeria';

  @override
  String get shelfShowInLibrary => 'Mostra a la biblioteca';

  @override
  String get searchClearAll => 'Neteja-ho tot';

  @override
  String get addedToLibrary => 'Afegit a la biblioteca';

  @override
  String get errorDuplicateIsbn => 'Ja és a la biblioteca';

  @override
  String get bookDuplicateTitle => 'Llibre duplicat';

  @override
  String bookDuplicateContent(String isbn) {
    return 'Ja tens un llibre amb l\'ISBN $isbn a la teva biblioteca.';
  }

  @override
  String get bookSearchErrorNoApiKey =>
      'Google Books requereix una clau d\'API.\nConfigura-la a Ajusts → Cerca de llibres.';

  @override
  String get bookSearchErrorRateLimit =>
      'Google Books ha limitat les peticions.\nEspera un moment i torna-ho a provar.';

  @override
  String get bookSearchErrorNetwork =>
      'No s\'ha pogut connectar amb cap servidor.\nComprova la teva connexió i torna-ho a provar.';

  @override
  String get coverPickerTitle => 'Portades';

  @override
  String coverPickerIsbnLabel(String isbn) {
    return 'ISBN $isbn';
  }

  @override
  String get coverPickerNoResults =>
      'No s\'han trobat portades per a aquest llibre.';

  @override
  String get coverPickerNetworkError =>
      'No s\'ha pogut connectar. Comprova la teva connexió.';

  @override
  String coverPickerProgress(int loaded, int total) {
    return '$loaded / $total';
  }

  @override
  String get statsTitle => 'Estadístiques';

  @override
  String get statsPlaceholder => 'Les teves estadístiques apareixeran aquí';

  @override
  String get statsEmptySubtitle =>
      'Afegeix ginys per veure els teus hàbits de lectura, objectius i rècords personals.';

  @override
  String get statsAddFirstWidget => 'Afegir primer giny';

  @override
  String get statsAddWidgetTitle => 'Afegir giny';

  @override
  String get statsGoalTargetShelf => 'Prestatgeria objectiu';

  @override
  String searchFilterIsbnLabel(String isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String searchFilterLanguageLabel(String language) {
    return 'Idioma: $language';
  }

  @override
  String searchFilterAuthorLabel(String author) {
    return 'Autor: $author';
  }

  @override
  String searchFilterSubtitleLabel(String subtitle) {
    return 'Subtítol: $subtitle';
  }

  @override
  String searchFilterTranslatorLabel(String translator) {
    return 'Traductor: $translator';
  }

  @override
  String searchFilterPublisherLabel(String publisher) {
    return 'Editorial: $publisher';
  }

  @override
  String get statsGoalTitle => 'OBJECTIU';

  @override
  String get statsGoalFullTitle => 'OBJECTIU DE LECTURA';

  @override
  String get statsGoalUnitBooks => 'llibres';

  @override
  String get statsGoalUnitPages => 'pàgs.';

  @override
  String statsGoalRemaining(int count) {
    return 'En falten $count';
  }

  @override
  String get statsGoalCompleted => 'Fet!';

  @override
  String get statsGoalNew => 'Nou objectiu';

  @override
  String get statsGoalEdit => 'Editar objectiu';

  @override
  String get statsGoalDelete => 'Eliminar';

  @override
  String get statsGoalNameLabel => 'Nom (ex: Repte 2026)';

  @override
  String get statsGoalTypeLabel => 'Tipus';

  @override
  String get statsGoalTypeBooks => 'Llibres llegits';

  @override
  String get statsGoalTypePages => 'Pàgines llegides';

  @override
  String get statsGoalTargetLabel => 'Objectiu numèric';

  @override
  String get statsGoalFromLabel => 'Des de';

  @override
  String get statsGoalToLabel => 'Fins a';

  @override
  String get statsPagesTitle => 'PÀGINES';

  @override
  String get statsPagesSub => 'pàgines llegides';

  @override
  String get statsStreakTitle => 'RATXA';

  @override
  String get statsStreakSub => 'dies seguits';

  @override
  String get statsStatusTitle => 'ESTATS';

  @override
  String get statsAddedTitle => 'LLIBRES AFEGITS';

  @override
  String get statsAddedNoData => 'Sense dades';

  @override
  String get statsCategoriesTitle => 'CATEGORIES';

  @override
  String get statsYearsTitle => 'ANYS DE PUBLICACIÓ';

  @override
  String get statsReadingTitle => 'LECTURA';

  @override
  String get statsReadingNowTitle => 'LLEGINT ARA';

  @override
  String get statsReadingNone => 'Res en lectura';

  @override
  String get statsReadByYearTitle => 'LLIBRES LLEGITS PER ANY';

  @override
  String get statsCollectionsTitle => 'COL·LECCIONS';

  @override
  String get statsLastAddedTitle => 'ÚLTIMS AFEGITS';

  @override
  String get statsDailyReadingTitle => 'LECTURA DIÀRIA';

  @override
  String get statsAvgPagesTitle => 'MITJANA DE PÀGINES';

  @override
  String get statsAvgPagesSub => 'pàgines per llibre';

  @override
  String get statsOptPagesTitle => 'Pàgines totals';

  @override
  String get statsOptPagesSub => 'Total de pàgines llegides';

  @override
  String get statsOptStreakTitle => 'Ratxa';

  @override
  String get statsOptStreakSub => 'Dies consecutius llegint';

  @override
  String get statsOptGoalTitle => 'Objectiu de lectura';

  @override
  String get statsOptGoalSub => 'Llibres, prestatgeries o col·leccions';

  @override
  String get statsOptStatusTitle => 'Estats de lectura';

  @override
  String get statsOptStatusSub => 'Llibres per estat';

  @override
  String get statsOptCurrentTitle => 'Llibre actual';

  @override
  String get statsOptCurrentSub => 'Progrés de lectura en curs';

  @override
  String get statsOptAddedTimeTitle => 'Llibres afegits';

  @override
  String get statsOptAddedTimeSub => 'Gràfic temporal d\'adquisicions';

  @override
  String get statsOptCategoriesTitle => 'Categories';

  @override
  String get statsOptCategoriesSub => 'Distribució per gèneres';

  @override
  String get statsOptYearsTitle => 'Any de publicació';

  @override
  String get statsOptYearsSub => 'Histograma històric';

  @override
  String get statsOptReadYearTitle => 'Llegits per any';

  @override
  String get statsOptReadYearSub => 'Gràfic de lectura anual';

  @override
  String get statsOptCollectionsTitle => 'Col·leccions';

  @override
  String get statsOptCollectionsSub => 'Llibres per col·lecció';

  @override
  String get statsOptLastAddedTitle => 'Últims afegits';

  @override
  String get statsOptLastAddedSub => 'Acabats d\'arribar';

  @override
  String get statsOptAvgPagesTitle => 'Extensió mitjana';

  @override
  String get statsOptAvgPagesSub => 'Mitjana de pàgines per llibre';

  @override
  String get statsOptReadListTitle => 'Llista de llegits';

  @override
  String get statsOptReadListSub => 'Llibres llegits en un període';

  @override
  String get statsOptAvgCompletionTitle => 'Temps de lectura';

  @override
  String get statsOptAvgCompletionSub => 'Temps mitjà per acabar un llibre';

  @override
  String get statsOptDailyReadingTitle => 'Lectura diària';

  @override
  String get statsOptDailyReadingSub => 'Pàgines llegides per dia';

  @override
  String statsAvgCompletionValue(int days) {
    return '$days dies';
  }

  @override
  String get statsPeriodThisMonth => 'Llegits aquest mes';

  @override
  String get statsPeriodLast3Months => 'Últims 3 mesos';

  @override
  String get statsPeriodThisYear => 'Llegits aquest any';

  @override
  String get statsPeriodLast3Years => 'Últims 3 anys';

  @override
  String get tabMore => 'més';

  @override
  String get sortTitle => 'Ordena';

  @override
  String get openSettings => 'Obre els ajusts';

  @override
  String get permissionRequired => 'Permís necessari';

  @override
  String get paginationMarkersAndIndices => 'Seccions i marcadors';

  @override
  String get paginationSaveProgress => 'Desar el progrés';

  @override
  String get paginationAllPagesAssigned =>
      'Totes les pàgines ja han estat assignades.';

  @override
  String get paginationChooseColor => 'Tria un color';

  @override
  String paginationSegmentRequired(Object index) {
    return 'Segment $index: Tots els camps de pàgina són obligatoris.';
  }

  @override
  String paginationSegmentStartGreater(Object index) {
    return 'Segment $index: L\'inici no pot ser major que la fi.';
  }

  @override
  String paginationSegmentExceedsTotal(int index, int total) {
    return 'Segment $index: Els valors excedeixen el total de pàgines ($total).';
  }

  @override
  String paginationSegmentOverlap(String index1, String index2) {
    return 'El segment $index1 se solapa amb el segment $index2';
  }

  @override
  String get paginationAdvancedConfig => 'Configuració avançada';

  @override
  String get paginationBlocksSegments => 'BLOCS / SEGMENTS';

  @override
  String get paginationNoSegmentsDefined =>
      'No hi ha cap segment definit. S\'utilitza el rang 1-N per defecte.';

  @override
  String get paginationAddBlock => 'Afegir bloc';

  @override
  String get paginationAllPagesAssignedNote =>
      'Nota: Ja has assignat totes les pàgines disponibles.';

  @override
  String paginationPagesRemainingWarning(int count) {
    return 'Avís: Qeden $count pàgines físiques sense assignar.';
  }

  @override
  String get paginationPhysicalTotalNote =>
      'Nota: El total de pàgines es refereix a les pàgines físiques del llibre (fulls totals).';

  @override
  String get paginationCorrectErrors => 'CORREGEIX ELS SEGÜENTS ERRORS:';

  @override
  String get paginationMarkersLabels => 'MARCADORS / ETIQUETES';

  @override
  String get paginationMarkerDefaultName => 'Marcador';

  @override
  String get paginationSegmentsDefaultName => 'Bloc';

  @override
  String get paginationAddMarker => 'Afegir marcador';

  @override
  String get paginationLabelOptional => 'Etiqueta (opcional)';

  @override
  String get paginationType => 'Tipus:';

  @override
  String get paginationArabic => 'Aràbic';

  @override
  String get paginationRoman => 'Romà';

  @override
  String get paginationOffset => 'Desplaçament (offset)';

  @override
  String get paginationMarkerLabel => 'Etiqueta del marcador';

  @override
  String get paginationVisualPage => 'Pàgina visual';

  @override
  String get paginationVisualPageHint => 'Ex: xiv o 501';

  @override
  String paginationPhysicalLabel(Object page) {
    return 'Física: $page';
  }

  @override
  String get paginationAdjustsAutomatically => 'S\'ajusta automàticament';

  @override
  String get paginationVisualMode => 'Mode visual';

  @override
  String get paginationRestartFromZero => 'Començar des de 0 en mode visual';

  @override
  String paginationEquivalentPhysical(int start, int end) {
    return 'Equival a físiques: $start - $end';
  }

  @override
  String paginationSectionLabel(int index) {
    return 'Secció $index';
  }

  @override
  String paginationProgress(String current, String total) {
    return '$current / $total';
  }

  @override
  String get searchModeBasic => 'Bàsica';

  @override
  String get searchModeAdvanced => 'Avançada';

  @override
  String get searchModeBoolean => 'Booleana';

  @override
  String get searchAddCondition => 'Afegir condició';

  @override
  String get searchPreview => 'Vista prèvia';

  @override
  String get searchFieldTitle => 'Títol';

  @override
  String get searchFieldAuthor => 'Autor';

  @override
  String get searchFieldPublisher => 'Editorial';

  @override
  String get searchFieldIsbn => 'ISBN';

  @override
  String get searchFieldLanguage => 'Idioma';

  @override
  String get searchFieldOriginalTitle => 'Títol original';

  @override
  String get searchFieldOriginalLanguage => 'Idioma original';

  @override
  String get searchFieldYear => 'Any';

  @override
  String get searchFieldPages => 'Pàgines';

  @override
  String get searchFieldStatus => 'Estat';

  @override
  String get searchFieldCategory => 'Categoria';

  @override
  String get searchFieldImprint => 'Segell';

  @override
  String get searchFieldCollection => 'Col·lecció';

  @override
  String get searchFieldNoCover => 'Sense portada';

  @override
  String get searchFieldNotes => 'Notes';

  @override
  String get searchFieldHasNotes => 'Té notes';

  @override
  String get searchOpContains => 'conté';

  @override
  String get searchOpExactly => 'és exactament';

  @override
  String get searchOpStartsWith => 'comença per';

  @override
  String get searchOpIncludes => 'inclou';

  @override
  String get searchOpNotIncludes => 'no inclou';

  @override
  String get searchOpIncludesAll => 'inclou tots';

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
  String get searchOpIs => 'és';

  @override
  String get searchOpIsNot => 'no és';

  @override
  String get paginationCurrentPageShort => 'Pàg.';

  @override
  String get paginationStartPhysical => 'Inici (físic)';

  @override
  String get paginationEndPhysical => 'Fi (físic)';

  @override
  String get paginationStartVisual => 'Inici (visual)';

  @override
  String get paginationEndVisual => 'Fi (visual)';

  @override
  String get paginationAdvancedButton => 'Avançada';

  @override
  String get unknownAuthor => 'Desconegut';

  @override
  String get storagePermissionExplanation =>
      'Per seleccionar una portada cal que concedeixis accés a l\'emmagatzematge. Pots fer-ho des dels ajusts de l\'aplicació.';

  @override
  String get cameraPermissionExplanation =>
      'Per fer una foto cal que concedeixis accés a la càmera. Pots fer-ho des dels ajusts de l\'aplicació.';

  @override
  String get settingsAutoPruneTagsTitle => 'Netejar categories orfes';

  @override
  String get settingsAutoPruneTagsSub =>
      'Elimina automàticament les categories que no s\'utilitzen en cap llibre';

  @override
  String get settingsExcludedPruneTagsTitle => 'Categories excloses';

  @override
  String settingsExcludedPruneTagsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories protegides',
      one: '1 categoria protegida',
      zero: 'Sense categories excloses',
    );
    return '$_temp0';
  }

  @override
  String get settingsPruneWarningTitle => 'Categories orfes detectades';

  @override
  String get settingsPruneWarningContent =>
      'Activar aquesta opció eliminarà les següents categories perquè no s\'utilitzen en cap llibre. Vols continuar?';

  @override
  String get settingsAutomationTitle => 'Automatització';

  @override
  String get removeFromCollection => 'Eliminar de la col·lecció';

  @override
  String get removeFromImprint => 'Eliminar del segell';

  @override
  String get removeFromCategory => 'Eliminar de la categoria';

  @override
  String get workEditionsEmpty =>
      'No s\'han pogut carregar edicions addicionals.';

  @override
  String get workEditionsUseGeneral => 'Utilitzar metadades generals';

  @override
  String workEditionsCount(int count) {
    return '$count ed.';
  }

  @override
  String get settingsLanguageGerman => 'Alemany';

  @override
  String bulkSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionats',
      one: '1 seleccionat',
    );
    return '$_temp0';
  }

  @override
  String get bulkActionEdit => 'Edició massiva';

  @override
  String get bulkActionDuplicate => 'Duplicar';

  @override
  String get bulkActionDelete => 'Eliminar';

  @override
  String get bulkDeleteTitle => 'Eliminar llibres';

  @override
  String bulkDeleteConfirm(int count) {
    return 'Vols eliminar els $count llibres seleccionats? Aquesta acció no es pot desfer.';
  }

  @override
  String bulkEditTitle(int count) {
    return 'Editar $count llibres';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return 'S\'han actualitzat $count llibres';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return 'S\'han duplicat $count llibres';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return 'S\'han eliminat $count llibres';
  }

  @override
  String get padlockLockedHint => 'Camp bloquejat (sense canvis)';

  @override
  String get padlockUnlockedHint => 'Camp desbloquejat (s\'aplicarà a tots)';

  @override
  String get bulkNotesMode => 'Mode de notes';

  @override
  String get bulkNotesModeOverwrite => 'Reemplaçar nota existent';

  @override
  String get bulkNotesModeAppend => 'Afegir al final de la nota';

  @override
  String get bulkEditNoFieldsUnlocked =>
      'Desbloqueja almenys un camp per aplicar canvis';

  @override
  String get authorMultiHelpTitle => 'Múltiples autors';

  @override
  String get authorMultiHelpContent =>
      'Pots indicar múltiples autors separant-los amb punt i coma (;), barra (/) o coma (,). L\'autocompletat et suggerirà noms individuals per a cada autor.';

  @override
  String get translatorMultiHelpTitle => 'Múltiples traductors';

  @override
  String get translatorMultiHelpContent =>
      'Pots indicar múltiples traductors separant-los amb punt i coma (;), barra (/) o coma (,). L\'autocompletat et suggerirà noms individuals per a cada traductor.';

  @override
  String get narratorMultiHelpTitle => 'Diversos narradors';

  @override
  String get narratorMultiHelpContent =>
      'Pots indicar diversos narradors separant-los amb punt i coma (;), barra (/) o coma (,). L\'autocompletat et suggerirà noms individuals per a cada narrador.';

  @override
  String get padlockResetTitle => 'Bloquejar camp?';

  @override
  String get padlockResetContent =>
      'Es perdran els canvis introduïts en aquest camp. Vols continuar?';

  @override
  String get storageDbMoveSuccess =>
      'Base de dades moguda correctament. Reiniciant l\'aplicació...';

  @override
  String get storageDbErrorNotWritable =>
      'No es pot escriure a la carpeta seleccionada. Prova una altra ubicació.';

  @override
  String get storageDbErrorNeedsAllFiles =>
      'No es pot escriure a la carpeta seleccionada. A Android 11 o superior, activa «Accés a tots els fitxers» a la configuració d\'emmagatzematge per fer servir carpetes externes.';

  @override
  String get storageDbErrorSameFolder =>
      'La base de dades ja és a la carpeta seleccionada.';

  @override
  String get storageDbErrorSourceMissing =>
      'No s\'ha trobat el fitxer de la base de dades actual.';

  @override
  String get storageDbErrorCloseFailed =>
      'No s\'ha pogut tancar la base de dades de manera segura. No s\'ha mogut res; torna-ho a provar.';

  @override
  String get storageDbErrorCopyFailed =>
      'Error en copiar la base de dades. Les teves dades no han canviat. Reiniciant l\'aplicació...';

  @override
  String storageCoversMoved(int count) {
    return 'Portades mogudes: $count';
  }

  @override
  String get dbMissingTitle => 'Biblioteca no trobada';

  @override
  String dbMissingBody(String path) {
    return 'No s\'ha trobat la base de dades de la biblioteca a la carpeta personalitzada:\n$path\n\nSi és en un emmagatzematge extraïble, connecta\'l i torna-ho a provar. També pots tornar a la ubicació predeterminada, que obrirà la biblioteca existent o en crearà una de buida.';
  }

  @override
  String get dbMissingUseDefault => 'Fes servir la ubicació predeterminada';

  @override
  String get bookFormFinishDateRequired =>
      'La data de finalització és obligatòria quan el llibre està marcat com a Llegit';

  @override
  String get ownershipEventDeleteConfirm =>
      'Vols eliminar aquesta entrada de l\'historial de propietat?';

  @override
  String get mediaTypeReading => 'Lectura';

  @override
  String get mediaTypeAudio => 'Àudio';

  @override
  String get mediaTypeBoth => 'Tots dos';

  @override
  String get fieldNarrator => 'Narrador';

  @override
  String get fieldPlatform => 'Plataforma';

  @override
  String get fieldDuration => 'Durada total';

  @override
  String get fieldAudioPosition => 'Posició actual';

  @override
  String get durationInvalid => 'Fes servir hh:mm o un nombre d\'hores';

  @override
  String get audioPositionBeyondDuration => 'La posició supera la durada total';

  @override
  String get audioProgressTitle => 'Progrés d\'escolta';

  @override
  String get audioDurationMissing =>
      'Indica la durada total a la fitxa del llibre per registrar el progrés';

  @override
  String audioProgress(String current, String total, String percent) {
    return '$current / $total · $percent%';
  }

  @override
  String get fieldAudioPublisher => 'Editorial de l\'àudio';

  @override
  String get fieldAudioIdentifier => 'ISBN / ASIN de l\'àudio';

  @override
  String get mixedStartTitle => 'On comences?';

  @override
  String get mixedStartPage => 'Pàgina d\'inici';

  @override
  String get mixedStartPosition => 'Posició d\'inici';

  @override
  String mixedLastAudio(String position) {
    return 'Últim àudio: $position';
  }

  @override
  String mixedLastPage(String page) {
    return 'Última pàgina llegida: $page';
  }

  @override
  String get mixedOverlapWarning =>
      'Comences abans d\'on ho vas deixar en aquest mitjà: aquest tram es comptarà una sola vegada.';

  @override
  String get mixedSkip => 'Continua on ho vaig deixar';

  @override
  String get mixedContinue => 'Continua';

  @override
  String get mixedInvalidPage => 'Introdueix una pàgina vàlida';

  @override
  String get mixedSuggested => 'Estimació segons les seccions';

  @override
  String get audioAnchorStart => 'Inici a l\'àudio';

  @override
  String get audioAnchorEnd => 'Final a l\'àudio';

  @override
  String get audioAnchorMarker => 'Posició a l\'àudio';

  @override
  String get audioSectionStart => 'Inici';

  @override
  String get audioSectionEnd => 'Final';

  @override
  String get audioSectionsButton => 'Seccions';

  @override
  String get fieldMediaType => 'Tipus de mitjà';

  @override
  String get statsListeningTitle => 'ESCOLTA';

  @override
  String get statsListeningSub => 'temps escoltat';

  @override
  String get statsDailyListeningTitle => 'ESCOLTA DIÀRIA';

  @override
  String get statsOptListeningTitle => 'Temps escoltat';

  @override
  String get statsOptListeningSub => 'Total d\'hores d\'audiollibre escoltades';

  @override
  String get statsOptDailyListeningTitle => 'Escolta diària';

  @override
  String get statsOptDailyListeningSub => 'Hores escoltades per dia';

  @override
  String get statsGoalTypeListening => 'Hores escoltades';

  @override
  String get statsGoalTargetTimeLabel => 'Objectiu (hh:mm o hores)';

  @override
  String statsGoalRemainingTime(String time) {
    return 'En falten $time';
  }

  @override
  String get statsHeatmapTitle => 'ACTIVITAT';

  @override
  String get statsOptHeatmapTitle => 'Mapa d\'activitat';

  @override
  String get statsOptHeatmapSub => 'Calendari de dies de lectura i escolta';

  @override
  String get statsHeatmapAll => 'Tot';

  @override
  String get statsHeatmapPages => 'Pàgines';

  @override
  String get statsHeatmapListening => 'Escolta';

  @override
  String statsHeatmapActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies actius',
      one: '1 dia actiu',
    );
    return '$_temp0';
  }

  @override
  String get statsRangeAllTime => 'Des de sempre';

  @override
  String get statsRangeThisMonth => 'Aquest mes';

  @override
  String get statsRangeLast3Months => 'Últims 3 mesos';

  @override
  String get statsRangeThisYear => 'Aquest any';

  @override
  String get statsRangeLast3Years => 'Últims 3 anys';

  @override
  String get statsAvgPagesSubRead => 'pàgines per llibre llegit';

  @override
  String get statsBooksReadTitle => 'LLIBRES LLEGITS';

  @override
  String get statsBooksReadSub => 'lectures acabades';

  @override
  String get statsOptBooksReadTitle => 'Llibres llegits';

  @override
  String get statsOptBooksReadSub => 'Lectures acabades en un període';

  @override
  String get statsHeatmapScale => 'Llindar d\'intensitat';

  @override
  String get statsHeatmapScalePages => 'Pàgines al dia per al màxim';

  @override
  String get statsHeatmapScaleListening => 'Escolta al dia per al màxim';

  @override
  String get statsHeatmapScaleAutoHint => 'Automàtic';

  @override
  String get statsHeatmapScaleHelp =>
      'Buit: el dia més actiu marca el màxim. L\'escala és logarítmica, de manera que els dies normals continuen veient-se encara que n\'hi hagi un d\'excepcional.';

  @override
  String get settingsLanguageChinese => 'Xinès simplificat';

  @override
  String get onboardingSkip => 'Omet';

  @override
  String get onboardingWelcomeBody =>
      'Tot es desa al teu dispositiu, sense comptes ni anuncis. En uns quants passos pots portar-hi la teva biblioteca i deixar l\'app al teu gust.';

  @override
  String get onboardingLibraryTitle => 'Porta la teva biblioteca';

  @override
  String get onboardingLibraryText =>
      'Importa des d\'una altra app o restaura una còpia d\'Openshelf. També pots començar amb la biblioteca buida.';

  @override
  String get onboardingLibraryEmpty =>
      'La teva biblioteca és buida. Pots afegir llibres més tard escanejant o cercant.';

  @override
  String onboardingLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La teva biblioteca té $count llibres',
      one: 'La teva biblioteca té 1 llibre',
    );
    return '$_temp0';
  }

  @override
  String get onboardingSourcesTitle => 'On busca els llibres';

  @override
  String get onboardingSourcesText =>
      'Quan escaneges o cerques un llibre, Openshelf consulta aquestes fonts obertes. Les pots activar, desactivar i ordenar a Configuració.';

  @override
  String get onboardingSourceOpenLibrary =>
      'Catàleg obert d\'Internet Archive. És la font principal i no cal configurar-la.';

  @override
  String get onboardingSourceGoogleBooks =>
      'Amplia la cobertura. Funciona millor amb la teva pròpia clau gratuïta, que és opcional.';

  @override
  String get onboardingSourceInventaire =>
      'Base de dades lliure i col·laborativa, basada en Wikidata.';

  @override
  String get onboardingAppearanceTitle => 'Idioma i tema';

  @override
  String get onboardingAppearanceText =>
      'Tria com vols veure l\'app. Ho pots canviar quan vulguis.';

  @override
  String get onboardingDoneTitle => 'Tot a punt';

  @override
  String get onboardingDoneText =>
      'Pots canviar tot això quan vulguis a Configuració.';

  @override
  String get onboardingTipsSwitch => 'Mostra consells en fer servir l\'app';

  @override
  String get onboardingTipsSwitchSub =>
      'Avisos breus la primera vegada que obris cada pantalla.';

  @override
  String get tipLibraryAddTitle => 'Afegeix llibres';

  @override
  String get tipLibraryAddText =>
      'Escaneja un codi de barres, cerca per títol o ISBN, o repassa l\'historial de cerques.';

  @override
  String get tipLibrarySearchTitle => 'Cerca';

  @override
  String get tipLibrarySearchText =>
      'Escriu per trobar llibres per títol, autor o ISBN. A dalt tries el mode: bàsica, avançada o booleana.';

  @override
  String get tipLibrarySelectTitle => 'Selecció múltiple';

  @override
  String get tipLibrarySelectText =>
      'Mantén premut un llibre per seleccionar-ne diversos i duplicar-los, esborrar-los o editar-los alhora.';

  @override
  String get tipDetailProgressTitle => 'Registra el progrés';

  @override
  String get tipDetailProgressText =>
      'Toca aquí per anotar fins on has llegit o escoltat. Cada avenç queda a l\'historial i a les estadístiques.';

  @override
  String get tipDetailSectionsTitle => 'Seccions i marcadors';

  @override
  String get tipDetailSectionsText =>
      'Aquí veus el progrés de cada secció i els marcadors del llibre. Toca una secció per continuar-hi llegint.';

  @override
  String get tipDetailRereadsTitle => 'Relectures i historial';

  @override
  String get tipDetailRereadsText =>
      'A Detalls pots començar una relectura, completa o només d\'algunes seccions, i consultar l\'historial de lectures i de propietat.';

  @override
  String get tipFormMediaTitle => 'Format i mitjà';

  @override
  String get tipFormMediaText =>
      'Indica si el llibre és per llegir, escoltar o totes dues coses. El format físic es tria just a sota.';

  @override
  String get tipFormPaginationTitle => 'Paginació avançada';

  @override
  String get tipFormPaginationText =>
      'Divideix el llibre en seccions amb numeració pròpia (romans, aràbics) i afegeix marcadors per seguir el progrés per parts.';

  @override
  String get tipFormImprintsTitle => 'Segells i col·leccions';

  @override
  String get tipFormImprintsText =>
      'A Detalls hi assignes el segell editorial, les col·leccions i les categories del llibre.';

  @override
  String get tipShelvesSmartTitle => 'Prestatgeries intel·ligents';

  @override
  String get tipShelvesSmartText =>
      'Crea prestatgeries a partir de filtres: s\'actualitzen soles quan afegeixes llibres que hi encaixen.';

  @override
  String get tipShelvesCategoriesTitle => 'Categories, segells i col·leccions';

  @override
  String get tipShelvesCategoriesText =>
      'Des d\'aquí gestiones les teves categories, els segells editorials que cures i les teves col·leccions.';

  @override
  String get tipStatsAddTitle => 'Afegeix ginys';

  @override
  String get tipStatsAddText =>
      'Tria quines estadístiques vols veure: pàgines, ratxes, objectius, mapa d\'activitat i més.';

  @override
  String get tipStatsArrangeTitle => 'Organitza';

  @override
  String get tipStatsArrangeText =>
      'Toca aquí per moure, redimensionar o treure ginys. Torna a tocar per acabar.';

  @override
  String get tipStatsConfigureTitle => 'Ajusta cada giny';

  @override
  String get tipStatsConfigureText =>
      'Alguns ginys tenen un menú ⋮ per triar el període, què mesuren o el llindar. Els objectius s\'editen tocant-los.';

  @override
  String get tipNext => 'Següent';

  @override
  String get tipDone => 'Entesos';

  @override
  String get tipSkipAll => 'Omet els consells';

  @override
  String get settingsShowTipsAgain => 'Torna a mostrar els consells';

  @override
  String get settingsShowTipsAgainSub =>
      'Torna a mostrar els avisos de cada pantalla';

  @override
  String get settingsTipsReset =>
      'Els consells tornaran a aparèixer en obrir cada pantalla';

  @override
  String get tipLibrarySortTitle => 'Ordena';

  @override
  String get tipLibrarySortText =>
      'Tria com s\'ordena la biblioteca. Arrossega els criteris per fixar-ne la prioritat i canvia el sentit de cadascun.';

  @override
  String get tipLibrarySettingsTitle => 'Configuració de la vista';

  @override
  String get tipLibrarySettingsText =>
      'Aquí decideixes què mostra cada llibre a la biblioteca. Vegem-ho.';

  @override
  String get tipDisplayFieldsTitle => 'Camps de cada llibre';

  @override
  String get tipDisplayFieldsText =>
      'Activa les dades que vols veure a cada llibre i arrossega-les per la nansa per canviar-ne l\'ordre.';

  @override
  String get tipDisplayAppSettingsTitle => 'Configuració de l\'app';

  @override
  String get tipDisplayAppSettingsText =>
      'Aquest botó porta a tota la configuració: aparença, cerca, emmagatzematge, importació i còpies de seguretat.';

  @override
  String get tipLibrarySearchAdvancedTitle => 'Cerca avançada';

  @override
  String get tipLibrarySearchAdvancedText =>
      'Cerca per camps concrets (títol, autor, editorial, ISBN, idioma, notes o dates de lectura) i filtra a les seves pestanyes per estat, format i mitjà, segell, categoria o col·lecció.';

  @override
  String get tipLibrarySearchBooleanTitle => 'Cerca booleana';

  @override
  String get tipLibrarySearchBooleanText =>
      'Encadena condicions sobre qualsevol camp i tria com es combinen, per al que els filtres no abasten. Una cerca amb filtres es pot desar com a prestatgeria.';

  @override
  String get whatsNewTitle => 'Novetats';

  @override
  String whatsNewVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get whatsNewFullNotes =>
      'Les notes completes de cada versió són a la pàgina de releases d\'Openshelf a GitHub.';

  @override
  String get whatsNewShowTips => 'Mostra consells per l\'app';

  @override
  String get whatsNewClose => 'Tanca';

  @override
  String get whatsNew16AudioTitle => 'Audiollibres i mode mixt';

  @override
  String get whatsNew16AudioText =>
      'Registra llibres en paper, en àudio o en tots dos. El progrés mixt combina pàgines i temps, amb un segment per a cada mitjà.';

  @override
  String get whatsNew16ListeningTitle => 'Estadístiques d\'escolta';

  @override
  String get whatsNew16ListeningText =>
      'Temps escoltat, un mapa d\'activitat i objectius d\'escolta al costat dels de lectura.';

  @override
  String get whatsNew16RereadsTitle => 'Relectures per seccions';

  @override
  String get whatsNew16RereadsText =>
      'Les relectures també funcionen per seccions, i l\'historial separa les pàgines llegides del temps escoltat.';

  @override
  String get whatsNew16FiltersTitle => 'Filtra per mitjà';

  @override
  String get whatsNew16FiltersText =>
      'La cerca avançada i les prestatgeries intel·ligents filtren per paper, àudio o mixt.';

  @override
  String get whatsNew16CropTitle => 'Retall 2:3';

  @override
  String get whatsNew16CropText =>
      'Nou format vertical 2:3 en retallar cobertes.';

  @override
  String get whatsNew17TipsTitle => 'Consells per l\'app';

  @override
  String get whatsNew17TipsText =>
      'Cada pantalla pot explicar-ne els controls la primera vegada que l\'obres. Activa\'ls aquí sota o des de la configuració.';

  @override
  String get whatsNew17StatsTitle => 'Estadístiques per període';

  @override
  String get whatsNew17StatsText =>
      'Els widgets de pàgines i de mitjana de pàgines trien el període, hi ha un widget nou de llibres llegits i el mapa d\'activitat té un llindar configurable.';

  @override
  String get whatsNew17ChineseTitle => 'Xinès simplificat';

  @override
  String get whatsNew17ChineseText =>
      'Openshelf ja està en xinès simplificat, i el que falti per traduir en qualsevol idioma apareix en anglès.';
}
