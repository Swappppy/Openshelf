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
  String get cropImprintTitle => 'Crop imprint';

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
  String get bookDetailFieldImprintSection => '出版品牌';

  @override
  String get bookDetailFieldPersonalNotes => '个人笔记';

  @override
  String get bookDetailFieldAdded => '添加';

  @override
  String get bookDetailFieldStarted => '开始阅读';

  @override
  String get bookDetailFieldFinished => '结束阅读';

  @override
  String get fieldOwnershipStatus => '归属状态';

  @override
  String get ownershipHistoryTitle => '归属历史';

  @override
  String get ownershipLogEmpty => '没有归属事件记录。';

  @override
  String get ownershipEventPerson => '个人 / 谁';

  @override
  String get ownershipEventDate => '日期';

  @override
  String get ownershipEventNotes => '笔记';

  @override
  String pageProgress(String current, String total, String percent) {
    return '$current / $total 页 · $percent%';
  }

  @override
  String pageProgressShort(String current, String total) {
    return '$current / $total';
  }

  @override
  String pageSuffix(int count) {
    return '$count 页。';
  }

  @override
  String get pagesLabel => '页';

  @override
  String get shelvesTitle => '书架';

  @override
  String get shelvesSectionByStatus => '由状态';

  @override
  String get shelvesSectionMine => '书架';

  @override
  String get shelvesSectionManagement => '管理';

  @override
  String get shelfAllBooks => '所有图书';

  @override
  String get shelfReading => '在读';

  @override
  String get shelfRead => '已读';

  @override
  String booksReadProgress(int readCount, int totalCount) {
    return '$readCount / $totalCount 已读图书';
  }

  @override
  String get shelfWantToRead => '待读';

  @override
  String get shelfAbandoned => '放弃';

  @override
  String get shelfPaused => '暂停';

  @override
  String get shelfNewTooltip => '新书架';

  @override
  String get shelfEmpty => '你没有定制书架';

  @override
  String get shelfEmptySubtitle => '按你喜欢的方式整理图书';

  @override
  String get shelvesAddFirstShelf => '创建书架';

  @override
  String get shelfBooksEmpty => '这个书架没有图书';

  @override
  String get shelfBooksEmptyHint => '符合筛选条件的书会显示在这里。';

  @override
  String get shelfStatusBooksEmpty => '这儿没有图书';

  @override
  String get shelfFormNew => '新书架';

  @override
  String get shelfFormEdit => '编辑书架';

  @override
  String get shelfFormNameLabel => '书架名称';

  @override
  String get collectionNameLabel => '收藏名称';

  @override
  String get shelfFormSectionStatus => '在读状态';

  @override
  String get shelfFormSectionTitle => 'Title';

  @override
  String get shelfFormSectionAuthor => '作者';

  @override
  String get shelfFormSectionPublisher => '出版社';

  @override
  String get shelfFormSectionIsbn => 'ISBN';

  @override
  String get shelfFormSectionCollection => '收藏';

  @override
  String get shelfFormSectionCategories => '类别';

  @override
  String get shelfFormSectionImprint => '出版品牌';

  @override
  String get shelfFormHintTitle => '按书名搜索';

  @override
  String get shelfFormHintAuthor => '作者姓名';

  @override
  String get shelfFormHintPublisher => '出版社名称';

  @override
  String get shelfFormHintIsbn => 'ISBN';

  @override
  String get shelfFormHintCollection => '收藏名称';

  @override
  String get shelfFormStatusAny => 'Any';

  @override
  String get shelfOptionEdit => '编辑书架';

  @override
  String get shelfOptionDelete => '删除';

  @override
  String get shelfStatusLabelReading => '在读';

  @override
  String get shelfStatusLabelRead => '已读';

  @override
  String get shelfStatusLabelWantToRead => '待读';

  @override
  String get shelfStatusLabelAbandoned => '放弃';

  @override
  String get shelfStatusLabelPaused => '暂停';

  @override
  String get managementCategories => '类别';

  @override
  String get managementCategoryCount => '图书数量';

  @override
  String get managementImprints => '出版品牌';

  @override
  String get managementCollections => '收藏';

  @override
  String get managementCategoryCloudCurve => 'Algorithmic curve (Books)';

  @override
  String get tagNone => '还没有分类';

  @override
  String get tagNoneSubtitle => '分类可以帮助你找到书籍，并生成图书馆导图';

  @override
  String get categoriesAddFirst => '新类别';

  @override
  String get tagNew => '新类别';

  @override
  String get tagNewDialogTitle => '新类别';

  @override
  String get tagNameLabel => '名称';

  @override
  String get tagColorLabel => '颜色';

  @override
  String get tagDeleteTitle => '删除类别';

  @override
  String tagDeleteConfirm(String name) {
    return '删除 \"$name\"?';
  }

  @override
  String get imprintNone => '还没有出版品牌';

  @override
  String get imprintNoneSubtitle => '按出版社或其旗下品牌整理你的书';

  @override
  String get imprintsAddFirst => '添加出版品牌';

  @override
  String get imprintNew => '新出版品牌';

  @override
  String get imprintNewDialogTitle => '新出版品牌';

  @override
  String get imprintEditDialogTitle => '编辑出版品牌';

  @override
  String get imprintNameLabel => '出版品牌名称';

  @override
  String get imprintAddImageHint => '点击添加图片';

  @override
  String get imprintChangeImageHint => '点击修改图片';

  @override
  String get imprintUrlDialogTitle => '图片网址';

  @override
  String get imprintUrlHint => 'https://ejemplo.com/sello.jpg';

  @override
  String get imprintDeleteTitle => '删除出版品牌';

  @override
  String imprintDeleteConfirm(String name) {
    return '删除 \"$name\"?';
  }

  @override
  String get imprintNoImprints => '没有创建出版品牌';

  @override
  String get collectionNone => '还没有出版品牌';

  @override
  String get collectionNoneSubtitle => '创建收藏并整理你的书籍';

  @override
  String get collectionsAddFirst => '新收藏';

  @override
  String get collectionDeleteTitle => '删除收藏';

  @override
  String collectionDeleteConfirm(String name) {
    return '删除 \"$name\"?';
  }

  @override
  String get onboardingWelcomeTitle => '欢迎使用 Openshelf';

  @override
  String get onboardingWelcomeSub => '你的个人图书馆，全新想象';

  @override
  String get onboardingOrganizeTitle => '整理你的世界';

  @override
  String get onboardingOrganizeSub => '创建智能书架和主题收藏';

  @override
  String get onboardingProgressTitle => '跟踪你的进度';

  @override
  String get onboardingProgressSub => '阅读目标和详细统计';

  @override
  String get onboardingAddTitle => '立即添加';

  @override
  String get onboardingAddSub => '扫描条形码或在云端搜索';

  @override
  String get onboardingNext => '下一个';

  @override
  String get onboardingStart => '现在开始';

  @override
  String get settingsApplyIcon => '应用图标更改';

  @override
  String get settingsDynamicIcon => '动态应用图标';

  @override
  String get settingsDynamicIconSub => '更改主屏图标以匹配所选颜色（应用将重新启动）';

  @override
  String get settingsLibraryColumns => 'Library columns';

  @override
  String get settingsLibraryColumnsSub => '在网格视图中调整每行的图书数量';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '系统（自动）';

  @override
  String get settingsLanguageSpanish => '西班牙语';

  @override
  String get settingsLanguageEnglish => '英语';

  @override
  String get settingsLanguageFrench => '法语';

  @override
  String get settingsLanguageItalian => '意大利语';

  @override
  String get settingsLanguageCatalan => '加泰罗尼亚语';

  @override
  String get settingsLanguagePortuguese => '葡萄牙语（葡萄牙）';

  @override
  String get settingsLanguagePortugueseBR => '葡萄牙语（巴西）';

  @override
  String get settingsLanguageRussian => '俄语';

  @override
  String get settingsThemeMode => '主题模式';

  @override
  String get settingsThemeLight => '明亮';

  @override
  String get settingsThemeSystem => '系统';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsAccentColor => '强调色';

  @override
  String get settingsAccentColorHint => '点击一个颜色来应用';

  @override
  String get settingsSectionStorage => '存储';

  @override
  String get settingsCoversFolder => '封面文件夹';

  @override
  String get settingsDatabase => '数据库';

  @override
  String get settingsDefaultDir => '默认文件夹';

  @override
  String get settingsDbMoveTitle => '移动数据库';

  @override
  String get settingsDbMoveContent => '移动数据库需要重启应用。数据将被复制到新目录。要继续吗？';

  @override
  String get settingsDbMoveConfirm => '移动并重启';

  @override
  String get settingsSectionSearch => '图书搜索';

  @override
  String get settingsSearchServer => '服务器';

  @override
  String get settingsSearchServerHint => '通过ISBN或书名搜索图书';

  @override
  String get settingsSectionData => '数据管理';

  @override
  String get dataManagementOpenShelf => 'OpenShelf';

  @override
  String get dataManagementBookshelf => 'Bookshelf';

  @override
  String get dataManagementGoodreads => 'Goodreads';

  @override
  String get dataManagementLibraryThing => 'LibraryThing';

  @override
  String get dataManagementImport => '导入图书';

  @override
  String get dataManagementExport => '导出图书';

  @override
  String dataManagementImportHint(String source) {
    return '从 $source CSV导入';
  }

  @override
  String dataManagementImportHintJson(Object source) {
    return '从 $source JSON导出';
  }

  @override
  String dataManagementExportHint(String source) {
    return '导出到 $source CSV';
  }

  @override
  String dataManagementExportHintJson(Object source) {
    return '导出到 $source JSON';
  }

  @override
  String get dataManagementRestoreBackup => '恢复备份';

  @override
  String get dataManagementRestoreBackupHint => '从 OpenShelf 的 CSV/ZIP 恢复';

  @override
  String get dataManagementCreateBackup => '创建备份';

  @override
  String get dataManagementCreateBackupHint => '带封面的完整导出';

  @override
  String get settingsImportBookshelf => '从 Bookshelf 导入';

  @override
  String get settingsImportBookshelfHint => '从 CSV 导入书籍';

  @override
  String get settingsExportCsv => 'Export library';

  @override
  String get settingsExportCsvHint => '导出所有图书到 CSV 文件';

  @override
  String get settingsFullBackup => 'Restore library';

  @override
  String get settingsFullBackupHint => '从一个 CSV 文件恢复图书';

  @override
  String get settingsAllFilesAccess => '所有文件访问';

  @override
  String get settingsAllFilesAccessSub => '将数据库移动到外部文件夹所需（Android 11）';

  @override
  String get settingsAllFilesAccessInfo =>
      '此权限允许 Openshelf 管理其私人目录外的文件。它对于将数据库移动到自定义文件夹是必要的。注意：授予此权限后，应用可能会自动关闭。';

  @override
  String get settingsAutoNoCoverTitle => '无封面的书架';

  @override
  String get settingsAutoNoCoverSub => '自动创建一个无封面的书架';

  @override
  String get noCoverShelfTitle => '没有封面的图书';

  @override
  String get settingsCompressImagesTitle => '自动压缩封面';

  @override
  String get settingsCompressImagesSub => '在保存或导入图片时减小它们的大小';

  @override
  String get settingsBatchCompressTitle => '现在优化库';

  @override
  String get settingsBatchCompressSub => '压缩所有未优化的封面';

  @override
  String settingsBatchCompressSuccess(int count) {
    return '已优化 $count 个封面。';
  }

  @override
  String get exportTitle => 'Export Library';

  @override
  String get exportCoversPrompt => '你想在备份中包含封面图片吗？（CSV附带创建一个ZIP文件）';

  @override
  String get importRestoreCoversTitle => '恢复封面';

  @override
  String get importRestoreCoversPrompt => '你也有一个包含封面的 ZIP 文件可以用来恢复吗？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get devDeleteAllBooks => '删除所有书籍（开发者选项）';

  @override
  String get settingsDevClearDbSub => '开发者工具：清理数据库';

  @override
  String get settingsDevDbCleared => '数据库已清理';

  @override
  String get settingsImportSelectBackup => '选择 Openshelf 备份';

  @override
  String get settingsImportSelectCovers => '选择 Openshelf 封面 ZIP';

  @override
  String get devDeleteConfirmTitle => '要清空图书馆吗？';

  @override
  String get devDeleteConfirmContent => '这将永久删除所有书籍和分类。仅供测试。要继续吗？';

  @override
  String importSuccess(int count) {
    return '导入完成: $count 图书已添加。';
  }

  @override
  String importPartial(int added, int skipped) {
    return '部分导入: $added 已添加， $skipped 已跳过。';
  }

  @override
  String get settingsApiKeyTitle => 'Google Books API key';

  @override
  String get settingsApiKeyConfigured => '密钥已设置。Google Books可用。';

  @override
  String get settingsApiKeyMissing =>
      '没有密钥的话，Google Books会使用 Open Library作为替代。';

  @override
  String get settingsApiKeyHint => 'AIza...';

  @override
  String get settingsApiKeyShow => '显示';

  @override
  String get settingsApiKeyHide => '隐藏';

  @override
  String get settingsApiKeySave => '保存key';

  @override
  String get settingsApiKeySaved => 'Key已保存';

  @override
  String get settingsApiKeyClear => '清除key';

  @override
  String get settingsApiKeyHowTo => '如何获取';

  @override
  String get settingsApiKeyInstructionsTitle => '如何获取 Google Books API key';

  @override
  String get settingsApiKeyStep1 =>
      '打开 console.cloud.google.com 并使用你的 Google 账户登录。';

  @override
  String get settingsApiKeyStep2 => '创建一个新项目（名字无所谓）。';

  @override
  String get settingsApiKeyStep3 => '去 APIs 和服务 → 库，搜索 \"Books API\" 并启用它。';

  @override
  String get settingsApiKeyStep4 => '去 APIs 和服务 → 凭据 → 创建凭据 → API key。';

  @override
  String get settingsApiKeyStep5 => '可选但推荐：将key仅限于 Books API 使用。';

  @override
  String get settingsApiKeyStep6 => '复制生成的key（以“AIza…”开头）并粘贴到上方的字段中。';

  @override
  String get settingsApiKeyNote =>
      '这个密钥是免费的，每天最多可以进行1000次搜索。它不会和任何人分享：只保存在这台设备上。';

  @override
  String get bookSearchHint => '书名、作者或ISBN…';

  @override
  String get bookSearchPrompt => '按书名、作者或ISBN搜索';

  @override
  String bookSearchNoResults(String query) {
    return '没有 \"$query\" 的结果';
  }

  @override
  String bookSearchProvidersNotice(String providers) {
    return '结果来自: $providers。';
  }

  @override
  String get bookSearchRecommended => 'OpenShelf推荐';

  @override
  String get bookSearchRecommendedSource => 'OpenShelf推荐';

  @override
  String get bookSearchServerOpenLibrary => '打开库';

  @override
  String get bookSearchServerGoogleBooks => 'Google Books';

  @override
  String get bookSearchServerInventaire => 'Inventaire.io';

  @override
  String get bookSearchServerAnnasArchive => 'Anna\'s Archive';

  @override
  String get searchTabStatus => '状态';

  @override
  String get searchTabImprint => '出版品牌';

  @override
  String get searchTabCategory => '类别';

  @override
  String get searchTabCollection => '收藏';

  @override
  String searchFilterStatus(String value) {
    return '状态: $value';
  }

  @override
  String searchFilterImprint(String value) {
    return '出版品牌: $value';
  }

  @override
  String searchFilterCategory(String value) {
    return '类别: $value';
  }

  @override
  String searchFilterCollection(String value) {
    return '收藏: $value';
  }

  @override
  String searchActiveFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtros activos',
      one: '1 filtro activo',
    );
    return '$_temp0';
  }

  @override
  String get searchSaveAsShelf => '保存为书架';

  @override
  String get shelfShowInLibrary => '在图书馆显示';

  @override
  String get searchClearAll => '清除所有';

  @override
  String get addedToLibrary => '添加到图书馆';

  @override
  String get errorDuplicateIsbn => '图书馆中已存在';

  @override
  String get bookDuplicateTitle => '重复的图书';

  @override
  String bookDuplicateContent(String isbn) {
    return '你的图书馆已经有一本ISBN为 $isbn的书了。';
  }

  @override
  String get bookSearchErrorNoApiKey =>
      'Google Books需要一个 API key。\n在设置 → 图书搜索中进行配置。';

  @override
  String get bookSearchErrorRateLimit => 'Google Books已限制请求。\n请稍等并再次尝试。';

  @override
  String get bookSearchErrorNetwork => '无法连接到任何服务器。\n请检查你的网络连接并重试。';

  @override
  String get coverPickerTitle => '封面';

  @override
  String coverPickerIsbnLabel(String isbn) {
    return 'ISBN $isbn';
  }

  @override
  String get coverPickerNoResults => '没有找到这本书的封面。';

  @override
  String get coverPickerNetworkError => '无法连接。请检查你的网络。';

  @override
  String coverPickerProgress(int loaded, int total) {
    return '$loaded / $total';
  }

  @override
  String get statsTitle => '统计';

  @override
  String get statsPlaceholder => '你的统计数据会显示在这里';

  @override
  String get statsEmptySubtitle => '添加小组件来查看你的阅读习惯、目标和个人记录。';

  @override
  String get statsAddFirstWidget => '添加第一个小部件';

  @override
  String get statsAddWidgetTitle => '添加小部件';

  @override
  String get statsGoalTargetShelf => '目标书架';

  @override
  String searchFilterIsbnLabel(String isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String searchFilterLanguageLabel(String language) {
    return '语言: $language';
  }

  @override
  String searchFilterAuthorLabel(String author) {
    return '作者: $author';
  }

  @override
  String searchFilterSubtitleLabel(String subtitle) {
    return '副书名 $subtitle';
  }

  @override
  String searchFilterTranslatorLabel(String translator) {
    return '译者: $translator';
  }

  @override
  String searchFilterPublisherLabel(String publisher) {
    return '出版社: $publisher';
  }

  @override
  String get statsGoalTitle => '目标';

  @override
  String get statsGoalFullTitle => '阅读目标';

  @override
  String get statsGoalUnitBooks => '图书';

  @override
  String get statsGoalUnitPages => '页';

  @override
  String statsGoalRemaining(int count) {
    return '剩余$count';
  }

  @override
  String get statsGoalCompleted => '完成！';

  @override
  String get statsGoalNew => '新目标';

  @override
  String get statsGoalEdit => '标记目标';

  @override
  String get statsGoalDelete => '删除';

  @override
  String get statsGoalNameLabel => '名称 (例如：挑战 2026)';

  @override
  String get statsGoalTypeLabel => 'Type';

  @override
  String get statsGoalTypeBooks => '已读图书';

  @override
  String get statsGoalTypePages => '已读页';

  @override
  String get statsGoalTargetLabel => 'Numerical target';

  @override
  String get statsGoalFromLabel => '由';

  @override
  String get statsGoalToLabel => '到';

  @override
  String get statsPagesTitle => '页';

  @override
  String get statsPagesSub => '已读页';

  @override
  String get statsStreakTitle => 'STREAK';

  @override
  String get statsStreakSub => '连续几天';

  @override
  String get statsStatusTitle => '状态';

  @override
  String get statsAddedTitle => '已添加图书';

  @override
  String get statsAddedNoData => '无数据';

  @override
  String get statsCategoriesTitle => '类别';

  @override
  String get statsYearsTitle => '出版年';

  @override
  String get statsReadingTitle => '在读';

  @override
  String get statsReadingNowTitle => '现在在读';

  @override
  String get statsReadingNone => '没有在读';

  @override
  String get statsReadByYearTitle => '年度阅读的图书';

  @override
  String get statsCollectionsTitle => '收藏';

  @override
  String get statsLastAddedTitle => '上次添加';

  @override
  String get statsDailyReadingTitle => '每日阅读';

  @override
  String get statsAvgPagesTitle => '平均页数';

  @override
  String get statsAvgPagesSub => '每本书的页数';

  @override
  String get statsOptPagesTitle => '总页数';

  @override
  String get statsOptPagesSub => '已读总页数';

  @override
  String get statsOptStreakTitle => 'Streak';

  @override
  String get statsOptStreakSub => '连续几天在读书';

  @override
  String get statsOptGoalTitle => '阅读目标';

  @override
  String get statsOptGoalSub => '图书、书架或收藏';

  @override
  String get statsOptStatusTitle => '在读状态';

  @override
  String get statsOptStatusSub => '按状态分类的图书';

  @override
  String get statsOptCurrentTitle => '当前图书';

  @override
  String get statsOptCurrentSub => '当前阅读进度';

  @override
  String get statsOptAddedTimeTitle => '已添加图书';

  @override
  String get statsOptAddedTimeSub => 'Acquisitions timeline';

  @override
  String get statsOptCategoriesTitle => '类别';

  @override
  String get statsOptCategoriesSub => '按类型分布';

  @override
  String get statsOptYearsTitle => '出版年';

  @override
  String get statsOptYearsSub => '历史直方图';

  @override
  String get statsOptReadYearTitle => '按年份阅读';

  @override
  String get statsOptReadYearSub => '年度阅读图表';

  @override
  String get statsOptCollectionsTitle => '收藏';

  @override
  String get statsOptCollectionsSub => '每个收藏的书籍';

  @override
  String get statsOptLastAddedTitle => '上次添加';

  @override
  String get statsOptLastAddedSub => 'Recent arrivals';

  @override
  String get statsOptAvgPagesTitle => '平均长度';

  @override
  String get statsOptAvgPagesSub => '每本书的平均页数';

  @override
  String get statsOptReadListTitle => '阅读清单';

  @override
  String get statsOptReadListSub => '一段时间内读的书';

  @override
  String get statsOptAvgCompletionTitle => '完成时间';

  @override
  String get statsOptAvgCompletionSub => '平均读完一本书的时间';

  @override
  String get statsOptDailyReadingTitle => '每日阅读';

  @override
  String get statsOptDailyReadingSub => '每天阅读的页数';

  @override
  String statsAvgCompletionValue(int days) {
    return '$days 天';
  }

  @override
  String get statsPeriodThisMonth => '本月阅读';

  @override
  String get statsPeriodLast3Months => '最近3个月';

  @override
  String get statsPeriodThisYear => '今年阅读';

  @override
  String get statsPeriodLast3Years => '过去3年';

  @override
  String get tabMore => '更多';

  @override
  String get sortTitle => '排序';

  @override
  String get openSettings => '打开设置';

  @override
  String get permissionRequired => '需要权限';

  @override
  String get paginationMarkersAndIndices => '章节与标记';

  @override
  String get paginationSaveProgress => '保存进度';

  @override
  String get paginationAllPagesAssigned => '所有页面都已经被分配了。';

  @override
  String get paginationChooseColor => '选择颜色';

  @override
  String paginationSegmentRequired(Object index) {
    return '字段 $index: 所有页面字段都是必填的。';
  }

  @override
  String paginationSegmentStartGreater(Object index) {
    return '字段 $index: 开始不能大于结束。';
  }

  @override
  String paginationSegmentExceedsTotal(int index, int total) {
    return '字段 $index: 数值超过总页数 ($total).';
  }

  @override
  String paginationSegmentOverlap(String index1, String index2) {
    return '字段 $index1 与 $index2 重叠';
  }

  @override
  String get paginationAdvancedConfig => '高级配置';

  @override
  String get paginationBlocksSegments => '块 / 段';

  @override
  String get paginationNoSegmentsDefined => '没有定义字段。默认使用 1-N。';

  @override
  String get paginationAddBlock => '添加块';

  @override
  String get paginationAllPagesAssignedNote => '注意：你已经分配了所有可用的页面。';

  @override
  String paginationPagesRemainingWarning(int count) {
    return '警告: 还有$count 也未分配。';
  }

  @override
  String get paginationPhysicalTotalNote => '注意：总页数指的是书的实际页数（总纸张数）。';

  @override
  String get paginationCorrectErrors => '请纠正以下错误：';

  @override
  String get paginationMarkersLabels => '标记 / 标签';

  @override
  String get paginationMarkerDefaultName => '标记';

  @override
  String get paginationSegmentsDefaultName => '块';

  @override
  String get paginationAddMarker => '添加标记';

  @override
  String get paginationLabelOptional => '标签（可选）';

  @override
  String get paginationType => '类型：';

  @override
  String get paginationArabic => '阿拉伯语';

  @override
  String get paginationRoman => 'Roman';

  @override
  String get paginationOffset => 'Offset';

  @override
  String get paginationMarkerLabel => '标记标签';

  @override
  String get paginationVisualPage => '可视页面';

  @override
  String get paginationVisualPageHint => '例如，xiv 或 501';

  @override
  String paginationPhysicalLabel(Object page) {
    return 'Physical: $page';
  }

  @override
  String get paginationAdjustsAutomatically => '自动调整';

  @override
  String get paginationVisualMode => '可视模式';

  @override
  String get paginationRestartFromZero => '在可视模式下从0重新开始编号';

  @override
  String paginationEquivalentPhysical(int start, int end) {
    return 'Equivalent to physical: $start - $end';
  }

  @override
  String paginationSectionLabel(int index) {
    return '部分 $index';
  }

  @override
  String paginationProgress(String current, String total) {
    return '$current / $total';
  }

  @override
  String get searchModeBasic => '基础';

  @override
  String get searchModeAdvanced => '高级';

  @override
  String get searchModeBoolean => '布尔';

  @override
  String get searchAddCondition => 'Add condition';

  @override
  String get searchPreview => '预览';

  @override
  String get searchFieldTitle => '书名';

  @override
  String get searchFieldAuthor => '作者';

  @override
  String get searchFieldPublisher => '出版社';

  @override
  String get searchFieldIsbn => 'ISBN';

  @override
  String get searchFieldLanguage => '语言';

  @override
  String get searchFieldOriginalTitle => '原始名称';

  @override
  String get searchFieldOriginalLanguage => '原始语言';

  @override
  String get searchFieldYear => '年';

  @override
  String get searchFieldPages => '页';

  @override
  String get searchFieldStatus => '状态';

  @override
  String get searchFieldCategory => '类别';

  @override
  String get searchFieldImprint => '出版品牌';

  @override
  String get searchFieldCollection => '收藏';

  @override
  String get searchFieldNoCover => '无封面';

  @override
  String get searchFieldNotes => '笔记';

  @override
  String get searchFieldHasNotes => '有笔记';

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
  String get settingsAutoPruneTagsTitle => 'Clean orphan categories';

  @override
  String get settingsAutoPruneTagsSub =>
      'Automatically delete categories that are not used by any book';

  @override
  String get settingsExcludedPruneTagsTitle => 'Excluded categories';

  @override
  String settingsExcludedPruneTagsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories protected',
      one: '1 category protected',
      zero: 'No categories excluded',
    );
    return '$_temp0';
  }

  @override
  String get settingsPruneWarningTitle => 'Orphan categories detected';

  @override
  String get settingsPruneWarningContent =>
      'Activating this option will delete the following categories because they are not used by any book. Do you want to continue?';

  @override
  String get settingsAutomationTitle => 'Automation';

  @override
  String get removeFromCollection => 'Remove from collection';

  @override
  String get removeFromImprint => 'Remove from imprint';

  @override
  String get removeFromCategory => 'Remove from category';

  @override
  String get workEditionsEmpty => 'Could not load additional editions.';

  @override
  String get workEditionsUseGeneral => 'Use general metadata';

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
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get bulkActionEdit => 'Bulk edit';

  @override
  String get bulkActionDuplicate => 'Duplicate';

  @override
  String get bulkActionDelete => 'Delete';

  @override
  String get bulkDeleteTitle => 'Delete books';

  @override
  String bulkDeleteConfirm(int count) {
    return 'Delete $count selected books? This action cannot be undone.';
  }

  @override
  String bulkEditTitle(int count) {
    return 'Edit $count books';
  }

  @override
  String bulkEditSaveSuccess(int count) {
    return 'Updated $count books';
  }

  @override
  String bulkDuplicateSuccess(int count) {
    return 'Duplicated $count books';
  }

  @override
  String bulkDeleteSuccess(int count) {
    return 'Deleted $count books';
  }

  @override
  String get padlockLockedHint => 'Field locked (no changes)';

  @override
  String get padlockUnlockedHint => 'Field unlocked (will apply to all)';

  @override
  String get bulkNotesMode => 'Notes mode';

  @override
  String get bulkNotesModeOverwrite => 'Overwrite existing note';

  @override
  String get bulkNotesModeAppend => 'Append to existing note';

  @override
  String get bulkEditNoFieldsUnlocked =>
      'Unlock at least one field to apply changes';

  @override
  String get authorMultiHelpTitle => 'Multiple authors';

  @override
  String get authorMultiHelpContent =>
      'You can specify multiple authors separated by a semicolon (;), slash (/), or comma (,). Autocomplete will suggest individual names for each author.';

  @override
  String get translatorMultiHelpTitle => 'Multiple translators';

  @override
  String get translatorMultiHelpContent =>
      'You can specify multiple translators separated by a semicolon (;), slash (/), or comma (,). Autocomplete will suggest individual names for each translator.';

  @override
  String get narratorMultiHelpTitle => 'Multiple narrators';

  @override
  String get narratorMultiHelpContent =>
      'You can specify multiple narrators separated by a semicolon (;), slash (/), or comma (,). Autocomplete will suggest individual names for each narrator.';

  @override
  String get padlockResetTitle => 'Lock field?';

  @override
  String get padlockResetContent =>
      'Changes made to this field will be lost. Do you want to continue?';

  @override
  String get storageDbMoveSuccess =>
      'Database moved successfully. Restarting app...';

  @override
  String get storageDbErrorNotWritable =>
      'The selected folder is not writable. Try a different location.';

  @override
  String get storageDbErrorNeedsAllFiles =>
      'The selected folder is not writable. On Android 11+, enable \"All files access\" in Storage settings to use external folders.';

  @override
  String get storageDbErrorSameFolder =>
      'The database is already in the selected folder.';

  @override
  String get storageDbErrorSourceMissing =>
      'The current database file could not be found.';

  @override
  String get storageDbErrorCloseFailed =>
      'The database could not be closed safely. Nothing was moved; please try again.';

  @override
  String get storageDbErrorCopyFailed =>
      'Copying the database failed. Your data was not changed. Restarting app...';

  @override
  String storageCoversMoved(int count) {
    return 'Covers moved: $count';
  }

  @override
  String get dbMissingTitle => 'Library not found';

  @override
  String dbMissingBody(String path) {
    return 'The library database was not found in the custom folder:\n$path\n\nIf it is on removable storage, reconnect it and retry. You can also switch back to the default location, which opens the library stored there or starts an empty one.';
  }

  @override
  String get dbMissingUseDefault => 'Use default location';

  @override
  String get bookFormFinishDateRequired =>
      'Finish date is required when marked as Read';

  @override
  String get ownershipEventDeleteConfirm => 'Delete this ownership entry?';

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
  String get settingsLanguageChinese => '简体中文';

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
