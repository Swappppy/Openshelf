// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Openshelf';

  @override
  String errorPrefix(String message) {
    return '错误: $message';
  }

  @override
  String errorGeneric(String error) {
    return '错误: $error';
  }

  @override
  String criticalStartError(String error) {
    return '启动应用时出错: $error';
  }

  @override
  String get navLibrary => '图书馆';

  @override
  String get navShelves => '书架';

  @override
  String get navStats => '统计';

  @override
  String get libraryTitle => '图书馆';

  @override
  String get libraryEmpty => '你的书架是空的';

  @override
  String get libraryEmptyHint => '你的第一本书会是什么？';

  @override
  String get libraryAddFirstBook => '添加第一本书';

  @override
  String get libraryNoResults => '没有结果';

  @override
  String get libraryNoResultsHint => '试试其他筛选条件';

  @override
  String get addBook => '添加图书';

  @override
  String get displaySettings => '在图书馆显示';

  @override
  String get displaySettingsDragHint => '拖动以重新排序';

  @override
  String get settingsButton => '设置';

  @override
  String get fieldAuthor => '作者';

  @override
  String get fieldPublisher => '出版社';

  @override
  String get fieldYear => '出版年份';

  @override
  String get fieldRating => '评分';

  @override
  String get fieldTags => '标签';

  @override
  String get fieldReadingProgress => '阅读进度';

  @override
  String get fieldStatusChip => '状态标识';

  @override
  String get searchHint => '按标题搜索...';

  @override
  String get filterAuthor => '作者';

  @override
  String get filterIsbn => 'ISBN';

  @override
  String get filterPublisher => '出版社';

  @override
  String get filterCollection => '收藏';

  @override
  String get filterImprintLabel => '出版商标‌';

  @override
  String imprintBookCount(int count) {
    return '图书数量 $count';
  }

  @override
  String get filterTagsLabel => '类别';

  @override
  String get done => '确定';

  @override
  String get loading => '加载中...';

  @override
  String get loadingImport => '正在导入图书，请稍候...';

  @override
  String get loadingExport => '正在导出图书，请稍候...';

  @override
  String get exportProgressData => '正在导出数据...';

  @override
  String get exportProgressMedia => '准备媒体文件...';

  @override
  String get exportProgressCompress => '正在压缩备份...';

  @override
  String get exportProgressFinalize => '正在打开分享菜单...';

  @override
  String exportSaveSuccess(String path) {
    return '备份已保存到 $path';
  }

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get create => '创建';

  @override
  String get edit => '编辑';

  @override
  String get duplicate => '复制';

  @override
  String get photo => '图片';

  @override
  String get url => 'URL';

  @override
  String get download => '下载';

  @override
  String get retry => '重试';

  @override
  String get share => '分享';

  @override
  String get saveToDevice => '保存到设备';

  @override
  String get addBookModalTitle => '增加图书';

  @override
  String get addBookModalSubtitle => '‌请选择添加图书的方式';

  @override
  String get addManually => '手动添加';

  @override
  String get addManuallySubtitle => '请自行填写数据';

  @override
  String get searchBook => '搜索图书';

  @override
  String get searchBookSubtitle => '按书名、作者或 ISBN';

  @override
  String get scanBarcode => '扫描条形码';

  @override
  String get scanBarcodeSubtitle => '把相机对准ISBN';

  @override
  String get scanIsbnText => '扫描ISBN号码';

  @override
  String get scanIsbnTextSubtitle => '对准打印的数字';

  @override
  String get scanIsbnSelect => '点击 ISBN 以选择它';

  @override
  String get scanOcrHoldMessage => '保持画面几秒钟...';

  @override
  String get scanBarcodePermission => '扫描条形码需要相机权限';

  @override
  String get scanBatch => '批量扫描';

  @override
  String get scanBatchSubtitle => '连续扫描多本书';

  @override
  String get searchHistoryTitle => '搜索与扫描历史';

  @override
  String get searchHistorySubtitle => '查看搜索历史和失败/离线的扫描';

  @override
  String get searchHistoryEmpty => '没有搜索或扫描历史';

  @override
  String get searchHistoryClear => '清除历史';

  @override
  String get searchHistoryTypeBarcode => '扫描条形码';

  @override
  String get searchHistoryTypeBatch => '批量扫描';

  @override
  String get searchHistoryTypeText => '文本搜索';

  @override
  String get searchHistoryStatusSuccess => '成功';

  @override
  String get searchHistoryStatusFailed => '失败';

  @override
  String get searchHistoryStatusPending => '待处理‌';

  @override
  String get searchHistorySaved => '历史已保存';

  @override
  String get scanModeBarcode => '条形码';

  @override
  String get scanModeIsbn => 'ISBN号码';

  @override
  String get bookFormNewTitle => '新书';

  @override
  String get bookFormEditTitle => '编辑图书';

  @override
  String get tabMain => '主页';

  @override
  String get tabDetails => '详情';

  @override
  String get fieldTitle => '书名';

  @override
  String get fieldSubtitle => '副书名';

  @override
  String get fieldDescription => '描述';

  @override
  String get fieldIsbn => 'ISBN';

  @override
  String get fieldLanguage => '语言';

  @override
  String get fieldIsTranslation => '是翻译吗？';

  @override
  String get fieldOriginalTitle => '原著书名';

  @override
  String get fieldOriginalLanguage => '原著语言';

  @override
  String get fieldTranslator => '译者';

  @override
  String get fieldReads => '阅读';

  @override
  String get fieldCopies => '副本';

  @override
  String get fieldTotalPages => '总页数';

  @override
  String get fieldTotalBooks => '图书总数';

  @override
  String get fieldCurrentPage => '当前页';

  @override
  String get fieldNotes => '笔记';

  @override
  String get fieldCollection => '收藏 / 系列';

  @override
  String get fieldCollectionNumber => '收藏数量';

  @override
  String get sectionBasicInfo => '基本信息';

  @override
  String get sectionCategories => '类别';

  @override
  String get sectionReadingStatus => '阅读状态';

  @override
  String get sectionFormat => '格式';

  @override
  String get sectionRating => '评分';

  @override
  String get sectionImprint => '出版商标';

  @override
  String get coverPickPhoto => '拍照';

  @override
  String get coverPickUrl => 'URL';

  @override
  String get coverSearch => '搜索';

  @override
  String get coverUrlDialogTitle => '封面图片网址';

  @override
  String get coverUrlHint => 'https://ejemplo.com/portada.jpg';

  @override
  String get coverDownloadError => '无法下载图片';

  @override
  String get imageProcessError => '无法处理图片';

  @override
  String get imageProcessing => '正在处理图片...';

  @override
  String get imagePreparing => '正在准备图片...';

  @override
  String get imageOptimizing => '正在优化图片...';

  @override
  String get cropCoverTitle => '裁剪封面';

  @override
  String get cropImprintTitle => '';

  @override
  String get tagSearchOrCreate => '搜索或创建类别';

  @override
  String get tagCreateHint => '输入并按确定键以添加或创建';

  @override
  String get tagNoCategories => '还没有创建类别';

  @override
  String get imprintSearch => '搜索出版社';

  @override
  String get requiredField => '必填项';

  @override
  String get statusWantToRead => '想读';

  @override
  String get statusReading => '在读';

  @override
  String get statusRead => '已读';

  @override
  String get statusAbandoned => '放弃';

  @override
  String get statusPaused => '暂停';

  @override
  String get ownershipStatusBought => '已购买';

  @override
  String get ownershipStatusGifted => '赠送';

  @override
  String get ownershipStatusBorrowed => '借阅';

  @override
  String get ownershipStatusReturned => '已归还';

  @override
  String get ownershipStatusSold => '已售';

  @override
  String get ownershipStatusOther => '其它';

  @override
  String get formatPaperback => '平装本';

  @override
  String get formatHardcover => '精装本';

  @override
  String get formatLeatherbound => '皮面精装';

  @override
  String get formatRustic => '软面平装';

  @override
  String get formatDigital => '数码';

  @override
  String get formatOther => '其它';

  @override
  String get bookDetailNotFound => '图书没找到';

  @override
  String get bookDetailPagePickerTitle => '当前页';

  @override
  String get bookDetailNotesTitle => '个人笔记';

  @override
  String get bookDetailNotesHint => '在这里书写你的笔记...';

  @override
  String get bookDetailNotesEmpty => '点击添加笔记...';

  @override
  String get bookDetailDeleteTitle => '删除图书';

  @override
  String bookDetailDeleteConfirm(String title) {
    return '删除 \"$title\"？ 此操作不能撤销。';
  }

  @override
  String get bookDetailDuplicateTitle => '复制图书';

  @override
  String bookDetailDuplicateConfirm(String title) {
    return '你想创建一个 \"$title\"的完全副本吗？';
  }

  @override
  String get bookDetailNewReadingWholeBook => '整本书';

  @override
  String get bookDetailNewReadingWholeBookDescription => '从今天开始将记录一次完整的重读。';

  @override
  String get bookDetailNewReadingSections => '章节';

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
    return '阅读 ${count}x';
  }

  @override
  String get bookDetailNewReadingSelectSections => '选择要重读的章节';

  @override
  String get bookDetailStartNewReadingPrompt => '你想开始一次新的阅读吗？';

  @override
  String get bookDetailStartNewReadingTitle => '新阅读';

  @override
  String get bookDetailStartNewReadingButton => '开始新阅读';

  @override
  String get selectAll => '选择所有';

  @override
  String get bookDetailDeleteReadPrompt => '要删除最后一次正在进行的阅读吗？本次会话的日期将会丢失。';

  @override
  String get bookDetailReadHistoryTitle => '阅读历史';

  @override
  String get bookDetailReadOngoing => '进行中';

  @override
  String bookDetailReadNumber(int number) {
    return '阅读 $number';
  }

  @override
  String bookDetailReadEditDialogTitle(Object number) {
    return '编辑阅读 $number';
  }

  @override
  String get bookDetailReadDeleteConfirm => '要删除这条历史记录吗？';

  @override
  String get bookDetailReadNumberLabel => '阅读数量';

  @override
  String get bookDetailFieldPages => '页';

  @override
  String get bookDetailFieldCategories => '类别';

  @override
  String get bookDetailFieldFormat => '格式';

  @override
  String get bookDetailFieldRating => '评分';

  @override
  String get bookDetailFieldImprintSection => '';

  @override
  String get bookDetailFieldPersonalNotes => '个人笔记';

  @override
  String get bookDetailFieldAdded => '添加';

  @override
  String get bookDetailFieldStarted => '开始阅读';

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
  String get paginationRestartFromZero => '';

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
    return '';
  }

  @override
  String get bulkActionEdit => '';

  @override
  String get bulkActionDuplicate => '';

  @override
  String get bulkActionDelete => '';

  @override
  String get bulkDeleteTitle => '';

  @override
  String bulkDeleteConfirm(int count) {
    return '';
  }

  @override
  String bulkEditTitle(int count) {
    return '';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return '';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return '';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return '';
  }

  @override
  String get padlockLockedHint => '';

  @override
  String get padlockUnlockedHint => '';

  @override
  String get bulkNotesMode => '';

  @override
  String get bulkNotesModeOverwrite => '';

  @override
  String get bulkNotesModeAppend => '';

  @override
  String get bulkEditNoFieldsUnlocked => '';

  @override
  String get authorMultiHelpTitle => '';

  @override
  String get authorMultiHelpContent => '';

  @override
  String get translatorMultiHelpTitle => '';

  @override
  String get translatorMultiHelpContent => '';

  @override
  String get narratorMultiHelpTitle => '';

  @override
  String get narratorMultiHelpContent => '';

  @override
  String get padlockResetTitle => '';

  @override
  String get padlockResetContent => '';

  @override
  String get storageDbMoveSuccess => '';

  @override
  String get storageDbErrorNotWritable => '';

  @override
  String get storageDbErrorNeedsAllFiles => '';

  @override
  String get storageDbErrorSameFolder => '';

  @override
  String get storageDbErrorSourceMissing => '';

  @override
  String get storageDbErrorCloseFailed => '';

  @override
  String get storageDbErrorCopyFailed => '';

  @override
  String storageCoversMoved(int count) {
    return '';
  }

  @override
  String get dbMissingTitle => '';

  @override
  String dbMissingBody(String path) {
    return '';
  }

  @override
  String get dbMissingUseDefault => '';

  @override
  String get bookFormFinishDateRequired => '';

  @override
  String get ownershipEventDeleteConfirm => '';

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
}
