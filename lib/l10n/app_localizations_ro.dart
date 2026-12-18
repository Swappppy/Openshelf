// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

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
    return 'Error starting application: $error';
  }

  @override
  String get navLibrary => 'Library';

  @override
  String get navShelves => 'Shelves';

  @override
  String get navStats => 'Stats';

  @override
  String get libraryTitle => 'Library';

  @override
  String get libraryEmpty => 'Your library is empty';

  @override
  String get libraryEmptyHint => 'What will your first book be?';

  @override
  String get libraryAddFirstBook => 'Add first book';

  @override
  String get libraryNoResults => 'No results';

  @override
  String get libraryNoResultsHint => 'Try different filters';

  @override
  String get addBook => 'Add book';

  @override
  String get displaySettings => 'Show in library';

  @override
  String get displaySettingsDragHint => 'Drag to reorder';

  @override
  String get settingsButton => 'Settings';

  @override
  String get fieldAuthor => 'Author';

  @override
  String get fieldPublisher => 'Publisher';

  @override
  String get fieldYear => 'Published year';

  @override
  String get fieldRating => 'Rating';

  @override
  String get fieldTags => 'Tags';

  @override
  String get fieldReadingProgress => 'Reading progress';

  @override
  String get fieldStatusChip => 'Status chip';

  @override
  String get searchHint => 'Search by title...';

  @override
  String get filterAuthor => 'Author';

  @override
  String get filterIsbn => 'ISBN';

  @override
  String get filterPublisher => 'Publisher';

  @override
  String get filterCollection => 'Collection';

  @override
  String get filterImprintLabel => 'Imprint';

  @override
  String imprintBookCount(int count) {
    return '$count books';
  }

  @override
  String get filterTagsLabel => 'Categories';

  @override
  String get done => 'Done';

  @override
  String get loading => 'Loading...';

  @override
  String get loadingImport => 'Importing books, please wait...';

  @override
  String get loadingExport => 'Exporting books, please wait...';

  @override
  String get exportProgressData => 'Exporting data...';

  @override
  String get exportProgressMedia => 'Bundling media...';

  @override
  String get exportProgressCompress => 'Compressing backup...';

  @override
  String get exportProgressFinalize => 'Opening share menu...';

  @override
  String exportSaveSuccess(String path) {
    return 'Backup saved to $path';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get create => 'Create';

  @override
  String get edit => 'Edit';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get photo => 'Photo';

  @override
  String get url => 'URL';

  @override
  String get download => 'Download';

  @override
  String get retry => 'Retry';

  @override
  String get share => 'Share';

  @override
  String get saveToDevice => 'Save to device';

  @override
  String get addBookModalTitle => 'Add book';

  @override
  String get addBookModalSubtitle => 'Choose how you want to add your book';

  @override
  String get addManually => 'Add manually';

  @override
  String get addManuallySubtitle => 'Fill in the data yourself';

  @override
  String get searchBook => 'Search book';

  @override
  String get searchBookSubtitle => 'By title, author, or ISBN';

  @override
  String get scanBarcode => 'Scan barcode';

  @override
  String get scanBarcodeSubtitle => 'Point the camera at the ISBN';

  @override
  String get scanIsbnText => 'Scan ISBN Number';

  @override
  String get scanIsbnTextSubtitle => 'Point at the printed number';

  @override
  String get scanIsbnSelect => 'Tap an ISBN to select it';

  @override
  String get scanOcrHoldMessage => 'Hold the image for a couple of seconds...';

  @override
  String get scanBarcodePermission =>
      'Camera permission required to scan barcodes';

  @override
  String get scanBatch => 'Batch scan';

  @override
  String get scanBatchSubtitle => 'Scan multiple books in a row';

  @override
  String get searchHistoryTitle => 'Istoric căutări și scanări';

  @override
  String get searchHistorySubtitle =>
      'Vizualizează căutările anterioare și scanările eșuate/offline';

  @override
  String get searchHistoryEmpty => 'Niciun istoric de căutare sau scanare încă';

  @override
  String get searchHistoryClear => 'Șterge istoricul';

  @override
  String get searchHistoryTypeBarcode => 'Scanare cod de bare';

  @override
  String get searchHistoryTypeBatch => 'Scanare în lot';

  @override
  String get searchHistoryTypeText => 'Căutare text';

  @override
  String get searchHistoryStatusSuccess => 'SUCCES';

  @override
  String get searchHistoryStatusFailed => 'EȘUAT';

  @override
  String get searchHistoryStatusPending => 'ÎN AȘTEPTARE';

  @override
  String get searchHistorySaved => 'Salvat în istoric';

  @override
  String get scanModeBarcode => 'Barcode';

  @override
  String get scanModeIsbn => 'ISBN Number';

  @override
  String get bookFormNewTitle => 'New book';

  @override
  String get bookFormEditTitle => 'Edit book';

  @override
  String get tabMain => 'Main';

  @override
  String get tabDetails => 'Details';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldSubtitle => 'Subtitle';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldIsbn => 'ISBN';

  @override
  String get fieldLanguage => 'Language';

  @override
  String get fieldIsTranslation => 'Is a translation?';

  @override
  String get fieldOriginalTitle => 'Original title';

  @override
  String get fieldOriginalLanguage => 'Original language';

  @override
  String get fieldTranslator => 'Translator';

  @override
  String get fieldReads => 'Reads';

  @override
  String get fieldCopies => 'Copies';

  @override
  String get fieldTotalPages => 'Total pages';

  @override
  String get fieldTotalBooks => 'Total books';

  @override
  String get fieldCurrentPage => 'Current page';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldCollection => 'Collection / Series';

  @override
  String get fieldCollectionNumber => 'Number in collection';

  @override
  String get sectionBasicInfo => 'Basic info';

  @override
  String get sectionCategories => 'Categories';

  @override
  String get sectionReadingStatus => 'Reading status';

  @override
  String get sectionFormat => 'Format';

  @override
  String get sectionRating => 'Rating';

  @override
  String get sectionImprint => 'Imprint';

  @override
  String get coverPickPhoto => 'Photo';

  @override
  String get coverPickUrl => 'URL';

  @override
  String get coverSearch => 'Search';

  @override
  String get coverUrlDialogTitle => 'Cover URL';

  @override
  String get coverUrlHint => 'https://example.com/cover.jpg';

  @override
  String get coverDownloadError => 'Could not download image';

  @override
  String get imageProcessError => 'Could not process image';

  @override
  String get imageProcessing => 'Se procesează imaginea...';

  @override
  String get imagePreparing => 'Se pregătește imaginea...';

  @override
  String get imageOptimizing => 'Se optimizează imaginea...';

  @override
  String get cropCoverTitle => 'Crop cover';

  @override
  String get cropImprintTitle => 'Crop imprint';

  @override
  String get tagSearchOrCreate => 'Search or create category';

  @override
  String get tagCreateHint => 'Type and press Enter to add or create';

  @override
  String get tagNoCategories => 'No categories created yet';

  @override
  String get imprintSearch => 'Search imprint';

  @override
  String get requiredField => 'Required field';

  @override
  String get statusWantToRead => 'Want to read';

  @override
  String get statusReading => 'Reading';

  @override
  String get statusRead => 'Read';

  @override
  String get statusAbandoned => 'Abandoned';

  @override
  String get statusPaused => 'Paused';

  @override
  String get ownershipStatusBought => 'Bought';

  @override
  String get ownershipStatusGifted => 'Gifted';

  @override
  String get ownershipStatusBorrowed => 'Borrowed';

  @override
  String get ownershipStatusReturned => 'Returned';

  @override
  String get ownershipStatusSold => 'Sold';

  @override
  String get ownershipStatusOther => 'Other';

  @override
  String get formatPaperback => 'Paperback';

  @override
  String get formatHardcover => 'Hardcover';

  @override
  String get formatLeatherbound => 'Leatherbound';

  @override
  String get formatRustic => 'Rustic';

  @override
  String get formatDigital => 'Digital';

  @override
  String get formatOther => 'Other';

  @override
  String get bookDetailNotFound => 'Book not found';

  @override
  String get bookDetailPagePickerTitle => 'Current page';

  @override
  String get bookDetailNotesTitle => 'Personal notes';

  @override
  String get bookDetailNotesHint => 'Write your notes here...';

  @override
  String get bookDetailNotesEmpty => 'Tap to add notes...';

  @override
  String get bookDetailDeleteTitle => 'Delete book';

  @override
  String bookDetailDeleteConfirm(String title) {
    return 'Delete \"$title\"? This action cannot be undone.';
  }

  @override
  String get bookDetailDuplicateTitle => 'Duplicate book';

  @override
  String bookDetailDuplicateConfirm(String title) {
    return 'Do you want to create an exact copy of \"$title\"?';
  }

  @override
  String get bookDetailNewReadingWholeBook => 'Whole book';

  @override
  String get bookDetailNewReadingWholeBookDescription =>
      'A complete re-read will be recorded starting today.';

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
    return 'Read ${count}x';
  }

  @override
  String get bookDetailNewReadingSelectSections => 'Select sections to re-read';

  @override
  String get bookDetailStartNewReadingPrompt =>
      'Do you want to start a new reading session?';

  @override
  String get bookDetailStartNewReadingTitle => 'New reading';

  @override
  String get bookDetailStartNewReadingButton => 'Start new reading';

  @override
  String get selectAll => 'Select all';

  @override
  String get bookDetailDeleteReadPrompt =>
      'Delete the latest ongoing reading? Session dates will be lost.';

  @override
  String get bookDetailReadHistoryTitle => 'READING HISTORY';

  @override
  String get bookDetailReadOngoing => 'ongoing';

  @override
  String bookDetailReadNumber(int number) {
    return 'Reading $number';
  }

  @override
  String bookDetailReadEditDialogTitle(Object number) {
    return 'Edit reading $number';
  }

  @override
  String get bookDetailReadDeleteConfirm => 'Delete this history entry?';

  @override
  String get bookDetailReadNumberLabel => 'Reading number';

  @override
  String get bookDetailFieldPages => 'PAGES';

  @override
  String get bookDetailFieldCategories => 'CATEGORIES';

  @override
  String get bookDetailFieldFormat => 'Format';

  @override
  String get bookDetailFieldRating => 'RATING';

  @override
  String get bookDetailFieldImprintSection => 'IMPRINT';

  @override
  String get bookDetailFieldPersonalNotes => 'PERSONAL NOTES';

  @override
  String get bookDetailFieldAdded => 'Added';

  @override
  String get bookDetailFieldStarted => 'Started reading';

  @override
  String get bookDetailFieldFinished => 'Finished reading';

  @override
  String get fieldOwnershipStatus => 'Ownership status';

  @override
  String get ownershipHistoryTitle => 'OWNERSHIP HISTORY';

  @override
  String get ownershipLogEmpty => 'No ownership events recorded.';

  @override
  String get ownershipEventPerson => 'Person / Who';

  @override
  String get ownershipEventDate => 'Date';

  @override
  String get ownershipEventNotes => 'Notes';

  @override
  String pageProgress(String current, String total, String percent) {
    return '$current / $total pages · $percent%';
  }

  @override
  String pageProgressShort(String current, String total) {
    return '$current / $total';
  }

  @override
  String pageSuffix(int count) {
    return '$count pages';
  }

  @override
  String get pagesLabel => 'pages';

  @override
  String get shelvesTitle => 'Shelves';

  @override
  String get shelvesSectionByStatus => 'By status';

  @override
  String get shelvesSectionMine => 'Shelves';

  @override
  String get shelvesSectionManagement => 'Management';

  @override
  String get shelfAllBooks => 'All books';

  @override
  String get shelfReading => 'Reading';

  @override
  String get shelfRead => 'Read';

  @override
  String booksReadProgress(int readCount, int totalCount) {
    return '$readCount / $totalCount books read';
  }

  @override
  String get shelfWantToRead => 'To read';

  @override
  String get shelfAbandoned => 'Abandoned';

  @override
  String get shelfPaused => 'Paused';

  @override
  String get shelfNewTooltip => 'New shelf';

  @override
  String get shelfEmpty => 'You don\'t have any custom shelves';

  @override
  String get shelfEmptySubtitle => 'Organize your reads however you like';

  @override
  String get shelvesAddFirstShelf => 'Create shelf';

  @override
  String get shelfBooksEmpty => 'No books in this shelf';

  @override
  String get shelfBooksEmptyHint =>
      'Books matching its criteria will appear here.';

  @override
  String get shelfStatusBooksEmpty => 'No books here';

  @override
  String get shelfFormNew => 'New shelf';

  @override
  String get shelfFormEdit => 'Edit shelf';

  @override
  String get shelfFormNameLabel => 'Shelf name';

  @override
  String get collectionNameLabel => 'Collection name';

  @override
  String get shelfFormSectionStatus => 'Reading status';

  @override
  String get shelfFormSectionTitle => 'Title';

  @override
  String get shelfFormSectionAuthor => 'Author';

  @override
  String get shelfFormSectionPublisher => 'Publisher';

  @override
  String get shelfFormSectionIsbn => 'ISBN';

  @override
  String get shelfFormSectionCollection => 'Collection';

  @override
  String get shelfFormSectionCategories => 'Categories';

  @override
  String get shelfFormSectionImprint => 'Imprint';

  @override
  String get shelfFormHintTitle => 'Search in title';

  @override
  String get shelfFormHintAuthor => 'Author name';

  @override
  String get shelfFormHintPublisher => 'Publisher name';

  @override
  String get shelfFormHintIsbn => 'ISBN';

  @override
  String get shelfFormHintCollection => 'Collection name';

  @override
  String get shelfFormStatusAny => 'Any';

  @override
  String get shelfOptionEdit => 'Edit shelf';

  @override
  String get shelfOptionDelete => 'Delete';

  @override
  String get shelfStatusLabelReading => 'Reading';

  @override
  String get shelfStatusLabelRead => 'Read';

  @override
  String get shelfStatusLabelWantToRead => 'To read';

  @override
  String get shelfStatusLabelAbandoned => 'Abandoned';

  @override
  String get shelfStatusLabelPaused => 'Paused';

  @override
  String get managementCategories => 'Categories';

  @override
  String get managementCategoryCount => 'Book count';

  @override
  String get managementImprints => 'Imprints';

  @override
  String get managementCollections => 'Collections';

  @override
  String get managementCategoryCloudCurve => 'Algorithmic curve (Books)';

  @override
  String get tagNone => 'No categories yet';

  @override
  String get tagNoneSubtitle =>
      'Categories help you find books and build a mental map of your library';

  @override
  String get categoriesAddFirst => 'New category';

  @override
  String get tagNew => 'New category';

  @override
  String get tagNewDialogTitle => 'New category';

  @override
  String get tagNameLabel => 'Name';

  @override
  String get tagColorLabel => 'Color';

  @override
  String get tagDeleteTitle => 'Delete category';

  @override
  String tagDeleteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get imprintNone => 'No imprints yet';

  @override
  String get imprintNoneSubtitle =>
      'Group your books by publishers or their imprints';

  @override
  String get imprintsAddFirst => 'Add imprint';

  @override
  String get imprintNew => 'New imprint';

  @override
  String get imprintNewDialogTitle => 'New imprint';

  @override
  String get imprintEditDialogTitle => 'Edit imprint';

  @override
  String get imprintNameLabel => 'Imprint name';

  @override
  String get imprintAddImageHint => 'Tap to add image';

  @override
  String get imprintChangeImageHint => 'Tap to change image';

  @override
  String get imprintUrlDialogTitle => 'Image URL';

  @override
  String get imprintUrlHint => 'https://example.com/imprint.jpg';

  @override
  String get imprintDeleteTitle => 'Delete imprint';

  @override
  String imprintDeleteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get imprintNoImprints => 'No imprints created';

  @override
  String get collectionNone => 'No collections yet';

  @override
  String get collectionNoneSubtitle =>
      'Create collections and organize your books';

  @override
  String get collectionsAddFirst => 'New collection';

  @override
  String get collectionDeleteTitle => 'Delete collection';

  @override
  String collectionDeleteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to Openshelf';

  @override
  String get onboardingWelcomeSub => 'Your personal library, reimagined';

  @override
  String get onboardingOrganizeTitle => 'Organize your world';

  @override
  String get onboardingOrganizeSub =>
      'Create smart shelves and themed collections';

  @override
  String get onboardingProgressTitle => 'Track your progress';

  @override
  String get onboardingProgressSub => 'Reading goals and detailed statistics';

  @override
  String get onboardingAddTitle => 'Add instantly';

  @override
  String get onboardingAddSub => 'Scan barcodes or search in the cloud';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Start now';

  @override
  String get settingsApplyIcon => 'Apply icon change';

  @override
  String get settingsDynamicIcon => 'Dynamic app icon';

  @override
  String get settingsDynamicIconSub =>
      'Changes the home screen icon to match the chosen color (App will restart)';

  @override
  String get settingsLibraryColumns => 'Library columns';

  @override
  String get settingsLibraryColumnsSub =>
      'Adjust the number of books per row in grid view';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System (automatic)';

  @override
  String get settingsLanguageSpanish => 'Spanish';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageFrench => 'French';

  @override
  String get settingsLanguageItalian => 'Italian';

  @override
  String get settingsLanguageCatalan => 'Catalan';

  @override
  String get settingsLanguagePortuguese => 'Portuguese (Portugal)';

  @override
  String get settingsLanguagePortugueseBR => 'Portuguese (Brazil)';

  @override
  String get settingsLanguageRussian => 'Russian';

  @override
  String get settingsThemeMode => 'Theme mode';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsAccentColor => 'Accent color';

  @override
  String get settingsAccentColorHint => 'Tap a color to apply it';

  @override
  String get settingsSectionStorage => 'Storage';

  @override
  String get settingsCoversFolder => 'Covers folder';

  @override
  String get settingsDatabase => 'Database';

  @override
  String get settingsDefaultDir => 'Default directory';

  @override
  String get settingsDbMoveTitle => 'Move database';

  @override
  String get settingsDbMoveContent =>
      'Moving the database requires an app restart. Data will be copied to the new directory. Continue?';

  @override
  String get settingsDbMoveConfirm => 'Move and restart';

  @override
  String get settingsSectionSearch => 'Book search';

  @override
  String get settingsSearchServer => 'Server';

  @override
  String get settingsSearchServerHint =>
      'Used to search for books by ISBN or title';

  @override
  String get settingsSectionData => 'Data management';

  @override
  String get dataManagementOpenShelf => 'OpenShelf';

  @override
  String get dataManagementBookshelf => 'Bookshelf';

  @override
  String get dataManagementGoodreads => 'Goodreads';

  @override
  String get dataManagementLibraryThing => 'LibraryThing';

  @override
  String get dataManagementImport => 'Import books';

  @override
  String get dataManagementExport => 'Export books';

  @override
  String dataManagementImportHint(String source) {
    return 'Import from $source CSV';
  }

  @override
  String dataManagementImportHintJson(Object source) {
    return 'Import from $source JSON';
  }

  @override
  String dataManagementExportHint(String source) {
    return 'Export to $source CSV';
  }

  @override
  String dataManagementExportHintJson(Object source) {
    return 'Export to $source JSON';
  }

  @override
  String get dataManagementRestoreBackup => 'Restore backup';

  @override
  String get dataManagementRestoreBackupHint =>
      'Restore from OpenShelf CSV/ZIP';

  @override
  String get dataManagementCreateBackup => 'Create backup';

  @override
  String get dataManagementCreateBackupHint => 'Full export with covers option';

  @override
  String get settingsImportBookshelf => 'Import from Bookshelf';

  @override
  String get settingsImportBookshelfHint => 'Import books from a CSV export';

  @override
  String get settingsExportCsv => 'Export library';

  @override
  String get settingsExportCsvHint => 'Export all books to a CSV file';

  @override
  String get settingsFullBackup => 'Restore library';

  @override
  String get settingsFullBackupHint => 'Restore books from a CSV backup';

  @override
  String get settingsAllFilesAccess => 'All Files Access';

  @override
  String get settingsAllFilesAccessSub =>
      'Required to move database to external folders (Android 11+)';

  @override
  String get settingsAllFilesAccessInfo =>
      'This permission allows Openshelf to manage files outside its private directory. It is required to move the database to a custom folder.';

  @override
  String get settingsAutoNoCoverTitle => 'No cover shelf';

  @override
  String get settingsAutoNoCoverSub =>
      'Auto-create a shelf for books without covers';

  @override
  String get noCoverShelfTitle => 'Books without cover';

  @override
  String get settingsCompressImagesTitle => 'Compress covers automatically';

  @override
  String get settingsCompressImagesSub =>
      'Reduces image size when saving or importing';

  @override
  String get settingsBatchCompressTitle => 'Optimize library now';

  @override
  String get settingsBatchCompressSub =>
      'Compresses all existing covers that are not yet optimized';

  @override
  String settingsBatchCompressSuccess(int count) {
    return 'Optimized $count covers.';
  }

  @override
  String get exportTitle => 'Export Library';

  @override
  String get exportCoversPrompt =>
      'Do you want to include cover images in the backup? (This will create a ZIP file alongside the CSV)';

  @override
  String get importRestoreCoversTitle => 'Restore Covers';

  @override
  String get importRestoreCoversPrompt =>
      'Do you also have a ZIP file with the cover images to restore?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get devDeleteAllBooks => 'DELETE ALL BOOKS (DEV)';

  @override
  String get settingsDevClearDbSub => 'Developer tool: clear database';

  @override
  String get settingsDevDbCleared => 'Database cleared';

  @override
  String get settingsImportSelectBackup => 'Select Openshelf Backup';

  @override
  String get settingsImportSelectCovers => 'Select Openshelf Covers ZIP';

  @override
  String get devDeleteConfirmTitle => 'Clear Library?';

  @override
  String get devDeleteConfirmContent =>
      'This will permanently remove ALL books and categories. This is for testing only. Continue?';

  @override
  String importSuccess(int count) {
    return 'Import complete: $count books added.';
  }

  @override
  String importPartial(int added, int skipped) {
    return 'Import partial: $added added, $skipped skipped.';
  }

  @override
  String get settingsApiKeyTitle => 'Google Books API key';

  @override
  String get settingsApiKeyConfigured =>
      'Key configured. Google Books is available.';

  @override
  String get settingsApiKeyMissing =>
      'No key, Google Books will use Open Library as fallback.';

  @override
  String get settingsApiKeyHint => 'AIza...';

  @override
  String get settingsApiKeyShow => 'Show';

  @override
  String get settingsApiKeyHide => 'Hide';

  @override
  String get settingsApiKeySave => 'Save key';

  @override
  String get settingsApiKeySaved => 'Key saved';

  @override
  String get settingsApiKeyClear => 'Clear key';

  @override
  String get settingsApiKeyHowTo => 'How to get it';

  @override
  String get settingsApiKeyInstructionsTitle =>
      'How to get a Google Books API key';

  @override
  String get settingsApiKeyStep1 =>
      'Open console.cloud.google.com and log in with your Google account.';

  @override
  String get settingsApiKeyStep2 => 'Create a new project (any name will do).';

  @override
  String get settingsApiKeyStep3 =>
      'Go to APIs & Services → Library, search for \"Books API\" and enable it.';

  @override
  String get settingsApiKeyStep4 =>
      'Go to APIs & Services → Credentials → Create Credentials → API Key.';

  @override
  String get settingsApiKeyStep5 =>
      'Optional but recommended: restrict the key to the Books API only.';

  @override
  String get settingsApiKeyStep6 =>
      'Copy the resulting key (starts with \"AIza...\") and paste it here.';

  @override
  String get settingsApiKeyNote =>
      'The key is free and allows up to 1,000 searches per day. It is not shared with anyone: it is only saved on this device.';

  @override
  String get bookSearchHint => 'Title, author, or ISBN...';

  @override
  String get bookSearchPrompt => 'Search by title, author, or ISBN';

  @override
  String bookSearchNoResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String bookSearchProvidersNotice(String providers) {
    return 'Results from: $providers.';
  }

  @override
  String get bookSearchRecommended => 'RECOMMENDED BY OPENSHELF';

  @override
  String get bookSearchRecommendedSource => 'Recommended by Openshelf';

  @override
  String get bookSearchServerOpenLibrary => 'Open Library';

  @override
  String get bookSearchServerGoogleBooks => 'Google Books';

  @override
  String get bookSearchServerInventaire => 'Inventaire.io';

  @override
  String get bookSearchServerAnnasArchive => 'Anna\'s Archive';

  @override
  String get searchTabStatus => 'Status';

  @override
  String get searchTabImprint => 'Imprint';

  @override
  String get searchTabCategory => 'Category';

  @override
  String get searchTabCollection => 'Collection';

  @override
  String searchFilterStatus(String value) {
    return 'Status: $value';
  }

  @override
  String searchFilterImprint(String value) {
    return 'Imprint: $value';
  }

  @override
  String searchFilterCategory(String value) {
    return 'Cat.: $value';
  }

  @override
  String searchFilterCollection(String value) {
    return 'Coll.: $value';
  }

  @override
  String searchActiveFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active filters',
      one: '1 active filter',
    );
    return '$_temp0';
  }

  @override
  String get searchSaveAsShelf => 'Save as shelf';

  @override
  String get shelfShowInLibrary => 'Show in library';

  @override
  String get searchClearAll => 'Clear all';

  @override
  String get addedToLibrary => 'Added to library';

  @override
  String get errorDuplicateIsbn => 'Already in library';

  @override
  String get bookDuplicateTitle => 'Duplicate Book';

  @override
  String bookDuplicateContent(String isbn) {
    return 'You already have a book with ISBN $isbn in your library.';
  }

  @override
  String get bookSearchErrorNoApiKey =>
      'Google Books requires an API key.\nConfigure it in Settings → Book Search.';

  @override
  String get bookSearchErrorRateLimit =>
      'Google Books has rate limited requests.\nWait a moment and try again.';

  @override
  String get bookSearchErrorNetwork =>
      'Could not connect to any server.\nCheck your connection and try again.';

  @override
  String get coverPickerTitle => 'Covers';

  @override
  String coverPickerIsbnLabel(String isbn) {
    return 'ISBN $isbn';
  }

  @override
  String get coverPickerNoResults => 'No covers found for this book.';

  @override
  String get coverPickerNetworkError =>
      'Could not connect. Check your connection.';

  @override
  String coverPickerProgress(int loaded, int total) {
    return '$loaded / $total';
  }

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsPlaceholder => 'Your statistics will appear here';

  @override
  String get statsEmptySubtitle =>
      'Add widgets to see your reading habits, goals and personal records.';

  @override
  String get statsAddFirstWidget => 'Add your first widget';

  @override
  String get statsAddWidgetTitle => 'Add widget';

  @override
  String get statsGoalTargetShelf => 'Target shelf';

  @override
  String searchFilterIsbnLabel(String isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String searchFilterLanguageLabel(String language) {
    return 'Language: $language';
  }

  @override
  String searchFilterAuthorLabel(String author) {
    return 'Author: $author';
  }

  @override
  String searchFilterSubtitleLabel(String subtitle) {
    return 'Subtitle: $subtitle';
  }

  @override
  String searchFilterTranslatorLabel(String translator) {
    return 'Translator: $translator';
  }

  @override
  String searchFilterPublisherLabel(String publisher) {
    return 'Publisher: $publisher';
  }

  @override
  String get statsGoalTitle => 'GOAL';

  @override
  String get statsGoalFullTitle => 'READING GOAL';

  @override
  String get statsGoalUnitBooks => 'books';

  @override
  String get statsGoalUnitPages => 'pages';

  @override
  String statsGoalRemaining(int count) {
    return '$count remaining';
  }

  @override
  String get statsGoalCompleted => 'Done!';

  @override
  String get statsGoalNew => 'New goal';

  @override
  String get statsGoalEdit => 'Edit goal';

  @override
  String get statsGoalDelete => 'Delete';

  @override
  String get statsGoalNameLabel => 'Name (e.g., Challenge 2026)';

  @override
  String get statsGoalTypeLabel => 'Type';

  @override
  String get statsGoalTypeBooks => 'Books read';

  @override
  String get statsGoalTypePages => 'Pages read';

  @override
  String get statsGoalTargetLabel => 'Numerical target';

  @override
  String get statsGoalFromLabel => 'From';

  @override
  String get statsGoalToLabel => 'To';

  @override
  String get statsPagesTitle => 'PAGES';

  @override
  String get statsPagesSub => 'pages read';

  @override
  String get statsStreakTitle => 'STREAK';

  @override
  String get statsStreakSub => 'days in a row';

  @override
  String get statsStatusTitle => 'STATUS';

  @override
  String get statsAddedTitle => 'BOOKS ADDED';

  @override
  String get statsAddedNoData => 'No data';

  @override
  String get statsCategoriesTitle => 'CATEGORIES';

  @override
  String get statsYearsTitle => 'PUBLISH YEARS';

  @override
  String get statsReadingTitle => 'READING';

  @override
  String get statsReadingNowTitle => 'READING NOW';

  @override
  String get statsReadingNone => 'Nothing in reading';

  @override
  String get statsReadByYearTitle => 'BOOKS READ BY YEAR';

  @override
  String get statsCollectionsTitle => 'COLLECTIONS';

  @override
  String get statsLastAddedTitle => 'LAST ADDED';

  @override
  String get statsDailyReadingTitle => 'DAILY READING';

  @override
  String get statsAvgPagesTitle => 'AVERAGE PAGES';

  @override
  String get statsAvgPagesSub => 'pages per book';

  @override
  String get statsOptPagesTitle => 'Total pages';

  @override
  String get statsOptPagesSub => 'Total pages read';

  @override
  String get statsOptStreakTitle => 'Streak';

  @override
  String get statsOptStreakSub => 'Consecutive days reading';

  @override
  String get statsOptGoalTitle => 'Reading goal';

  @override
  String get statsOptGoalSub => 'Books, shelves or collections';

  @override
  String get statsOptStatusTitle => 'Reading status';

  @override
  String get statsOptStatusSub => 'Books by status';

  @override
  String get statsOptCurrentTitle => 'Current book';

  @override
  String get statsOptCurrentSub => 'Current reading progress';

  @override
  String get statsOptAddedTimeTitle => 'Books added';

  @override
  String get statsOptAddedTimeSub => 'Acquisitions timeline';

  @override
  String get statsOptCategoriesTitle => 'Categories';

  @override
  String get statsOptCategoriesSub => 'Distribution by genre';

  @override
  String get statsOptYearsTitle => 'Publish year';

  @override
  String get statsOptYearsSub => 'Historical histogram';

  @override
  String get statsOptReadYearTitle => 'Read by year';

  @override
  String get statsOptReadYearSub => 'Annual reading chart';

  @override
  String get statsOptCollectionsTitle => 'Collections';

  @override
  String get statsOptCollectionsSub => 'Books per collection';

  @override
  String get statsOptLastAddedTitle => 'Last added';

  @override
  String get statsOptLastAddedSub => 'Recent arrivals';

  @override
  String get statsOptAvgPagesTitle => 'Average length';

  @override
  String get statsOptAvgPagesSub => 'Average pages per book';

  @override
  String get statsOptReadListTitle => 'Read books list';

  @override
  String get statsOptReadListSub => 'Books read in a period';

  @override
  String get statsOptAvgCompletionTitle => 'Completion time';

  @override
  String get statsOptAvgCompletionSub => 'Average time to finish a book';

  @override
  String get statsOptDailyReadingTitle => 'Daily reading';

  @override
  String get statsOptDailyReadingSub => 'Pages read per day';

  @override
  String statsAvgCompletionValue(int days) {
    return '$days days';
  }

  @override
  String get statsPeriodThisMonth => 'Read this month';

  @override
  String get statsPeriodLast3Months => 'Read last 3 months';

  @override
  String get statsPeriodThisYear => 'Read this year';

  @override
  String get statsPeriodLast3Years => 'Read last 3 years';

  @override
  String get tabMore => 'more';

  @override
  String get sortTitle => 'Sort';

  @override
  String get openSettings => 'Open settings';

  @override
  String get permissionRequired => 'Permission required';

  @override
  String get paginationMarkersAndIndices => 'Sections & Markers';

  @override
  String get paginationSaveProgress => 'Save Progress';

  @override
  String get paginationAllPagesAssigned =>
      'All pages have already been assigned.';

  @override
  String get paginationChooseColor => 'Choose color';

  @override
  String paginationSegmentRequired(Object index) {
    return 'Segment $index: All page fields are required.';
  }

  @override
  String paginationSegmentStartGreater(Object index) {
    return 'Segment $index: Start cannot be greater than end.';
  }

  @override
  String paginationSegmentExceedsTotal(int index, int total) {
    return 'Segment $index: Values exceed total pages ($total).';
  }

  @override
  String paginationSegmentOverlap(String index1, String index2) {
    return 'Segment $index1 overlaps with Segment $index2';
  }

  @override
  String get paginationAdvancedConfig => 'Advanced Configuration';

  @override
  String get paginationBlocksSegments => 'BLOCKS / SEGMENTS';

  @override
  String get paginationNoSegmentsDefined =>
      'No segments defined. Defaulting to 1-N range.';

  @override
  String get paginationAddBlock => 'Add block';

  @override
  String get paginationAllPagesAssignedNote =>
      'Note: You have already assigned all available pages.';

  @override
  String paginationPagesRemainingWarning(int count) {
    return 'Warning: $count physical pages remain unassigned.';
  }

  @override
  String get paginationPhysicalTotalNote =>
      'Note: Total pages refer to the physical pages of the book (total sheets).';

  @override
  String get paginationCorrectErrors => 'PLEASE CORRECT THE FOLLOWING ERRORS:';

  @override
  String get paginationMarkersLabels => 'MARKERS / LABELS';

  @override
  String get paginationMarkerDefaultName => 'Marker';

  @override
  String get paginationSegmentsDefaultName => 'Block';

  @override
  String get paginationAddMarker => 'Add marker';

  @override
  String get paginationLabelOptional => 'Label (optional)';

  @override
  String get paginationType => 'Type:';

  @override
  String get paginationArabic => 'Arabic';

  @override
  String get paginationRoman => 'Roman';

  @override
  String get paginationOffset => 'Offset';

  @override
  String get paginationMarkerLabel => 'Marker label';

  @override
  String get paginationVisualPage => 'Visual Page';

  @override
  String get paginationVisualPageHint => 'e.g., xiv or 501';

  @override
  String paginationPhysicalLabel(Object page) {
    return 'Physical: $page';
  }

  @override
  String get paginationAdjustsAutomatically => 'Adjusts automatically';

  @override
  String get paginationVisualMode => 'Visual mode';

  @override
  String get paginationRestartFromZero =>
      'Reîncepe numerotarea de la 0 în modul vizual';

  @override
  String paginationEquivalentPhysical(int start, int end) {
    return 'Equivalent to physical: $start - $end';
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
  String get searchModeBasic => 'Basic';

  @override
  String get searchModeAdvanced => 'Advanced';

  @override
  String get searchModeBoolean => 'Boolean';

  @override
  String get searchAddCondition => 'Add condition';

  @override
  String get searchPreview => 'Preview';

  @override
  String get searchFieldTitle => 'Title';

  @override
  String get searchFieldAuthor => 'Author';

  @override
  String get searchFieldPublisher => 'Publisher';

  @override
  String get searchFieldIsbn => 'ISBN';

  @override
  String get searchFieldLanguage => 'Language';

  @override
  String get searchFieldOriginalTitle => 'Original title';

  @override
  String get searchFieldOriginalLanguage => 'Original language';

  @override
  String get searchFieldYear => 'Year';

  @override
  String get searchFieldPages => 'Pages';

  @override
  String get searchFieldStatus => 'Status';

  @override
  String get searchFieldCategory => 'Category';

  @override
  String get searchFieldImprint => 'Imprint';

  @override
  String get searchFieldCollection => 'Collection';

  @override
  String get searchFieldNoCover => 'No cover';

  @override
  String get searchFieldNotes => 'Notes';

  @override
  String get searchFieldHasNotes => 'Has notes';

  @override
  String get searchOpContains => 'contains';

  @override
  String get searchOpExactly => 'is exactly';

  @override
  String get searchOpStartsWith => 'starts with';

  @override
  String get searchOpIncludes => 'includes';

  @override
  String get searchOpNotIncludes => 'doesn\'t include';

  @override
  String get searchOpIncludesAll => 'includes all';

  @override
  String get searchOpEquals => '=';

  @override
  String get searchOpNotEquals => '≠';

  @override
  String get searchOpGreaterThan => '>';

  @override
  String get searchOpLessThan => '<';

  @override
  String get searchOpBetween => 'between';

  @override
  String get searchOpIs => 'is';

  @override
  String get searchOpIsNot => 'is not';

  @override
  String get paginationCurrentPageShort => 'Pg.';

  @override
  String get paginationStartPhysical => 'Start (Physical)';

  @override
  String get paginationEndPhysical => 'End (Physical)';

  @override
  String get paginationStartVisual => 'Start (Visual)';

  @override
  String get paginationEndVisual => 'End (Visual)';

  @override
  String get paginationAdvancedButton => 'Advanced';

  @override
  String get unknownAuthor => 'Unknown';

  @override
  String get storagePermissionExplanation =>
      'To select a cover you need to grant storage access. You can do this from the application settings.';

  @override
  String get cameraPermissionExplanation =>
      'To take a photo you need to grant camera access. You can do this from the application settings.';

  @override
  String get settingsAutoPruneTagsTitle => 'Curățare categorii orfane';

  @override
  String get settingsAutoPruneTagsSub =>
      'Șterge automat categoriile care nu sunt folosite de niciun volum';

  @override
  String get settingsExcludedPruneTagsTitle => 'Categorii excluse';

  @override
  String settingsExcludedPruneTagsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorii protejate',
      one: '1 categorie protejată',
      zero: 'Nicio categorie exclusă',
    );
    return '$_temp0';
  }

  @override
  String get settingsPruneWarningTitle => 'Categorii orfane detectate';

  @override
  String get settingsPruneWarningContent =>
      'Activarea acestei opțiuni va șterge următoarele categorii deoarece nu sunt folosite de niciun volum. Doriți să continuați?';

  @override
  String get settingsAutomationTitle => 'Automatizare';

  @override
  String get removeFromCollection => 'Eliminați din colecție';

  @override
  String get removeFromImprint => 'Eliminați din amprentă';

  @override
  String get removeFromCategory => 'Eliminați din categorie';

  @override
  String get workEditionsEmpty => 'Nu s-au putut încărca ediții suplimentare.';

  @override
  String get workEditionsUseGeneral => 'Utilizați metadate generale';

  @override
  String workEditionsCount(int count) {
    return '$count ed.';
  }

  @override
  String get settingsLanguageGerman => 'German';

  @override
  String bulkSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selectate',
      one: '1 selectat',
    );
    return '$_temp0';
  }

  @override
  String get bulkActionEdit => 'Editare în masă';

  @override
  String get bulkActionDuplicate => 'Duplică';

  @override
  String get bulkActionDelete => 'Șterge';

  @override
  String get bulkDeleteTitle => 'Șterge cărți';

  @override
  String bulkDeleteConfirm(int count) {
    return 'Ștergeți cele $count cărți selectate? Această acțiune nu poate fi anulată.';
  }

  @override
  String bulkEditTitle(int count) {
    return 'Editează $count cărți';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return '$count cărți actualizate';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return '$count cărți duplicate';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return '$count cărți șterse';
  }

  @override
  String get padlockLockedHint => 'Câmp blocat (fără modificări)';

  @override
  String get padlockUnlockedHint => 'Câmp deblocat (se va aplica tuturor)';

  @override
  String get bulkNotesMode => 'Mod notițe';

  @override
  String get bulkNotesModeOverwrite => 'Înlocuiește notița existentă';

  @override
  String get bulkNotesModeAppend => 'Adaugă la sfârșitul notiței';

  @override
  String get bulkEditNoFieldsUnlocked =>
      'Deblocați cel puțin un câmp pentru a aplica modificările';

  @override
  String get authorMultiHelpTitle => 'Autori multipli';

  @override
  String get authorMultiHelpContent =>
      'Puteți introduce mai mulți autori separați prin punct și virgulă (;), bară (/) sau virgulă (,). Autocompletarea va sugera nume pentru fiecare autor.';

  @override
  String get translatorMultiHelpTitle => 'Traducători multipli';

  @override
  String get translatorMultiHelpContent =>
      'Puteți introduce mai mulți traducători separați prin punct și virgulă (;), bară (/) sau virgulă (,). Autocompletarea va sugera nume pentru fiecare traducător.';

  @override
  String get narratorMultiHelpTitle => 'Multiple narrators';

  @override
  String get narratorMultiHelpContent =>
      'You can specify multiple narrators separated by a semicolon (;), slash (/), or comma (,). Autocomplete will suggest individual names for each narrator.';

  @override
  String get padlockResetTitle => 'Blocați câmpul?';

  @override
  String get padlockResetContent =>
      'Modificările aduse acestui câmp se vor pierde. Doriți să continuați?';

  @override
  String get storageDbMoveSuccess =>
      'Baza de date a fost mutată cu succes. Se repornește aplicația...';

  @override
  String get storageDbErrorNotWritable =>
      'Folderul selectat nu poate fi scris. Încearcă altă locație.';

  @override
  String get storageDbErrorNeedsAllFiles =>
      'Folderul selectat nu poate fi scris. Pe Android 11+, activează „Acces la toate fișierele” în setările de stocare pentru a folosi foldere externe.';

  @override
  String get storageDbErrorSameFolder =>
      'Baza de date se află deja în folderul selectat.';

  @override
  String get storageDbErrorSourceMissing =>
      'Fișierul bazei de date curente nu a fost găsit.';

  @override
  String get storageDbErrorCloseFailed =>
      'Baza de date nu a putut fi închisă în siguranță. Nu s-a mutat nimic; încearcă din nou.';

  @override
  String get storageDbErrorCopyFailed =>
      'Copierea bazei de date a eșuat. Datele tale nu au fost modificate. Se repornește aplicația...';

  @override
  String storageCoversMoved(int count) {
    return 'Coperți mutate: $count';
  }

  @override
  String get dbMissingTitle => 'Biblioteca nu a fost găsită';

  @override
  String dbMissingBody(String path) {
    return 'Baza de date a bibliotecii nu a fost găsită în folderul personalizat:\n$path\n\nDacă se află pe un suport amovibil, reconectează-l și încearcă din nou. Poți reveni și la locația implicită, unde se va deschide biblioteca existentă sau se va crea una goală.';
  }

  @override
  String get dbMissingUseDefault => 'Folosește locația implicită';

  @override
  String get bookFormFinishDateRequired =>
      'Data finalizării este obligatorie când este marcat ca Citit';

  @override
  String get ownershipEventDeleteConfirm =>
      'Ștergeți această intrare din istoricul de proprietate?';

  @override
  String get mediaTypeReading => 'Reading';

  @override
  String get mediaTypeAudio => 'Audio';

  @override
  String get mediaTypeBoth => 'Both';

  @override
  String get fieldNarrator => 'Narrator';

  @override
  String get fieldPlatform => 'Platform';

  @override
  String get fieldDuration => 'Total duration';

  @override
  String get fieldAudioPosition => 'Current position';

  @override
  String get durationInvalid => 'Use hh:mm or a number of hours';

  @override
  String get audioPositionBeyondDuration =>
      'Position is beyond the total duration';

  @override
  String get audioProgressTitle => 'Listening progress';

  @override
  String get audioDurationMissing =>
      'Set the total duration in the book form to track progress';

  @override
  String audioProgress(String current, String total, String percent) {
    return '$current / $total · $percent%';
  }

  @override
  String get fieldAudioPublisher => 'Audio publisher';

  @override
  String get fieldAudioIdentifier => 'Audio ISBN / ASIN';

  @override
  String get mixedStartTitle => 'Where do you start?';

  @override
  String get mixedStartPage => 'Starting page';

  @override
  String get mixedStartPosition => 'Starting position';

  @override
  String mixedLastAudio(String position) {
    return 'Last listened: $position';
  }

  @override
  String mixedLastPage(String page) {
    return 'Last page read: $page';
  }

  @override
  String get mixedOverlapWarning =>
      'You\'re starting before where you left off in this medium: that stretch will count only once.';

  @override
  String get mixedSkip => 'Continue where I left off';

  @override
  String get mixedContinue => 'Continue';

  @override
  String get mixedInvalidPage => 'Enter a valid page';

  @override
  String get mixedSuggested => 'Estimated from the sections';

  @override
  String get audioAnchorStart => 'Audio start';

  @override
  String get audioAnchorEnd => 'Audio end';

  @override
  String get audioAnchorMarker => 'Audio position';

  @override
  String get audioSectionStart => 'Start';

  @override
  String get audioSectionEnd => 'End';

  @override
  String get audioSectionsButton => 'Sections';

  @override
  String get fieldMediaType => 'Medium';

  @override
  String get statsListeningTitle => 'LISTENING';

  @override
  String get statsListeningSub => 'time listened';

  @override
  String get statsDailyListeningTitle => 'DAILY LISTENING';

  @override
  String get statsOptListeningTitle => 'Time listened';

  @override
  String get statsOptListeningSub => 'Total audiobook hours listened';

  @override
  String get statsOptDailyListeningTitle => 'Daily listening';

  @override
  String get statsOptDailyListeningSub => 'Hours listened per day';

  @override
  String get statsGoalTypeListening => 'Hours listened';

  @override
  String get statsGoalTargetTimeLabel => 'Target (hh:mm or hours)';

  @override
  String statsGoalRemainingTime(String time) {
    return '$time remaining';
  }

  @override
  String get statsHeatmapTitle => 'ACTIVITY';

  @override
  String get statsOptHeatmapTitle => 'Activity heatmap';

  @override
  String get statsOptHeatmapSub => 'Calendar of reading and listening days';

  @override
  String get statsHeatmapAll => 'All';

  @override
  String get statsHeatmapPages => 'Pages';

  @override
  String get statsHeatmapListening => 'Listening';

  @override
  String statsHeatmapActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active days',
      one: '1 active day',
    );
    return '$_temp0';
  }

  @override
  String get statsRangeAllTime => 'All time';

  @override
  String get statsRangeThisMonth => 'This month';

  @override
  String get statsRangeLast3Months => 'Last 3 months';

  @override
  String get statsRangeThisYear => 'This year';

  @override
  String get statsRangeLast3Years => 'Last 3 years';

  @override
  String get statsAvgPagesSubRead => 'pages per book read';

  @override
  String get statsBooksReadTitle => 'BOOKS READ';

  @override
  String get statsBooksReadSub => 'reads finished';

  @override
  String get statsOptBooksReadTitle => 'Books read';

  @override
  String get statsOptBooksReadSub => 'Reads finished in a period';

  @override
  String get statsHeatmapScale => 'Intensity threshold';

  @override
  String get statsHeatmapScalePages => 'Pages per day for full colour';

  @override
  String get statsHeatmapScaleListening => 'Listening per day for full colour';

  @override
  String get statsHeatmapScaleAutoHint => 'Automatic';

  @override
  String get statsHeatmapScaleHelp =>
      'Empty: the busiest day sets the maximum. The scale is logarithmic, so ordinary days stay visible even after an exceptional one.';

  @override
  String get settingsLanguageChinese => 'Simplified Chinese';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingWelcomeBody =>
      'Everything stays on your device, with no accounts or ads. In a few steps you can bring your library in and set the app up your way.';

  @override
  String get onboardingLibraryTitle => 'Bring your library';

  @override
  String get onboardingLibraryText =>
      'Import from another app or restore an Openshelf backup. You can also start with an empty library.';

  @override
  String get onboardingLibraryEmpty =>
      'Your library is empty. You can add books later by scanning or searching.';

  @override
  String onboardingLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your library has $count books',
      one: 'Your library has 1 book',
    );
    return '$_temp0';
  }

  @override
  String get onboardingSourcesTitle => 'Where books come from';

  @override
  String get onboardingSourcesText =>
      'When you scan or search for a book, Openshelf looks it up in these open sources. You can turn them on or off and reorder them in Settings.';

  @override
  String get onboardingSourceOpenLibrary =>
      'Internet Archive\'s open catalogue. The main source, with nothing to set up.';

  @override
  String get onboardingSourceGoogleBooks =>
      'Widens coverage. Works best with your own free key, which is optional.';

  @override
  String get onboardingSourceInventaire =>
      'A free, collaborative database built on Wikidata.';

  @override
  String get onboardingAppearanceTitle => 'Language and theme';

  @override
  String get onboardingAppearanceText =>
      'Choose how the app looks. You can change it at any time.';

  @override
  String get onboardingDoneTitle => 'All set';

  @override
  String get onboardingDoneText =>
      'You can change all of this at any time in Settings.';

  @override
  String get onboardingTipsSwitch => 'Show tips while using the app';

  @override
  String get onboardingTipsSwitchSub =>
      'Short hints the first time you open each screen.';

  @override
  String get tipLibraryAddTitle => 'Add books';

  @override
  String get tipLibraryAddText =>
      'Scan a barcode, search by title or ISBN, or go through your search history.';

  @override
  String get tipLibrarySearchTitle => 'Search';

  @override
  String get tipLibrarySearchText =>
      'Type to find books by title, author or ISBN. At the top you pick the mode: basic, advanced or boolean.';

  @override
  String get tipLibrarySelectTitle => 'Select several books';

  @override
  String get tipLibrarySelectText =>
      'Long-press a book to select several and duplicate, delete or edit them at once.';

  @override
  String get tipDetailProgressTitle => 'Log your progress';

  @override
  String get tipDetailProgressText =>
      'Tap here to record how far you\'ve read or listened. Every step goes into your history and stats.';

  @override
  String get tipDetailSectionsTitle => 'Sections and markers';

  @override
  String get tipDetailSectionsText =>
      'Here you see the progress of each section and the book\'s markers. Tap a section to continue reading in it.';

  @override
  String get tipDetailRereadsTitle => 'Rereads and history';

  @override
  String get tipDetailRereadsText =>
      'In Details you can start a reread, of the whole book or just some sections, and see your reading and ownership history.';

  @override
  String get tipFormMediaTitle => 'Format and medium';

  @override
  String get tipFormMediaText =>
      'Say whether the book is for reading, listening or both. The physical format is chosen just below.';

  @override
  String get tipFormPaginationTitle => 'Advanced pagination';

  @override
  String get tipFormPaginationText =>
      'Split the book into sections with their own numbering (Roman, Arabic) and add markers to track progress part by part.';

  @override
  String get tipFormImprintsTitle => 'Imprints and collections';

  @override
  String get tipFormImprintsText =>
      'In Details you set the book\'s imprint, collections and categories.';

  @override
  String get tipShelvesSmartTitle => 'Smart shelves';

  @override
  String get tipShelvesSmartText =>
      'Create shelves from filters: they update themselves when you add books that match.';

  @override
  String get tipShelvesCategoriesTitle =>
      'Categories, imprints and collections';

  @override
  String get tipShelvesCategoriesText =>
      'From here you manage your categories, the imprints you curate and your collections.';

  @override
  String get tipStatsAddTitle => 'Add widgets';

  @override
  String get tipStatsAddText =>
      'Choose which stats to see: pages, streaks, goals, the activity heatmap and more.';

  @override
  String get tipStatsArrangeTitle => 'Arrange';

  @override
  String get tipStatsArrangeText =>
      'Tap here to move, resize or remove widgets. Tap again when you\'re done.';

  @override
  String get tipStatsConfigureTitle => 'Adjust each widget';

  @override
  String get tipStatsConfigureText =>
      'Some widgets have a ⋮ menu to choose their period, what they measure or their threshold. Tap a goal to edit it.';

  @override
  String get tipNext => 'Next';

  @override
  String get tipDone => 'Got it';

  @override
  String get tipSkipAll => 'Skip tips';

  @override
  String get settingsShowTipsAgain => 'Show tips again';

  @override
  String get settingsShowTipsAgainSub => 'Show each screen\'s tips again';

  @override
  String get settingsTipsReset =>
      'Tips will show again when you open each screen';

  @override
  String get tipLibrarySortTitle => 'Sort';

  @override
  String get tipLibrarySortText =>
      'Choose how the library is sorted. Drag the criteria to set their priority and switch the direction of each one.';

  @override
  String get tipLibrarySettingsTitle => 'View settings';

  @override
  String get tipLibrarySettingsText =>
      'This is where you decide what each book shows in the library. Let\'s take a look.';

  @override
  String get tipDisplayFieldsTitle => 'Book fields';

  @override
  String get tipDisplayFieldsText =>
      'Turn on the details you want to see for each book and drag them by the handle to change their order.';

  @override
  String get tipDisplayAppSettingsTitle => 'App settings';

  @override
  String get tipDisplayAppSettingsText =>
      'This button leads to all the settings: appearance, search, storage, imports and backups.';

  @override
  String get tipLibrarySearchAdvancedTitle => 'Advanced search';

  @override
  String get tipLibrarySearchAdvancedText =>
      'Search specific fields (title, author, publisher, ISBN, language, notes or reading dates) and filter in its tabs by status, format and medium, imprint, category or collection.';

  @override
  String get tipLibrarySearchBooleanTitle => 'Boolean search';

  @override
  String get tipLibrarySearchBooleanText =>
      'Chain conditions on any field and choose how they combine, for what filters can\'t reach. A filtered search can be saved as a shelf.';

  @override
  String get whatsNewTitle => 'What\'s new';

  @override
  String whatsNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get whatsNewFullNotes =>
      'The full notes for each version are on Openshelf\'s releases page on GitHub.';

  @override
  String get whatsNewShowTips => 'Show tips around the app';

  @override
  String get whatsNewClose => 'Close';

  @override
  String get whatsNew16AudioTitle => 'Audiobooks and mixed mode';

  @override
  String get whatsNew16AudioText =>
      'Track books in print, in audio or both. Mixed progress combines pages and time, with a segment for each medium.';

  @override
  String get whatsNew16ListeningTitle => 'Listening stats';

  @override
  String get whatsNew16ListeningText =>
      'Time listened, an activity heatmap and listening goals alongside your reading ones.';

  @override
  String get whatsNew16RereadsTitle => 'Rereads by section';

  @override
  String get whatsNew16RereadsText =>
      'Rereads work by section too, and the history shows pages read and time listened separately.';

  @override
  String get whatsNew16FiltersTitle => 'Filter by medium';

  @override
  String get whatsNew16FiltersText =>
      'Advanced search and smart shelves can filter by print, audio or mixed.';

  @override
  String get whatsNew16CropTitle => '2:3 crop';

  @override
  String get whatsNew16CropText =>
      'A new 2:3 portrait preset when cropping covers.';

  @override
  String get whatsNew17TipsTitle => 'Tips around the app';

  @override
  String get whatsNew17TipsText =>
      'Each screen can explain its controls the first time you open it. Turn them on below or in Settings.';

  @override
  String get whatsNew17StatsTitle => 'Stats by period';

  @override
  String get whatsNew17StatsText =>
      'The pages and average pages widgets choose their period, there\'s a new books read widget, and the activity heatmap has an adjustable threshold.';

  @override
  String get whatsNew17ChineseTitle => 'Simplified Chinese';

  @override
  String get whatsNew17ChineseText =>
      'Openshelf is now available in Simplified Chinese, and anything not yet translated in any language shows in English.';
}
