import 'package:drift/drift.dart' hide Column;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/tips/tip_tour.dart';
import '../../models/tips.dart';
import '../../services/database.dart';
import '../../controllers/database_provider.dart';
import '../../controllers/book_form_controller.dart';
import '../../models/book_search_result.dart';
import '../../l10n/l10n_extension.dart';
import 'cover_picker_sheet.dart';
import 'widgets/main_tab.dart';
import 'widgets/details_tab.dart';
import 'package:openshelf/utils/pagination_helper.dart';
import '../../utils/media_progress.dart';
import '../../widgets/loading_overlay.dart';

/// Form for adding a new book or editing an existing one.
/// Supports prefilling from external search results and handling M:M relationships.
class BookFormView extends ConsumerStatefulWidget {
  final Book? existingBook;
  final BookSearchResult? prefill;
  const BookFormView({super.key, this.existingBook, this.prefill});

  @override
  ConsumerState<BookFormView> createState() => _BookFormViewState();
}

class _BookFormViewState extends ConsumerState<BookFormView>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TabController _tabController;

  // Controllers
  late final TextEditingController _titleCtrl;
  late final TextEditingController _subtitleCtrl;
  late final TextEditingController _originalTitleCtrl;
  late final TextEditingController _originalLanguageCtrl;
  late final TextEditingController _authorCtrl;
  late final TextEditingController _isbnCtrl;
  late final TextEditingController _languageCtrl;
  late final TextEditingController _translatorCtrl;
  late final TextEditingController _publisherCtrl;
  late final TextEditingController _totalPagesCtrl;
  late final TextEditingController _currentPageCtrl;
  late final TextEditingController _notesCtrl;
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _publishYearCtrl;
  late final TextEditingController _copiesCtrl;
  late final TextEditingController _personNameCtrl;
  late final TextEditingController _narratorCtrl;
  late final TextEditingController _platformCtrl;
  late final TextEditingController _durationCtrl;
  late final TextEditingController _audioPositionCtrl;
  late final TextEditingController _audioPublisherCtrl;
  late final TextEditingController _audioIdentifierCtrl;
  MediaType _mediaType = MediaType.reading;
  PaginationConfig? _audioPaginationConfig;

  ReadingStatus _status = ReadingStatus.wantToRead;
  OwnershipStatus? _ownershipStatus;
  BookFormat? _format;
  double? _rating;
  bool _isSaving = false;
  bool _isProcessingImage = false;
  String? _processingMessage;
  String? _coverPath;
  DateTime? _startedAt;
  DateTime? _finishedAt;
  String? _finishedAtError;
  bool _isTranslation = false;
  List<Tag> _selectedTags = [];        
  List<(Tag, int?)> _selectedCollections = [];
  Tag? _selectedImprint;
  PaginationConfig? _paginationConfig;
  Map<int, int>? _segmentProgress;
  bool _isInitializing = true;
  final _mediaKey = GlobalKey();
  final _paginationKey = GlobalKey();
  final _detailsTabKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    final b = widget.existingBook;
    final pre = widget.prefill;
    
    _titleCtrl = TextEditingController(text: b?.title ?? pre?.title ?? '');
    _subtitleCtrl = TextEditingController(text: b?.subtitle ?? pre?.subtitle ?? '');
    _originalTitleCtrl = TextEditingController(text: b?.originalTitle ?? pre?.originalTitle ?? '');
    _originalLanguageCtrl = TextEditingController(text: b?.originalLanguage ?? pre?.originalLanguage ?? '');
    _authorCtrl = TextEditingController(text: b?.author ?? pre?.authors.join(', ') ?? '');
    _isbnCtrl = TextEditingController(text: b?.isbn ?? pre?.isbn ?? '');
    _languageCtrl = TextEditingController(text: b?.language ?? pre?.language ?? '');
    _translatorCtrl = TextEditingController(text: b?.translator ?? pre?.translator ?? '');
    _publisherCtrl = TextEditingController(
        text: b?.publisher ?? pre?.publisher ?? '');
    _totalPagesCtrl = TextEditingController(
        text: b?.totalPages?.toString() ?? pre?.pageCount?.toString() ?? '');
    _currentPageCtrl = TextEditingController(text: '0');
    _notesCtrl = TextEditingController(text: b?.notes ?? '');
    _descriptionCtrl = TextEditingController(text: b?.description ?? pre?.description ?? '');
    _publishYearCtrl = TextEditingController(
        text: b?.publishYear?.toString() ?? pre?.publishYear?.toString() ?? '');
    _copiesCtrl = TextEditingController(text: b?.copies.toString() ?? '1');
    _personNameCtrl = TextEditingController(text: '');
    _narratorCtrl = TextEditingController();
    _platformCtrl = TextEditingController();
    _durationCtrl = TextEditingController();
    _audioPositionCtrl = TextEditingController();
    _audioPublisherCtrl = TextEditingController();
    _audioIdentifierCtrl = TextEditingController();
    _mediaType = b?.mediaType ?? MediaType.reading;
        
    if (b != null) {
      _status = b.status;
      _ownershipStatus = b.ownershipStatus;
      _format = b.bookFormat;
      _rating = b.rating;
      _coverPath = b.coverPath;
      _startedAt = b.startedAt;
      _finishedAt = b.finishedAt;
      _paginationConfig = b.paginationConfig;
      _isTranslation = b.translator != null || b.originalTitle != null || b.originalLanguage != null;
      
      final useVisual = _paginationConfig?.useVisualMode ?? false;
      if (useVisual) {
        _currentPageCtrl.text = PaginationHelper.getVisualPage(b.currentPage ?? 0, _paginationConfig);
      } else {
        _currentPageCtrl.text = b.currentPage?.toString() ?? '0';
      }
      
      _loadInitialData(b.id);
    } else if (pre != null) {
      _format = pre.format;
      _isTranslation = (pre.translator != null && pre.translator!.isNotEmpty) ||
          (pre.originalTitle != null && pre.originalTitle!.isNotEmpty) ||
          (pre.originalLanguage != null && pre.originalLanguage!.isNotEmpty);
      if (pre.coverUrl != null) {
        _prefillCoverFromUrl(pre.coverUrl!);
      }
    }
    
    _currentPageCtrl.addListener(_updateStatusFromPages);
    _totalPagesCtrl.addListener(_updateStatusFromPages);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isInitializing = false;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleCtrl.dispose();
    _subtitleCtrl.dispose();
    _originalTitleCtrl.dispose();
    _originalLanguageCtrl.dispose();
    _authorCtrl.dispose();
    _isbnCtrl.dispose();
    _languageCtrl.dispose();
    _translatorCtrl.dispose();
    _publisherCtrl.dispose();
    _totalPagesCtrl.dispose();
    _currentPageCtrl.dispose();
    _notesCtrl.dispose();
    _descriptionCtrl.dispose();
    _publishYearCtrl.dispose();
    _currentPageCtrl.removeListener(_updateStatusFromPages);
    _totalPagesCtrl.removeListener(_updateStatusFromPages);
    _copiesCtrl.dispose();
    _personNameCtrl.dispose();
    _narratorCtrl.dispose();
    _platformCtrl.dispose();
    _durationCtrl.dispose();
    _audioPositionCtrl.dispose();
    _audioPublisherCtrl.dispose();
    _audioIdentifierCtrl.dispose();
    super.dispose();
  }

  DateTime? _defaultFinishDate() {
    if (_startedAt != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final startDay = DateTime(_startedAt!.year, _startedAt!.month, _startedAt!.day);
      if (startDay.isBefore(today)) {
        return null;
      }
    }
    return DateTime.now();
  }

  void _onStatusChanged(ReadingStatus s) {
    setState(() {
      final oldStatus = _status;
      _status = s;
      if (s == ReadingStatus.read) {
        _finishedAt ??= _defaultFinishDate();
      } else if (s == ReadingStatus.reading || s == ReadingStatus.wantToRead) {
        _finishedAt = null;
        _finishedAtError = null;
      }

      if (s == ReadingStatus.reading && oldStatus == ReadingStatus.wantToRead) {
        _startedAt ??= DateTime.now();
      }
    });
    final total = int.tryParse(_totalPagesCtrl.text);
    final useVisual = _paginationConfig?.useVisualMode ?? false;

    switch (s) {
      case ReadingStatus.wantToRead:
        _currentPageCtrl.text = '0';
        break;
      case ReadingStatus.reading:
        if (_currentPageCtrl.text == '0') {
           _currentPageCtrl.text = useVisual ? PaginationHelper.getVisualPage(1, _paginationConfig) : '1';
        }
        break;
      case ReadingStatus.read:
        if (total != null) {
           _currentPageCtrl.text = useVisual ? PaginationHelper.getVisualPage(total, _paginationConfig) : total.toString();
        }
        break;
      case ReadingStatus.abandoned:
      case ReadingStatus.paused:
        break;
    }
  }

  Future<void> _prefillCoverFromUrl(String url) async {
    final l10n = context.l10n;
    final saved = await ref.read(bookFormControllerProvider).downloadCover(
      url,
      cropTitle: l10n.cropCoverTitle,
      doneTitle: l10n.done,
      cancelTitle: l10n.cancel,
    );
    if (saved != null && mounted) {
      setState(() => _coverPath = saved);
    }
  }

  void _handleImageStatus(String? status) {
    if (!mounted) return;
    setState(() {
      if (status == null) {
        _isProcessingImage = false;
        _processingMessage = null;
      } else {
        _isProcessingImage = true;
        final l10n = context.l10n;
        _processingMessage = switch (status) {
          'preparing' => l10n.imagePreparing,
          'optimizing' => l10n.imageOptimizing,
          'processing' => l10n.imageProcessing,
          _ => l10n.imageProcessing,
        };
      }
    });
  }

  Future<void> _pickCover() async {
    if (_isProcessingImage) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    
    try {
      final saved = await ref.read(bookFormControllerProvider).pickCoverFromGallery(
        cropTitle: l10n.cropCoverTitle,
        doneTitle: l10n.done,
        cancelTitle: l10n.cancel,
        onStatusChanged: _handleImageStatus,
      );
      if (mounted && saved != null) {
        setState(() => _coverPath = saved);
      }
    } catch (e) {
      if (mounted) {
        _handleImageStatus(null);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.imageProcessError)),
        );
      }
    }
  }

  Future<void> _takePhoto() async {
    if (_isProcessingImage) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final saved = await ref.read(bookFormControllerProvider).takePhoto(
        cropTitle: l10n.cropCoverTitle,
        doneTitle: l10n.done,
        cancelTitle: l10n.cancel,
        onStatusChanged: _handleImageStatus,
      );
      if (mounted && saved != null) {
        setState(() => _coverPath = saved);
      }
    } catch (e) {
      if (mounted) {
        _handleImageStatus(null);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.imageProcessError)),
        );
      }
    }
  }

  Future<void> _pickCoverFromUrl() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final ctrl = TextEditingController();
    final url = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.coverUrlDialogTitle),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            hintText: l10n.coverUrlHint,
            border: const OutlineInputBorder(),
          ),
          onSubmitted: (v) => Navigator.pop(ctx, v.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(l10n.download),
          ),
        ],
      ),
    );
    if (url == null || url.isEmpty) return;
    if (!mounted) return;
    
    _handleImageStatus('processing');
    try {
      final saved = await ref.read(bookFormControllerProvider).downloadCover(
        url,
        cropTitle: l10n.cropCoverTitle,
        doneTitle: l10n.done,
        cancelTitle: l10n.cancel,
        onStatusChanged: _handleImageStatus,
      );
      if (!mounted) return;
      _handleImageStatus(null);
      if (saved != null) setState(() => _coverPath = saved);
      
      if (saved == null) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.coverDownloadError)),
        );
      }
    } catch (e) {
      if (!mounted) return;
      _handleImageStatus(null);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.imageProcessError)),
      );
    }
  }

  Future<void> _searchCovers() async {
    if (!mounted) return;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CoverPickerSheet(
        isbn: _isbnCtrl.text.trim().isEmpty ? null : _isbnCtrl.text.trim(),
        title: _titleCtrl.text.trim().isEmpty ? null : _titleCtrl.text.trim(),
        author: _authorCtrl.text.trim().isEmpty ? null : _authorCtrl.text.trim(),
        publisher: _publisherCtrl.text.trim().isEmpty
            ? null
            : _publisherCtrl.text.trim(),
        onCoverSelected: (path) => setState(() => _coverPath = path),
      ),
    );
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    if (!_formKey.currentState!.validate()) {
      _tabController.animateTo(0);
      return;
    }

    if (_status == ReadingStatus.read && _finishedAt == null) {
      setState(() {
        _finishedAtError = l10n.bookFormFinishDateRequired;
      });
      _tabController.animateTo(1);
      return;
    }

    final db = ref.read(databaseProvider);
    final isbn = _isbnCtrl.text.trim();

    if (widget.existingBook == null && isbn.isNotEmpty) {
      final existing = await db.bookDao.getBookByIsbn(isbn);
      if (existing != null && mounted) {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.bookDuplicateTitle),
            content: Text(l10n.bookDuplicateContent(isbn)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.addBook)),
            ],
          ),
        );
        if (confirmed != true) return;
      }
    }
    if (!mounted) return;

    setState(() => _isSaving = true);

    try {
      final rawPageText = _currentPageCtrl.text.trim();
      final total = int.tryParse(_totalPagesCtrl.text) ?? 0;
      int newPage = 0;
      if (_paginationConfig?.useVisualMode == true) {
        newPage = PaginationHelper.getPhysicalFromVisual(rawPageText, _paginationConfig!);
      } else {
        newPage = int.tryParse(rawPageText) ?? 0;
      }

      final List<int> tagIds = [];
      for (final tag in _selectedTags) {
        if (tag.id < 0) {
          tagIds.add(await db.tagDao.insertTag(TagsCompanion.insert(
            name: tag.name,
            type: const Value(TagType.tag),
          )));
        } else {
          tagIds.add(tag.id);
        }
      }

      final List<(int, int?)> collections = [];
      for (final col in _selectedCollections) {
        int tagId = col.$1.id;
        if (tagId < 0) {
          tagId = await db.tagDao.getOrCreateCollection(col.$1.name);
        }
        collections.add((tagId, col.$2));
      }

      await ref.read(bookFormControllerProvider).saveBook(
        existingBook: widget.existingBook,
        title: _titleCtrl.text.trim(),
        subtitle: _subtitleCtrl.text.trim().isEmpty ? null : _subtitleCtrl.text.trim(),
        author: _authorCtrl.text.trim(),
        isbn: _isbnCtrl.text.trim().isEmpty ? null : _isbnCtrl.text.trim(),
        language: _languageCtrl.text.trim().isEmpty ? null : _languageCtrl.text.trim(),
        publisher: _publisherCtrl.text.trim().isEmpty ? null : _publisherCtrl.text.trim(),
        totalPages: total,
        currentPage: newPage,
        status: _status,
        ownershipStatus: _ownershipStatus,
        format: _format,
        rating: _rating,
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        description: _descriptionCtrl.text.trim().isEmpty ? null : _descriptionCtrl.text.trim(),
        coverUrl: widget.prefill?.coverUrl ?? widget.existingBook?.coverUrl,
        coverPath: _coverPath,
        collectionId: collections.firstOrNull?.$1,
        collectionName: _selectedCollections.firstOrNull?.$1.name,
        collectionNumber: collections.firstOrNull?.$2,
        publishYear: int.tryParse(_publishYearCtrl.text),
        translator: _translatorCtrl.text.trim().isEmpty ? null : _translatorCtrl.text.trim(),
        originalTitle: _originalTitleCtrl.text.trim().isEmpty ? null : _originalTitleCtrl.text.trim(),
        originalLanguage: _originalLanguageCtrl.text.trim().isEmpty ? null : _originalLanguageCtrl.text.trim(),
        copies: int.tryParse(_copiesCtrl.text) ?? 1,
        paginationConfig: _paginationConfig,
        segmentProgress: _segmentProgress,
        startedAt: _startedAt,
        finishedAt: _finishedAt,
        imprintId: _selectedImprint?.id,
        tagIds: tagIds,
        collections: collections,
        personName: _personNameCtrl.text.trim().isNotEmpty ? _personNameCtrl.text.trim() : null,
        unknownAuthorLabel: l10n.unknownAuthor,
        // Internal link to the Open Library edition; never shown in the UI.
        openLibraryEditionKey: BookFormController.resolveEditionKey(
          key: widget.existingBook?.openLibraryEditionKey ?? widget.prefill?.openLibraryEditionKey,
          originalIsbn: widget.existingBook != null ? widget.existingBook!.isbn : widget.prefill?.isbn,
          newIsbn: _isbnCtrl.text.trim(),
          originalMediaType: widget.existingBook?.mediaType ?? (widget.prefill != null ? MediaType.reading : null),
          newMediaType: _mediaType,
        ),
        mediaType: _mediaType,
        narrator: _narratorCtrl.text.trim().isEmpty ? null : _narratorCtrl.text.trim(),
        platform: _platformCtrl.text.trim().isEmpty ? null : _platformCtrl.text.trim(),
        audioDurationSeconds: parseDuration(_durationCtrl.text),
        audioPositionSeconds: _mediaType != MediaType.reading ? (parseDuration(_audioPositionCtrl.text) ?? 0) : null,
        audioPublisher: _audioPublisherCtrl.text.trim().isEmpty ? null : _audioPublisherCtrl.text.trim(),
        audioIdentifier: _audioIdentifierCtrl.text.trim().isEmpty ? null : _audioIdentifierCtrl.text.trim(),
        audioPaginationConfig: _audioPaginationConfig,
      );

      if (mounted) {
        navigator.pop();
      }
    } catch (e) {
      debugPrint('Error saving book: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.errorGeneric(e.toString()))),
        );
      }
    }
  }

  Future<void> _loadInitialData(int bookId) async {
    final db = ref.read(databaseProvider);
    final audio = await db.audiobookInfoDao.getForBook(bookId);
    final audioHistory = await db.readHistoryDao.getHistoryForBook(bookId);
    if (audio != null) {
      _narratorCtrl.text = audio.narrator ?? '';
      _platformCtrl.text = audio.platform ?? '';
      _audioPublisherCtrl.text = audio.publisher ?? '';
      _audioIdentifierCtrl.text = audio.identifier ?? '';
      _audioPaginationConfig = audio.paginationConfig;
      if (audio.durationSeconds != null) _durationCtrl.text = formatDuration(audio.durationSeconds!);
    }
    final audioProgress = MediaProgress.audio(widget.existingBook!, audioHistory, audio);
    final activeAudio = audioHistory
        .where((h) => h.finishedAt == null)
        .map((h) => h.audioProgress)
        .lastOrNull;
    final position = audioProgress?.current ?? activeAudio ?? 0;
    if (position > 0) _audioPositionCtrl.text = formatDuration(position);
    final tags = await db.tagDao.watchTagsForBook(bookId).first;
    final imprint = await db.tagDao.watchImprintForBook(bookId).first;
    final collections = await db.tagDao.watchCollectionsForBook(bookId).first;
    final history = await db.readHistoryDao.watchHistoryForBook(bookId).first;
    final completedReads = history.where((h) => h.finishedAt != null).length;
    final activeSessionNum = PaginationHelper.getActiveSessionNumber(widget.existingBook!.status, completedReads);
    final activeSession = history.firstWhereOrNull((h) => h.readNumber == activeSessionNum);
    
    if (!mounted) return;
    setState(() {
      _selectedTags = tags;
      _selectedImprint = imprint;
      _selectedCollections = collections;
      _segmentProgress = activeSession?.segmentProgress;
    });
  }

  void _updateStatusFromPages() {
    if (_isInitializing) return;
    final rawPageText = _currentPageCtrl.text.trim();
    final total = int.tryParse(_totalPagesCtrl.text);
    if (rawPageText.isEmpty || total == null || total == 0) return;

    int current = 0;
    if (_paginationConfig?.useVisualMode == true) {
       current = PaginationHelper.getPhysicalFromVisual(rawPageText, _paginationConfig!);
    } else {
       current = int.tryParse(rawPageText) ?? 0;
    }

    if (_status == ReadingStatus.abandoned || _status == ReadingStatus.paused) return;

    ReadingStatus newStatus = _status;
    if (current >= total) {
      if (_status != ReadingStatus.read) {
        newStatus = ReadingStatus.read;
        if (current > total) {
          _currentPageCtrl.text = total.toString();
          _currentPageCtrl.selection = TextSelection.fromPosition(TextPosition(offset: _currentPageCtrl.text.length));
        }
      }
    } else if (current < total) {
      if (_status == ReadingStatus.read) {
        newStatus = ReadingStatus.reading;
      } else if (current == 0) {
        newStatus = ReadingStatus.wantToRead;
      } else {
        newStatus = ReadingStatus.reading;
      }
    }

    if (newStatus != _status) {
      setState(() {
        final oldStatus = _status;
        _status = newStatus;
        if (newStatus == ReadingStatus.read) {
          _finishedAt ??= _defaultFinishDate();
        } else if (newStatus == ReadingStatus.reading || newStatus == ReadingStatus.wantToRead) {
          _finishedAt = null;
          _finishedAtError = null;
        }
        if (newStatus == ReadingStatus.reading && oldStatus == ReadingStatus.wantToRead) {
          _startedAt ??= DateTime.now();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TipTourHost(
      screen: TipScreen.bookForm,
      active: _tabController.index == 0,
      targets: {
        TipId.formMedia: _mediaKey,
        TipId.formPagination: _paginationKey,
        TipId.formImprints: _detailsTabKey,
      },
      child: LoadingOverlay(
      isLoading: _isProcessingImage,
      message: _processingMessage,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.existingBook != null ? context.l10n.bookFormEditTitle : context.l10n.bookFormNewTitle),
          toolbarHeight: 56,
          actions: [
            TextButton(
              onPressed: _isSaving ? null : _save,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 150),
                child: _isSaving
                    ? const SizedBox(
                        key: ValueKey('saving'),
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        context.l10n.save,
                        key: const ValueKey('save_text'),
                      ),
              ),
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              Tab(icon: const Icon(Icons.menu_book_outlined), text: context.l10n.tabMain),
              Tab(key: _detailsTabKey, icon: const Icon(Icons.label_outline), text: context.l10n.tabDetails),
            ],
          ),
        ),
        body: Form(
          key: _formKey,
          child: TabBarView(
            controller: _tabController,
            children: [
              MainTab(
                mediaKey: _mediaKey,
                paginationKey: _paginationKey,
                titleCtrl: _titleCtrl,
                subtitleCtrl: _subtitleCtrl,
                authorCtrl: _authorCtrl,
                descriptionCtrl: _descriptionCtrl,
                publisherCtrl: _publisherCtrl,
                totalPagesCtrl: _totalPagesCtrl,
                currentPageCtrl: _currentPageCtrl,
                status: _status,
                format: _format,
                rating: _rating,
                coverPath: _coverPath,
                onStatusChanged: _onStatusChanged,
                onFormatChanged: (f) => setState(() => _format = f),
                onRatingChanged: (r) => setState(() => _rating = r),
                onPickCover: _pickCover,
                onTakePhoto: _takePhoto,
                selectedTags: _selectedTags,
                onTagsChanged: (list) => setState(() => _selectedTags = list),
                onPickCoverFromUrl: _pickCoverFromUrl,
                onSearchCovers: _searchCovers,
                paginationConfig: _paginationConfig,
                initialSegmentProgress: _segmentProgress,
                mediaType: _mediaType,
                onMediaTypeChanged: (t) => setState(() => _mediaType = t),
                narratorCtrl: _narratorCtrl,
                platformCtrl: _platformCtrl,
                durationCtrl: _durationCtrl,
                audioPositionCtrl: _audioPositionCtrl,
                audioPublisherCtrl: _audioPublisherCtrl,
                audioIdentifierCtrl: _audioIdentifierCtrl,
                audioPaginationConfig: _audioPaginationConfig,
                onAudioPaginationChanged: (cfg) => setState(() => _audioPaginationConfig = cfg),
                onPaginationConfigChanged: (PaginationConfig cfg, Map<int, int>? segProgress) {
                  setState(() {
                    _paginationConfig = cfg;
                    if (segProgress != null) {
                      _segmentProgress = segProgress;
                      final sumProgress = segProgress.values.fold(0, (a, b) => a + b);
                      final useVisual = cfg.useVisualMode;
                      _currentPageCtrl.text = useVisual
                          ? PaginationHelper.getVisualPage(sumProgress, cfg)
                          : sumProgress.toString();
                    }
                  });
                  final newTotal = PaginationHelper.calculateTotalPhysicalPages(cfg);
                  if (newTotal > 0) _totalPagesCtrl.text = newTotal.toString();
                },
              ),
              DetailsTab(
                notesCtrl: _notesCtrl,
                isbnCtrl: _isbnCtrl,
                languageCtrl: _languageCtrl,
                publishYearCtrl: _publishYearCtrl,
                translatorCtrl: _translatorCtrl,
                originalTitleCtrl: _originalTitleCtrl,
                originalLanguageCtrl: _originalLanguageCtrl,
                isTranslation: _isTranslation,
                onIsTranslationChanged: (v) => setState(() => _isTranslation = v),
                ownershipStatus: _ownershipStatus,
                onOwnershipStatusChanged: (s) => setState(() => _ownershipStatus = s),
                personNameCtrl: _personNameCtrl,
                selectedCollections: _selectedCollections,
                selectedImprint: _selectedImprint,
                startedAt: _startedAt,
                finishedAt: _finishedAt,
                finishedAtError: _finishedAtError,
                onStartedAtChanged: (d) => setState(() => _startedAt = d),
                onFinishedAtChanged: (d) => setState(() {
                  _finishedAt = d;
                  if (d != null) _finishedAtError = null;
                }),
                onCollectionsChanged: (list) => setState(() => _selectedCollections = list),
                onImprintChanged: (tag) => setState(() => _selectedImprint = tag),
                copiesCtrl: _copiesCtrl,
                showCopies: _mediaType != MediaType.audio,
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
