// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'Openshelf';

  @override
  String errorPrefix(String message) {
    return 'Памылка: $message';
  }

  @override
  String errorGeneric(String error) {
    return 'Памылка: $error';
  }

  @override
  String criticalStartError(String error) {
    return 'Памылка падчас запуску праграмы: $error»';
  }

  @override
  String get navLibrary => 'Біблятэка';

  @override
  String get navShelves => 'Паліцы';

  @override
  String get navStats => 'Статыстыка';

  @override
  String get libraryTitle => 'Бібліятэка';

  @override
  String get libraryEmpty => 'Ваша бібліятэка пустая';

  @override
  String get libraryEmptyHint => 'Якая будзе ваша першая кніга?';

  @override
  String get libraryAddFirstBook => 'Дадаць першую кнігу';

  @override
  String get libraryNoResults => 'Няма вынікаў';

  @override
  String get libraryNoResultsHint => 'Паспрабуйце іншыя фільтры';

  @override
  String get addBook => 'Дадаць кнігу';

  @override
  String get displaySettings => 'Паказаць у бібліятэцы';

  @override
  String get displaySettingsDragHint => 'Перацягніце, каб змяніць парадак';

  @override
  String get settingsButton => '';

  @override
  String get fieldAuthor => '';

  @override
  String get fieldPublisher => '';

  @override
  String get fieldYear => '';

  @override
  String get fieldRating => '';

  @override
  String get fieldTags => '';

  @override
  String get fieldReadingProgress => '';

  @override
  String get fieldStatusChip => '';

  @override
  String get searchHint => '';

  @override
  String get filterAuthor => '';

  @override
  String get filterIsbn => '';

  @override
  String get filterPublisher => '';

  @override
  String get filterCollection => '';

  @override
  String get filterImprintLabel => '';

  @override
  String imprintBookCount(int count) {
    return '';
  }

  @override
  String get filterTagsLabel => '';

  @override
  String get done => '';

  @override
  String get loading => '';

  @override
  String get loadingImport => '';

  @override
  String get loadingExport => '';

  @override
  String get exportProgressData => '';

  @override
  String get exportProgressMedia => '';

  @override
  String get exportProgressCompress => '';

  @override
  String get exportProgressFinalize => '';

  @override
  String exportSaveSuccess(String path) {
    return '';
  }

  @override
  String get cancel => '';

  @override
  String get save => '';

  @override
  String get delete => '';

  @override
  String get create => '';

  @override
  String get edit => '';

  @override
  String get duplicate => '';

  @override
  String get photo => '';

  @override
  String get url => '';

  @override
  String get download => '';

  @override
  String get retry => '';

  @override
  String get share => '';

  @override
  String get saveToDevice => '';

  @override
  String get addBookModalTitle => '';

  @override
  String get addBookModalSubtitle => '';

  @override
  String get addManually => '';

  @override
  String get addManuallySubtitle => '';

  @override
  String get searchBook => '';

  @override
  String get searchBookSubtitle => '';

  @override
  String get scanBarcode => '';

  @override
  String get scanBarcodeSubtitle => '';

  @override
  String get scanIsbnText => '';

  @override
  String get scanIsbnTextSubtitle => '';

  @override
  String get scanIsbnSelect => '';

  @override
  String get scanOcrHoldMessage => '';

  @override
  String get scanBarcodePermission => '';

  @override
  String get scanBatch => '';

  @override
  String get scanBatchSubtitle => '';

  @override
  String get searchHistoryTitle => 'Гісторыя пошуку і сканавання';

  @override
  String get searchHistorySubtitle =>
      'Прагляд мінулых пошукаў і няўдалых/афлайн сканаванняў';

  @override
  String get searchHistoryEmpty =>
      'Гісторыя пошуку або сканавання пакуль пустая';

  @override
  String get searchHistoryClear => 'Ачысціць гісторыю';

  @override
  String get searchHistoryTypeBarcode => 'Сканаванне штрых-кода';

  @override
  String get searchHistoryTypeBatch => 'Пакетнае сканаванне';

  @override
  String get searchHistoryTypeText => 'Тэкставы пошук';

  @override
  String get searchHistoryStatusSuccess => 'СПЯХ';

  @override
  String get searchHistoryStatusFailed => 'ПАМЫЛКА';

  @override
  String get searchHistoryStatusPending => 'У АПРАЦОЎЦЫ';

  @override
  String get searchHistorySaved => 'Захавана ў гісторыю';

  @override
  String get scanModeBarcode => '';

  @override
  String get scanModeIsbn => '';

  @override
  String get bookFormNewTitle => '';

  @override
  String get bookFormEditTitle => '';

  @override
  String get tabMain => '';

  @override
  String get tabDetails => '';

  @override
  String get fieldTitle => '';

  @override
  String get fieldSubtitle => '';

  @override
  String get fieldDescription => '';

  @override
  String get fieldIsbn => '';

  @override
  String get fieldLanguage => '';

  @override
  String get fieldIsTranslation => '';

  @override
  String get fieldOriginalTitle => '';

  @override
  String get fieldOriginalLanguage => '';

  @override
  String get fieldTranslator => '';

  @override
  String get fieldReads => '';

  @override
  String get fieldCopies => '';

  @override
  String get fieldTotalPages => '';

  @override
  String get fieldTotalBooks => '';

  @override
  String get fieldCurrentPage => '';

  @override
  String get fieldNotes => '';

  @override
  String get fieldCollection => '';

  @override
  String get fieldCollectionNumber => '';

  @override
  String get sectionBasicInfo => '';

  @override
  String get sectionCategories => '';

  @override
  String get sectionReadingStatus => '';

  @override
  String get sectionFormat => '';

  @override
  String get sectionRating => '';

  @override
  String get sectionImprint => '';

  @override
  String get coverPickPhoto => '';

  @override
  String get coverPickUrl => '';

  @override
  String get coverSearch => '';

  @override
  String get coverUrlDialogTitle => '';

  @override
  String get coverUrlHint => '';

  @override
  String get coverDownloadError => '';

  @override
  String get imageProcessError => '';

  @override
  String get imageProcessing => '';

  @override
  String get imagePreparing => '';

  @override
  String get imageOptimizing => '';

  @override
  String get cropCoverTitle => '';

  @override
  String get cropImprintTitle => '';

  @override
  String get tagSearchOrCreate => '';

  @override
  String get tagCreateHint => '';

  @override
  String get tagNoCategories => '';

  @override
  String get imprintSearch => '';

  @override
  String get requiredField => '';

  @override
  String get statusWantToRead => '';

  @override
  String get statusReading => '';

  @override
  String get statusRead => '';

  @override
  String get statusAbandoned => '';

  @override
  String get statusPaused => '';

  @override
  String get ownershipStatusBought => '';

  @override
  String get ownershipStatusGifted => '';

  @override
  String get ownershipStatusBorrowed => '';

  @override
  String get ownershipStatusReturned => '';

  @override
  String get ownershipStatusSold => '';

  @override
  String get ownershipStatusOther => '';

  @override
  String get formatPaperback => '';

  @override
  String get formatHardcover => '';

  @override
  String get formatLeatherbound => '';

  @override
  String get formatRustic => '';

  @override
  String get formatDigital => '';

  @override
  String get formatOther => '';

  @override
  String get bookDetailNotFound => '';

  @override
  String get bookDetailPagePickerTitle => '';

  @override
  String get bookDetailNotesTitle => '';

  @override
  String get bookDetailNotesHint => '';

  @override
  String get bookDetailNotesEmpty => '';

  @override
  String get bookDetailDeleteTitle => '';

  @override
  String bookDetailDeleteConfirm(String title) {
    return '';
  }

  @override
  String get bookDetailDuplicateTitle => '';

  @override
  String bookDetailDuplicateConfirm(String title) {
    return '';
  }

  @override
  String get bookDetailNewReadingWholeBook => '';

  @override
  String get bookDetailNewReadingWholeBookDescription => '';

  @override
  String get bookDetailNewReadingSections => '';

  @override
  String bookDetailNewReadingSectionsCount(int count) {
    return '';
  }

  @override
  String bookDetailNewReadingReadCount(Object count) {
    return '';
  }

  @override
  String get bookDetailNewReadingSelectSections => '';

  @override
  String get bookDetailStartNewReadingPrompt => '';

  @override
  String get bookDetailStartNewReadingTitle => '';

  @override
  String get bookDetailStartNewReadingButton => '';

  @override
  String get selectAll => '';

  @override
  String get bookDetailDeleteReadPrompt => '';

  @override
  String get bookDetailReadHistoryTitle => '';

  @override
  String get bookDetailReadOngoing => '';

  @override
  String bookDetailReadNumber(int number) {
    return '';
  }

  @override
  String bookDetailReadEditDialogTitle(Object number) {
    return '';
  }

  @override
  String get bookDetailReadDeleteConfirm => '';

  @override
  String get bookDetailReadNumberLabel => '';

  @override
  String get bookDetailFieldPages => '';

  @override
  String get bookDetailFieldCategories => '';

  @override
  String get bookDetailFieldFormat => '';

  @override
  String get bookDetailFieldRating => '';

  @override
  String get bookDetailFieldImprintSection => '';

  @override
  String get bookDetailFieldPersonalNotes => '';

  @override
  String get bookDetailFieldAdded => '';

  @override
  String get bookDetailFieldStarted => '';

  @override
  String get bookDetailFieldFinished => '';

  @override
  String get fieldOwnershipStatus => '';

  @override
  String get ownershipHistoryTitle => '';

  @override
  String get ownershipLogEmpty => '';

  @override
  String get ownershipEventPerson => '';

  @override
  String get ownershipEventDate => '';

  @override
  String get ownershipEventNotes => '';

  @override
  String pageProgress(String current, String total, String percent) {
    return '';
  }

  @override
  String pageProgressShort(String current, String total) {
    return '';
  }

  @override
  String pageSuffix(int count) {
    return '';
  }

  @override
  String get pagesLabel => '';

  @override
  String get shelvesTitle => '';

  @override
  String get shelvesSectionByStatus => '';

  @override
  String get shelvesSectionMine => '';

  @override
  String get shelvesSectionManagement => '';

  @override
  String get shelfAllBooks => '';

  @override
  String get shelfReading => '';

  @override
  String get shelfRead => '';

  @override
  String booksReadProgress(int readCount, int totalCount) {
    return '';
  }

  @override
  String get shelfWantToRead => '';

  @override
  String get shelfAbandoned => '';

  @override
  String get shelfPaused => '';

  @override
  String get shelfNewTooltip => '';

  @override
  String get shelfEmpty => '';

  @override
  String get shelfEmptySubtitle => '';

  @override
  String get shelvesAddFirstShelf => '';

  @override
  String get shelfBooksEmpty => '';

  @override
  String get shelfBooksEmptyHint => '';

  @override
  String get shelfStatusBooksEmpty => '';

  @override
  String get shelfFormNew => '';

  @override
  String get shelfFormEdit => '';

  @override
  String get shelfFormNameLabel => '';

  @override
  String get collectionNameLabel => '';

  @override
  String get shelfFormSectionStatus => '';

  @override
  String get shelfFormSectionTitle => '';

  @override
  String get shelfFormSectionAuthor => '';

  @override
  String get shelfFormSectionPublisher => '';

  @override
  String get shelfFormSectionIsbn => '';

  @override
  String get shelfFormSectionCollection => '';

  @override
  String get shelfFormSectionCategories => '';

  @override
  String get shelfFormSectionImprint => '';

  @override
  String get shelfFormHintTitle => '';

  @override
  String get shelfFormHintAuthor => '';

  @override
  String get shelfFormHintPublisher => '';

  @override
  String get shelfFormHintIsbn => '';

  @override
  String get shelfFormHintCollection => '';

  @override
  String get shelfFormStatusAny => '';

  @override
  String get shelfOptionEdit => '';

  @override
  String get shelfOptionDelete => '';

  @override
  String get shelfStatusLabelReading => '';

  @override
  String get shelfStatusLabelRead => '';

  @override
  String get shelfStatusLabelWantToRead => '';

  @override
  String get shelfStatusLabelAbandoned => '';

  @override
  String get shelfStatusLabelPaused => '';

  @override
  String get managementCategories => '';

  @override
  String get managementCategoryCount => '';

  @override
  String get managementImprints => '';

  @override
  String get managementCollections => '';

  @override
  String get managementCategoryCloudCurve => '';

  @override
  String get tagNone => '';

  @override
  String get tagNoneSubtitle => '';

  @override
  String get categoriesAddFirst => '';

  @override
  String get tagNew => '';

  @override
  String get tagNewDialogTitle => '';

  @override
  String get tagNameLabel => '';

  @override
  String get tagColorLabel => '';

  @override
  String get tagDeleteTitle => '';

  @override
  String tagDeleteConfirm(String name) {
    return '';
  }

  @override
  String get imprintNone => '';

  @override
  String get imprintNoneSubtitle => '';

  @override
  String get imprintsAddFirst => '';

  @override
  String get imprintNew => '';

  @override
  String get imprintNewDialogTitle => '';

  @override
  String get imprintEditDialogTitle => '';

  @override
  String get imprintNameLabel => '';

  @override
  String get imprintAddImageHint => '';

  @override
  String get imprintChangeImageHint => '';

  @override
  String get imprintUrlDialogTitle => '';

  @override
  String get imprintUrlHint => '';

  @override
  String get imprintDeleteTitle => '';

  @override
  String imprintDeleteConfirm(String name) {
    return '';
  }

  @override
  String get imprintNoImprints => '';

  @override
  String get collectionNone => '';

  @override
  String get collectionNoneSubtitle => '';

  @override
  String get collectionsAddFirst => '';

  @override
  String get collectionDeleteTitle => '';

  @override
  String collectionDeleteConfirm(String name) {
    return '';
  }

  @override
  String get onboardingWelcomeTitle => '';

  @override
  String get onboardingWelcomeSub => '';

  @override
  String get onboardingOrganizeTitle => '';

  @override
  String get onboardingOrganizeSub => '';

  @override
  String get onboardingProgressTitle => '';

  @override
  String get onboardingProgressSub => '';

  @override
  String get onboardingAddTitle => '';

  @override
  String get onboardingAddSub => '';

  @override
  String get onboardingNext => '';

  @override
  String get onboardingStart => '';

  @override
  String get settingsApplyIcon => '';

  @override
  String get settingsDynamicIcon => '';

  @override
  String get settingsDynamicIconSub => '';

  @override
  String get settingsLibraryColumns => '';

  @override
  String get settingsLibraryColumnsSub => '';

  @override
  String get settingsTitle => '';

  @override
  String get settingsSectionAppearance => '';

  @override
  String get settingsLanguage => '';

  @override
  String get settingsLanguageSystem => '';

  @override
  String get settingsLanguageSpanish => '';

  @override
  String get settingsLanguageEnglish => '';

  @override
  String get settingsLanguageFrench => '';

  @override
  String get settingsLanguageItalian => '';

  @override
  String get settingsLanguageCatalan => '';

  @override
  String get settingsLanguagePortuguese => '';

  @override
  String get settingsLanguagePortugueseBR => '';

  @override
  String get settingsLanguageRussian => '';

  @override
  String get settingsThemeMode => '';

  @override
  String get settingsThemeLight => '';

  @override
  String get settingsThemeSystem => '';

  @override
  String get settingsThemeDark => '';

  @override
  String get settingsAccentColor => '';

  @override
  String get settingsAccentColorHint => '';

  @override
  String get settingsSectionStorage => '';

  @override
  String get settingsCoversFolder => '';

  @override
  String get settingsDatabase => '';

  @override
  String get settingsDefaultDir => '';

  @override
  String get settingsDbMoveTitle => '';

  @override
  String get settingsDbMoveContent => '';

  @override
  String get settingsDbMoveConfirm => '';

  @override
  String get settingsSectionSearch => '';

  @override
  String get settingsSearchServer => '';

  @override
  String get settingsSearchServerHint => '';

  @override
  String get settingsSectionData => '';

  @override
  String get dataManagementOpenShelf => '';

  @override
  String get dataManagementBookshelf => '';

  @override
  String get dataManagementGoodreads => '';

  @override
  String get dataManagementLibraryThing => '';

  @override
  String get dataManagementImport => '';

  @override
  String get dataManagementExport => '';

  @override
  String dataManagementImportHint(String source) {
    return '';
  }

  @override
  String dataManagementImportHintJson(Object source) {
    return '';
  }

  @override
  String dataManagementExportHint(String source) {
    return '';
  }

  @override
  String dataManagementExportHintJson(Object source) {
    return '';
  }

  @override
  String get dataManagementRestoreBackup => '';

  @override
  String get dataManagementRestoreBackupHint => '';

  @override
  String get dataManagementCreateBackup => '';

  @override
  String get dataManagementCreateBackupHint => '';

  @override
  String get settingsImportBookshelf => '';

  @override
  String get settingsImportBookshelfHint => '';

  @override
  String get settingsExportCsv => '';

  @override
  String get settingsExportCsvHint => '';

  @override
  String get settingsFullBackup => '';

  @override
  String get settingsFullBackupHint => '';

  @override
  String get settingsAllFilesAccess => '';

  @override
  String get settingsAllFilesAccessSub => '';

  @override
  String get settingsAllFilesAccessInfo => '';

  @override
  String get settingsAutoNoCoverTitle => '';

  @override
  String get settingsAutoNoCoverSub => '';

  @override
  String get noCoverShelfTitle => '';

  @override
  String get settingsCompressImagesTitle => '';

  @override
  String get settingsCompressImagesSub => '';

  @override
  String get settingsBatchCompressTitle => '';

  @override
  String get settingsBatchCompressSub => '';

  @override
  String settingsBatchCompressSuccess(int count) {
    return '';
  }

  @override
  String get exportTitle => '';

  @override
  String get exportCoversPrompt => '';

  @override
  String get importRestoreCoversTitle => '';

  @override
  String get importRestoreCoversPrompt => '';

  @override
  String get yes => '';

  @override
  String get no => '';

  @override
  String get devDeleteAllBooks => '';

  @override
  String get settingsDevClearDbSub => '';

  @override
  String get settingsDevDbCleared => '';

  @override
  String get settingsImportSelectBackup => '';

  @override
  String get settingsImportSelectCovers => '';

  @override
  String get devDeleteConfirmTitle => '';

  @override
  String get devDeleteConfirmContent => '';

  @override
  String importSuccess(int count) {
    return '';
  }

  @override
  String importPartial(int added, int skipped) {
    return '';
  }

  @override
  String get settingsApiKeyTitle => '';

  @override
  String get settingsApiKeyConfigured => '';

  @override
  String get settingsApiKeyMissing => '';

  @override
  String get settingsApiKeyHint => '';

  @override
  String get settingsApiKeyShow => '';

  @override
  String get settingsApiKeyHide => '';

  @override
  String get settingsApiKeySave => '';

  @override
  String get settingsApiKeySaved => '';

  @override
  String get settingsApiKeyClear => '';

  @override
  String get settingsApiKeyHowTo => '';

  @override
  String get settingsApiKeyInstructionsTitle => '';

  @override
  String get settingsApiKeyStep1 => '';

  @override
  String get settingsApiKeyStep2 => '';

  @override
  String get settingsApiKeyStep3 => '';

  @override
  String get settingsApiKeyStep4 => '';

  @override
  String get settingsApiKeyStep5 => '';

  @override
  String get settingsApiKeyStep6 => '';

  @override
  String get settingsApiKeyNote => '';

  @override
  String get bookSearchHint => '';

  @override
  String get bookSearchPrompt => '';

  @override
  String bookSearchNoResults(String query) {
    return '';
  }

  @override
  String bookSearchProvidersNotice(String providers) {
    return '';
  }

  @override
  String get bookSearchRecommended => '';

  @override
  String get bookSearchRecommendedSource => '';

  @override
  String get bookSearchServerOpenLibrary => '';

  @override
  String get bookSearchServerGoogleBooks => '';

  @override
  String get bookSearchServerInventaire => '';

  @override
  String get bookSearchServerAnnasArchive => '';

  @override
  String get searchTabStatus => '';

  @override
  String get searchTabImprint => '';

  @override
  String get searchTabCategory => '';

  @override
  String get searchTabCollection => '';

  @override
  String searchFilterStatus(String value) {
    return '';
  }

  @override
  String searchFilterImprint(String value) {
    return '';
  }

  @override
  String searchFilterCategory(String value) {
    return '';
  }

  @override
  String searchFilterCollection(String value) {
    return '';
  }

  @override
  String searchActiveFilters(int count) {
    return '';
  }

  @override
  String get searchSaveAsShelf => '';

  @override
  String get shelfShowInLibrary => '';

  @override
  String get searchClearAll => '';

  @override
  String get addedToLibrary => '';

  @override
  String get errorDuplicateIsbn => '';

  @override
  String get bookDuplicateTitle => '';

  @override
  String bookDuplicateContent(String isbn) {
    return '';
  }

  @override
  String get bookSearchErrorNoApiKey => '';

  @override
  String get bookSearchErrorRateLimit => '';

  @override
  String get bookSearchErrorNetwork => '';

  @override
  String get coverPickerTitle => '';

  @override
  String coverPickerIsbnLabel(String isbn) {
    return '';
  }

  @override
  String get coverPickerNoResults => '';

  @override
  String get coverPickerNetworkError => '';

  @override
  String coverPickerProgress(int loaded, int total) {
    return '';
  }

  @override
  String get statsTitle => '';

  @override
  String get statsPlaceholder => '';

  @override
  String get statsEmptySubtitle => '';

  @override
  String get statsAddFirstWidget => '';

  @override
  String get statsAddWidgetTitle => '';

  @override
  String get statsGoalTargetShelf => '';

  @override
  String searchFilterIsbnLabel(String isbn) {
    return '';
  }

  @override
  String searchFilterLanguageLabel(String language) {
    return '';
  }

  @override
  String searchFilterAuthorLabel(String author) {
    return '';
  }

  @override
  String searchFilterSubtitleLabel(String subtitle) {
    return '';
  }

  @override
  String searchFilterTranslatorLabel(String translator) {
    return '';
  }

  @override
  String searchFilterPublisherLabel(String publisher) {
    return '';
  }

  @override
  String get statsGoalTitle => '';

  @override
  String get statsGoalFullTitle => '';

  @override
  String get statsGoalUnitBooks => '';

  @override
  String get statsGoalUnitPages => '';

  @override
  String statsGoalRemaining(int count) {
    return '';
  }

  @override
  String get statsGoalCompleted => '';

  @override
  String get statsGoalNew => '';

  @override
  String get statsGoalEdit => '';

  @override
  String get statsGoalDelete => '';

  @override
  String get statsGoalNameLabel => '';

  @override
  String get statsGoalTypeLabel => '';

  @override
  String get statsGoalTypeBooks => '';

  @override
  String get statsGoalTypePages => '';

  @override
  String get statsGoalTargetLabel => '';

  @override
  String get statsGoalFromLabel => '';

  @override
  String get statsGoalToLabel => '';

  @override
  String get statsPagesTitle => '';

  @override
  String get statsPagesSub => '';

  @override
  String get statsStreakTitle => '';

  @override
  String get statsStreakSub => '';

  @override
  String get statsStatusTitle => '';

  @override
  String get statsAddedTitle => '';

  @override
  String get statsAddedNoData => '';

  @override
  String get statsCategoriesTitle => '';

  @override
  String get statsYearsTitle => '';

  @override
  String get statsReadingTitle => '';

  @override
  String get statsReadingNowTitle => '';

  @override
  String get statsReadingNone => '';

  @override
  String get statsReadByYearTitle => '';

  @override
  String get statsCollectionsTitle => '';

  @override
  String get statsLastAddedTitle => '';

  @override
  String get statsDailyReadingTitle => '';

  @override
  String get statsAvgPagesTitle => '';

  @override
  String get statsAvgPagesSub => '';

  @override
  String get statsOptPagesTitle => '';

  @override
  String get statsOptPagesSub => '';

  @override
  String get statsOptStreakTitle => '';

  @override
  String get statsOptStreakSub => '';

  @override
  String get statsOptGoalTitle => '';

  @override
  String get statsOptGoalSub => '';

  @override
  String get statsOptStatusTitle => '';

  @override
  String get statsOptStatusSub => '';

  @override
  String get statsOptCurrentTitle => '';

  @override
  String get statsOptCurrentSub => '';

  @override
  String get statsOptAddedTimeTitle => '';

  @override
  String get statsOptAddedTimeSub => '';

  @override
  String get statsOptCategoriesTitle => '';

  @override
  String get statsOptCategoriesSub => '';

  @override
  String get statsOptYearsTitle => '';

  @override
  String get statsOptYearsSub => '';

  @override
  String get statsOptReadYearTitle => '';

  @override
  String get statsOptReadYearSub => '';

  @override
  String get statsOptCollectionsTitle => '';

  @override
  String get statsOptCollectionsSub => '';

  @override
  String get statsOptLastAddedTitle => '';

  @override
  String get statsOptLastAddedSub => '';

  @override
  String get statsOptAvgPagesTitle => '';

  @override
  String get statsOptAvgPagesSub => '';

  @override
  String get statsOptReadListTitle => '';

  @override
  String get statsOptReadListSub => '';

  @override
  String get statsOptAvgCompletionTitle => '';

  @override
  String get statsOptAvgCompletionSub => '';

  @override
  String get statsOptDailyReadingTitle => '';

  @override
  String get statsOptDailyReadingSub => '';

  @override
  String statsAvgCompletionValue(int days) {
    return '';
  }

  @override
  String get statsPeriodThisMonth => '';

  @override
  String get statsPeriodLast3Months => '';

  @override
  String get statsPeriodThisYear => '';

  @override
  String get statsPeriodLast3Years => '';

  @override
  String get tabMore => '';

  @override
  String get sortTitle => '';

  @override
  String get openSettings => '';

  @override
  String get permissionRequired => '';

  @override
  String get paginationMarkersAndIndices => '';

  @override
  String get paginationSaveProgress => '';

  @override
  String get paginationAllPagesAssigned => '';

  @override
  String get paginationChooseColor => '';

  @override
  String paginationSegmentRequired(Object index) {
    return '';
  }

  @override
  String paginationSegmentStartGreater(Object index) {
    return '';
  }

  @override
  String paginationSegmentExceedsTotal(int index, int total) {
    return '';
  }

  @override
  String paginationSegmentOverlap(String index1, String index2) {
    return '';
  }

  @override
  String get paginationAdvancedConfig => '';

  @override
  String get paginationBlocksSegments => '';

  @override
  String get paginationNoSegmentsDefined => '';

  @override
  String get paginationAddBlock => '';

  @override
  String get paginationAllPagesAssignedNote => '';

  @override
  String paginationPagesRemainingWarning(int count) {
    return '';
  }

  @override
  String get paginationPhysicalTotalNote => '';

  @override
  String get paginationCorrectErrors => '';

  @override
  String get paginationMarkersLabels => '';

  @override
  String get paginationMarkerDefaultName => '';

  @override
  String get paginationSegmentsDefaultName => '';

  @override
  String get paginationAddMarker => '';

  @override
  String get paginationLabelOptional => '';

  @override
  String get paginationType => '';

  @override
  String get paginationArabic => '';

  @override
  String get paginationRoman => '';

  @override
  String get paginationOffset => '';

  @override
  String get paginationMarkerLabel => '';

  @override
  String get paginationVisualPage => '';

  @override
  String get paginationVisualPageHint => '';

  @override
  String paginationPhysicalLabel(Object page) {
    return '';
  }

  @override
  String get paginationAdjustsAutomatically => '';

  @override
  String get paginationVisualMode => '';

  @override
  String get paginationRestartFromZero =>
      'Пачаць нумарацыю з 0 у візуальным рэжыме';

  @override
  String paginationEquivalentPhysical(int start, int end) {
    return '';
  }

  @override
  String paginationSectionLabel(int index) {
    return '';
  }

  @override
  String paginationProgress(String current, String total) {
    return '';
  }

  @override
  String get searchModeBasic => '';

  @override
  String get searchModeAdvanced => '';

  @override
  String get searchModeBoolean => '';

  @override
  String get searchAddCondition => '';

  @override
  String get searchPreview => '';

  @override
  String get searchFieldTitle => '';

  @override
  String get searchFieldAuthor => '';

  @override
  String get searchFieldPublisher => '';

  @override
  String get searchFieldIsbn => '';

  @override
  String get searchFieldLanguage => '';

  @override
  String get searchFieldOriginalTitle => '';

  @override
  String get searchFieldOriginalLanguage => '';

  @override
  String get searchFieldYear => '';

  @override
  String get searchFieldPages => '';

  @override
  String get searchFieldStatus => '';

  @override
  String get searchFieldCategory => '';

  @override
  String get searchFieldImprint => '';

  @override
  String get searchFieldCollection => '';

  @override
  String get searchFieldNoCover => '';

  @override
  String get searchFieldNotes => '';

  @override
  String get searchFieldHasNotes => '';

  @override
  String get searchOpContains => '';

  @override
  String get searchOpExactly => '';

  @override
  String get searchOpStartsWith => '';

  @override
  String get searchOpIncludes => '';

  @override
  String get searchOpNotIncludes => '';

  @override
  String get searchOpIncludesAll => '';

  @override
  String get searchOpEquals => '';

  @override
  String get searchOpNotEquals => '';

  @override
  String get searchOpGreaterThan => '';

  @override
  String get searchOpLessThan => '';

  @override
  String get searchOpBetween => '';

  @override
  String get searchOpIs => '';

  @override
  String get searchOpIsNot => '';

  @override
  String get paginationCurrentPageShort => '';

  @override
  String get paginationStartPhysical => '';

  @override
  String get paginationEndPhysical => '';

  @override
  String get paginationStartVisual => '';

  @override
  String get paginationEndVisual => '';

  @override
  String get paginationAdvancedButton => '';

  @override
  String get unknownAuthor => '';

  @override
  String get storagePermissionExplanation => '';

  @override
  String get cameraPermissionExplanation => '';

  @override
  String get settingsAutoPruneTagsTitle => '';

  @override
  String get settingsAutoPruneTagsSub => '';

  @override
  String get settingsExcludedPruneTagsTitle => '';

  @override
  String settingsExcludedPruneTagsSub(int count) {
    return '';
  }

  @override
  String get settingsPruneWarningTitle => '';

  @override
  String get settingsPruneWarningContent => '';

  @override
  String get settingsAutomationTitle => '';

  @override
  String get removeFromCollection => '';

  @override
  String get removeFromImprint => '';

  @override
  String get removeFromCategory => '';

  @override
  String get workEditionsEmpty => '';

  @override
  String get workEditionsUseGeneral => '';

  @override
  String workEditionsCount(int count) {
    return '';
  }

  @override
  String get settingsLanguageGerman => '';

  @override
  String bulkSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count выбрана',
      one: '1 выбраны',
    );
    return '$_temp0';
  }

  @override
  String get bulkActionEdit => 'Масавае рэдагаванне';

  @override
  String get bulkActionDuplicate => 'Дубляваць';

  @override
  String get bulkActionDelete => 'Выдаліць';

  @override
  String get bulkDeleteTitle => 'Выдаліць кнігі';

  @override
  String bulkDeleteConfirm(int count) {
    return 'Выдаліць $count выбраных кніг? Гэта дзеянне нельга адмяніць.';
  }

  @override
  String bulkEditTitle(int count) {
    return 'Рэдагаваць $count кніг';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return 'Абноўлена кніг: $count';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return 'Сдублявана кніг: $count';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return 'Выдалена кніг: $count';
  }

  @override
  String get padlockLockedHint => 'Поле заблакавана (без зменаў)';

  @override
  String get padlockUnlockedHint => 'Поле разблакавана (ужывецца да ўсіх)';

  @override
  String get bulkNotesMode => 'Рэжым нататак';

  @override
  String get bulkNotesModeOverwrite => 'Перазапісаць існуючую нататку';

  @override
  String get bulkNotesModeAppend => 'Дадаць у канец нататкі';

  @override
  String get bulkEditNoFieldsUnlocked =>
      'Разблакуйце хоць бы адно поле для ўжывання зменаў';

  @override
  String get authorMultiHelpTitle => 'Некалькі аўтараў';

  @override
  String get authorMultiHelpContent =>
      'Вы можаце паказаць некалькі аўтараў, падзяліўшы іх кропкай з коскай (;), слэшам (/) або коскай (,). Аўтазапаўненне прапануе імёны для кожнага аўтара.';

  @override
  String get translatorMultiHelpTitle => 'Некалькі перакладчыкаў';

  @override
  String get translatorMultiHelpContent =>
      'Вы можаце паказаць некалькі перакладчыкаў, падзяліўшы іх кропкай з коскай (;), слэшам (/) або коскай (,). Аўтазапаўненне прапануе імёны для кожнага перакладчыка.';

  @override
  String get narratorMultiHelpTitle => '';

  @override
  String get narratorMultiHelpContent => '';

  @override
  String get padlockResetTitle => 'Заблакаваць поле?';

  @override
  String get padlockResetContent =>
      'Змены ў гэтым полі будуць страчаны. Працягнуць?';

  @override
  String get storageDbMoveSuccess =>
      'База даных перамешчана. Перазапуск праграмы...';

  @override
  String get storageDbErrorNotWritable =>
      'Выбраная тэчка недаступная для запісу. Абярыце іншае месца.';

  @override
  String get storageDbErrorNeedsAllFiles =>
      'Выбраная тэчка недаступная для запісу. На Android 11+ уключыце «Доступ да ўсіх файлаў» у наладах сховішча, каб выкарыстоўваць знешнія тэчкі.';

  @override
  String get storageDbErrorSameFolder =>
      'База даных ужо знаходзіцца ў выбранай тэчцы.';

  @override
  String get storageDbErrorSourceMissing =>
      'Файл бягучай базы даных не знойдзены.';

  @override
  String get storageDbErrorCloseFailed =>
      'Не ўдалося бяспечна закрыць базу даных. Нічога не перамешчана; паспрабуйце яшчэ раз.';

  @override
  String get storageDbErrorCopyFailed =>
      'Не ўдалося скапіраваць базу даных. Вашы даныя не змяніліся. Перазапуск праграмы...';

  @override
  String storageCoversMoved(int count) {
    return 'Перамешчана вокладак: $count';
  }

  @override
  String get dbMissingTitle => 'Бібліятэка не знойдзена';

  @override
  String dbMissingBody(String path) {
    return 'База даных бібліятэкі не знойдзена ў выбранай тэчцы:\n$path\n\nКалі яна на здымным носьбіце, падключыце яго і паўтарыце спробу. Таксама можна вярнуцца да размяшчэння па змаўчанні: адкрыецца бібліятэка, што там захоўваецца, або будзе створана пустая.';
  }

  @override
  String get dbMissingUseDefault => 'Выкарыстоўваць размяшчэнне па змаўчанні';

  @override
  String get bookFormFinishDateRequired =>
      'Дата заканчэння абавязковая, калі статус «Прачытана»';

  @override
  String get ownershipEventDeleteConfirm =>
      'Выдаліць гэты запіс з гісторыі валодання?';

  @override
  String get mediaTypeReading => '';

  @override
  String get mediaTypeAudio => '';

  @override
  String get mediaTypeBoth => '';

  @override
  String get fieldNarrator => '';

  @override
  String get fieldPlatform => '';

  @override
  String get fieldDuration => '';

  @override
  String get fieldAudioPosition => '';

  @override
  String get durationInvalid => '';

  @override
  String get audioPositionBeyondDuration => '';

  @override
  String get audioProgressTitle => '';

  @override
  String get audioDurationMissing => '';

  @override
  String audioProgress(String current, String total, String percent) {
    return '';
  }

  @override
  String get fieldAudioPublisher => '';

  @override
  String get fieldAudioIdentifier => '';

  @override
  String get mixedStartTitle => '';

  @override
  String get mixedStartPage => '';

  @override
  String get mixedStartPosition => '';

  @override
  String mixedLastAudio(String position) {
    return '';
  }

  @override
  String mixedLastPage(String page) {
    return '';
  }

  @override
  String get mixedOverlapWarning => '';

  @override
  String get mixedSkip => '';

  @override
  String get mixedContinue => '';

  @override
  String get mixedInvalidPage => '';

  @override
  String get mixedSuggested => '';

  @override
  String get audioAnchorStart => '';

  @override
  String get audioAnchorEnd => '';

  @override
  String get audioAnchorMarker => '';

  @override
  String get audioSectionStart => '';

  @override
  String get audioSectionEnd => '';

  @override
  String get audioSectionsButton => '';

  @override
  String get fieldMediaType => '';

  @override
  String get statsListeningTitle => '';

  @override
  String get statsListeningSub => '';

  @override
  String get statsDailyListeningTitle => '';

  @override
  String get statsOptListeningTitle => '';

  @override
  String get statsOptListeningSub => '';

  @override
  String get statsOptDailyListeningTitle => '';

  @override
  String get statsOptDailyListeningSub => '';

  @override
  String get statsGoalTypeListening => '';

  @override
  String get statsGoalTargetTimeLabel => '';

  @override
  String statsGoalRemainingTime(String time) {
    return '';
  }

  @override
  String get statsHeatmapTitle => '';

  @override
  String get statsOptHeatmapTitle => '';

  @override
  String get statsOptHeatmapSub => '';

  @override
  String get statsHeatmapAll => '';

  @override
  String get statsHeatmapPages => '';

  @override
  String get statsHeatmapListening => '';

  @override
  String statsHeatmapActiveDays(int count) {
    return '';
  }

  @override
  String get statsRangeAllTime => '';

  @override
  String get statsRangeThisMonth => '';

  @override
  String get statsRangeLast3Months => '';

  @override
  String get statsRangeThisYear => '';

  @override
  String get statsRangeLast3Years => '';

  @override
  String get statsAvgPagesSubRead => '';

  @override
  String get statsBooksReadTitle => '';

  @override
  String get statsBooksReadSub => '';

  @override
  String get statsOptBooksReadTitle => '';

  @override
  String get statsOptBooksReadSub => '';

  @override
  String get statsHeatmapScale => '';

  @override
  String get statsHeatmapScalePages => '';

  @override
  String get statsHeatmapScaleListening => '';

  @override
  String get statsHeatmapScaleAutoHint => '';

  @override
  String get statsHeatmapScaleHelp => '';
}
