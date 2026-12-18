import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/database.dart';
import '../../../l10n/l10n_extension.dart';
import '../../../utils/pagination_helper.dart';
import '../../../controllers/read_history_controller.dart';
import '../../../controllers/books_controller.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/status_chip_field.dart';
import '../../../widgets/read_only_field.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/book_rating_bar.dart';
import '../../../models/extensions/reading_status_ext.dart';
import '../../../models/extensions/book_format_ext.dart';
import '../../shelves/shelf_books_view.dart';
import '../../../utils/media_progress.dart';
import '../../../utils/time_map.dart';
import '../../../controllers/audiobook_info_provider.dart';
import '../../../controllers/reading_log_controller.dart';
import '../../../widgets/mixed_progress_bars.dart';

class MainTab extends StatelessWidget {
  final Book book;
  final VoidCallback onTapPages;

  /// Mixed mode: registers listening progress (pages use [onTapPages]).
  final VoidCallback? onTapAudio;
  final Function(int) onTapSection;

  /// Mark the progress block and the sections tile for the book tour.
  final Key? progressKey;
  final Key? sectionsKey;

  const MainTab({
    super.key,
    required this.book,
    required this.onTapPages,
    this.onTapAudio,
    required this.onTapSection,
    this.progressKey,
    this.sectionsKey,
  });

  void _showFullDescription(BuildContext context, String description) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SectionHeader(label: context.l10n.fieldDescription),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.close, size: 20),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Flexible(
                child: SingleChildScrollView(
                  child: Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ReadOnlyField(label: context.l10n.fieldTitle, value: book.title),
        const SizedBox(height: 20),
        if (book.subtitle != null) ...[
          ReadOnlyField(label: context.l10n.fieldSubtitle, value: book.subtitle!),
          const SizedBox(height: 20),
        ],
        ReadOnlyField(label: context.l10n.fieldAuthor, value: book.author),
        const SizedBox(height: 20),
        ReadOnlyField(label: context.l10n.fieldPublisher, value: book.publisher ?? '—'),
        const SizedBox(height: 20),
        
        if (book.description != null && book.description!.isNotEmpty) ...[
          GestureDetector(
            onTap: () => _showFullDescription(context, book.description!),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(label: context.l10n.fieldDescription),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 120),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .outlineVariant
                            .withValues(alpha: 0.5)),
                  ),
                  child: Text(
                    book.description!,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],

        // Categories (Tags) - Moved up
        SectionHeader(label: context.l10n.bookDetailFieldCategories),
        const SizedBox(height: 8),
        Consumer(
          builder: (context, ref, _) {
            final tagsAsync = ref.watch(bookTagsProvider(book.id));
            return tagsAsync.maybeWhen(
              data: (tags) {
                if (tags.isEmpty) {
                  return Text('—', style: Theme.of(context).textTheme.bodyLarge);
                }
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: tags.map((tag) => TagChip(
                    label: tag.name,
                    colorHex: tag.color,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TagBooksView(tag: tag),
                      ),
                    ),
                  )).toList(),
                );
              },
              orElse: () => const Text('—'),
            );
          },
        ),
        const SizedBox(height: 20),

        // Progress Section - Tap to edit
        GestureDetector(
          key: progressKey,
          onTap: onTapPages,
          behavior: HitTestBehavior.opaque,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SectionHeader(label: switch (book.mediaType) {
                    MediaType.audio => context.l10n.audioProgressTitle,
                    MediaType.both => context.l10n.fieldReadingProgress,
                    MediaType.reading => context.l10n.bookDetailFieldPages,
                  }),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.edit_outlined,
                    size: 12,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Consumer(builder: (context, ref, _) {
                final historyAsync = ref.watch(readHistoryProvider(book.id));
                final info = ref.watch(audiobookInfoProvider(book.id)).value;
                final logs = ref.watch(bookLogsProvider(book.id)).value ?? const <ReadingLogData>[];
                if (book.mediaType == MediaType.audio) {
                  // Plain audiobook: one audio bar with its own sections and
                  // markers (same badges), and the same sections tile.
                  final history = historyAsync.value ?? const <ReadHistoryData>[];
                  final audioConfig = info?.paginationConfig;
                  final duration = info?.durationSeconds ?? 0;
                  // Sections fill from their start, so the bar is drawn from
                  // the read's per-section progress (a partial reread keeps
                  // the carried sections in place).
                  final listened = MediaProgress.audio(book, history, info);
                  final activeRead = history.firstWhereOrNull((h) =>
                      h.readNumber ==
                      PaginationHelper.getActiveSessionNumber(
                          book.status, history.where((h) => h.finishedAt != null).length));
                  final ownSections = duration > 0
                      ? audioSegmentsFor(book, duration, audioConfig: audioConfig)
                      : const <PaginationSegment>[];
                  final List<(int, int)>? pureAudioRuns = listened == null
                      ? null
                      : book.status == ReadingStatus.read
                          ? [(0, listened.total)]
                          : activeRead?.audioSegmentProgress == null
                              ? null
                              : mergeRuns(segmentRuns(
                                  [for (final s in ownSections) (s.startPhysical - 1, s.endPhysical)],
                                  activeRead!.audioSegmentProgress));
                  final hasStructure = audioConfig != null &&
                      (audioConfig.segments.length > 1 || audioConfig.markers.isNotEmpty);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: MixedProgressBars(
                          book: book,
                          history: history,
                          text: null,
                          textCaption: '',
                          audio: listened,
                          audioRuns: pureAudioRuns,
                          onTapText: onTapPages,
                          showText: false,
                          audioConfig: audioConfig,
                        ),
                      ),
                      if (hasStructure && duration > 0) ...[
                        const SizedBox(height: 16),
                        _MarkersAndSegmentsTile(
                          key: sectionsKey,
                          book: book,
                          history: history,
                          onTapSection: (_) => onTapPages(),
                          audioDuration: duration,
                          audioConfig: audioConfig,
                        ),
                      ],
                    ],
                  );
                }
                return historyAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const Text('—'),
                  data: (history) {
                    final mixed = book.mediaType == MediaType.both;
                    final totalRead = mixed
                        ? (MediaProgress.text(book, history)?.current ?? 0)
                        : PaginationHelper.getTotalReadPages(book, history);
                    // Mixed mode: each bar paints the runs of its own medium;
                    // the gaps are what the other medium covered.
                    final readNumber = PaginationHelper.getActiveSessionNumber(
                        book.status, history.where((h) => h.finishedAt != null).length);
                    final read = history.firstWhereOrNull((h) => h.readNumber == readNumber);
                    // A partial reread carries the other sections over from
                    // the previous read: they are drawn from the read's own
                    // section progress, the rest from this read's log.
                    final paperSections = book.paginationConfig?.segments ?? const <PaginationSegment>[];
                    final carried = mixed
                        ? carriedSections(read, paperSections, context.l10n.paginationSectionLabel)
                        : const <int>{};
                    final textRuns = mixed
                        ? mergeRuns([
                            ...coveredRuns(
                                logs: logs,
                                readNumber: readNumber,
                                medium: ReadingMedium.text,
                                pointer: carried.isEmpty ? totalRead : 0),
                            ...segmentRuns([for (final s in paperSections) (s.startPhysical - 1, s.endPhysical)],
                                read?.segmentProgress,
                                only: carried),
                          ])
                        : null;
                    final audioProgress = mixed ? MediaProgress.audio(book, history, info) : null;
                    final audioSections = audioProgress == null
                        ? const <PaginationSegment>[]
                        : audioSegmentsFor(book, audioProgress.total);
                    final audioRuns = audioProgress == null
                        ? null
                        : mergeRuns([
                            ...coveredRuns(
                                logs: logs,
                                readNumber: readNumber,
                                medium: ReadingMedium.audio,
                                pointer: carried.isEmpty ? audioProgress.current : 0),
                            if (audioSections.length == paperSections.length)
                              ...segmentRuns([for (final s in audioSections) (s.startPhysical - 1, s.endPhysical)],
                                  read?.audioSegmentProgress,
                                  only: carried),
                          ]);
                    final totalPages = book.totalPages ?? 0;
                    final useVisual = book.paginationConfig?.useVisualMode ?? false;
                    final completedReads = history.where((h) => h.finishedAt != null).length;
                    final activeSessionNum = PaginationHelper.getActiveSessionNumber(book.status, completedReads);
                    final activeSession = history.firstWhereOrNull((h) => h.readNumber == activeSessionNum);

                    final String currentText = useVisual 
                        ? PaginationHelper.getVisualPageForProgress(
                            totalRead,
                            book.paginationConfig,
                            segmentProgress: activeSession?.segmentProgress,
                          )
                        : totalRead.toString();
                        
                    final String totalText = totalPages.toString();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Mixed: both bars stacked, aligned, with shared markers.
                        if (mixed)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: MixedProgressBars(
                              book: book,
                              history: history,
                              text: MediaProgress.text(book, history),
                              audio: audioProgress,
                              textRuns: textRuns,
                              audioRuns: audioRuns,
                              textCaption: '$currentText / $totalText',
                              onTapText: onTapPages,
                              onTapAudio: onTapAudio ?? onTapPages,
                            ),
                          )
                        else if (book.totalPages != null)
                          // Reading books: the same bar and marker badges, one row.
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: MixedProgressBars(
                              book: book,
                              history: history,
                              text: MediaProgress(totalRead, totalPages, ReadingMedium.text),
                              textCaption: '$currentText / $totalText',
                              onTapText: onTapPages,
                              showAudio: false,
                            ),
                          )
                        else
                          Text('—', style: Theme.of(context).textTheme.bodyLarge),

                        if (book.paginationConfig != null &&
                            (book.paginationConfig!.markers.isNotEmpty ||
                                book.paginationConfig!.segments.length > 1)) ...[
                          const SizedBox(height: 16),
                          _MarkersAndSegmentsTile(
                            key: sectionsKey,
                            book: book,
                            history: history,
                            onTapSection: onTapSection,
                            audioDuration: mixed ? info?.durationSeconds : null,
                          ),
                        ],

                      ],
                    );
                  },
                );
              }),
            ],
          ),
        ),

        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: StatusChipField(
                label: context.l10n.bookDetailFieldFormat,
                value: book.bookFormat.label(context),
                icon: book.bookFormat.icon,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: StatusChipField(
                label: context.l10n.sectionReadingStatus,
                value: book.status.label(context),
                icon: book.status.icon,
                color: book.status.color,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StatusBooksView(
                        status: book.status,
                        title: book.status.label(context),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Star Rating
        SectionHeader(label: context.l10n.bookDetailFieldRating),
        const SizedBox(height: 4),
        BookRatingBar(rating: book.rating ?? 0),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _MarkersAndSegmentsTile extends StatefulWidget {

  final Book book;
  final List<ReadHistoryData> history;
  final Function(int) onTapSection;

  /// Mixed books: the audio duration, to list the sections in time too.
  final int? audioDuration;

  /// Plain audiobooks: their own sections and markers, in seconds.
  final PaginationConfig? audioConfig;

  const _MarkersAndSegmentsTile({
    super.key,
    required this.book,
    required this.history,
    required this.onTapSection,
    this.audioDuration,
    this.audioConfig,
  });

  bool get _audioOnly => book.mediaType == MediaType.audio;

  @override
  State<_MarkersAndSegmentsTile> createState() => _MarkersAndSegmentsTileState();
}

class _MarkersAndSegmentsTileState extends State<_MarkersAndSegmentsTile> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // A plain audiobook lists only its own (time) sections and markers.
    final segments = widget._audioOnly ? const <PaginationSegment>[] : (widget.book.paginationConfig?.segments ?? []);
    final markers = widget._audioOnly
        ? (widget.audioConfig?.markers ?? const <PaginationMarker>[])
        : (widget.book.paginationConfig?.markers ?? []);
    final audioSectionCount = widget._audioOnly ? (widget.audioConfig?.segments.length ?? 0) : segments.length;
    final colorScheme = Theme.of(context).colorScheme;

    final pages = <Widget>[];
    // Paper sections, then the same sections in the audio, then markers.
    final duration = widget.audioDuration ?? 0;
    if (segments.length > 1) pages.add(_buildSegmentsPage(context, segments));
    if (audioSectionCount > 1 && duration > 0) pages.add(_buildAudioSectionsPage(context, duration));
    if (markers.isNotEmpty) pages.add(_buildMarkersPage(context, markers));

    if (pages.isEmpty) return const SizedBox.shrink();

    return ExpansionTile(
      title: SectionHeader(
        label: context.l10n.paginationMarkersAndIndices,
        padding: EdgeInsets.zero,
      ),
      tilePadding: EdgeInsets.zero,
      childrenPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      children: [
        SizedBox(
          height: 200, // Fixed height for scrolling content
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (v) => setState(() => _currentPage = v),
                  children: pages,
                ),
              ),
              if (pages.length > 1) ...[
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    pages.length,
                    (index) => Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSegmentsPage(BuildContext context, List<PaginationSegment> segments) {
    final colorScheme = Theme.of(context).colorScheme;
    final history = widget.history;
    final book = widget.book;

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: segments.length,
      separatorBuilder: (_, _) => Divider(
        height: 1,
        color: colorScheme.outlineVariant.withValues(alpha: 0.3),
      ),
      itemBuilder: (context, i) {
        final s = segments[i];
        final completedReads = history.where((h) => h.finishedAt != null).length;
        final sectionLabel = s.label ?? context.l10n.paginationSectionLabel(i + 1);

        final activeSessionForSegment = history.lastWhereOrNull(
            (h) => h.sections == null || h.sections!.contains(sectionLabel));

        final sessionNumToShow = activeSessionForSegment?.readNumber ??
            PaginationHelper.getActiveSessionNumber(book.status, completedReads);

        final Map<int, int> segProgress = activeSessionForSegment?.segmentProgress ?? {};
        final currentInSegment = segProgress[i] ?? 0;
        final segmentTotal = s.endPhysical - s.startPhysical + 1;

        final curVisual = PaginationHelper.getVisualPageInSegment(s.startPhysical + currentInSegment - 1, s);
        final totVisual = PaginationHelper.getVisualPageInSegment(s.endPhysical, s);

        final segmentColor = s.color != null
            ? Color(int.parse('0xFF${s.color}'))
            : colorScheme.primary.withValues(alpha: 0.2);

        return IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: segmentColor,
                  borderRadius: BorderRadius.circular(2),
                ),
                margin: const EdgeInsets.symmetric(vertical: 8),
              ),
              Expanded(
                child: ListTile(
                  onTap: () => widget.onTapSection(i),
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  title: Text(
                    sectionLabel,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text('${context.l10n.statusReading}: $sessionNumToShow',
                      style: const TextStyle(fontSize: 11)),
                  trailing: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$curVisual / $totVisual  ',
                          style: TextStyle(
                            color: colorScheme.outline,
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        TextSpan(
                          text:
                              '${(segmentTotal > 0 ? (currentInSegment / segmentTotal * 100) : 0).toStringAsFixed(0)}%',
                          style: TextStyle(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// The book's sections in the audio: time range and listening progress.
  Widget _buildAudioSectionsPage(BuildContext context, int duration) {
    final colorScheme = Theme.of(context).colorScheme;
    final book = widget.book;
    final sections = audioSegmentsFor(book, duration, audioConfig: widget.audioConfig);
    final completed = widget.history.where((h) => h.finishedAt != null).length;
    final active = PaginationHelper.getActiveSessionNumber(book.status, completed);
    final progress = widget.history.firstWhereOrNull((h) => h.readNumber == active)?.audioSegmentProgress ?? const {};

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: sections.length,
      separatorBuilder: (_, _) => Divider(height: 1, color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
      itemBuilder: (context, i) {
        final s = sections[i];
        final start = s.startPhysical - 1;
        final length = s.endPhysical - start;
        final covered = (progress[i] ?? 0).clamp(0, length < 0 ? 0 : length);
        final color = s.color != null ? Color(int.parse('0xFF${s.color}')) : colorScheme.primary.withValues(alpha: 0.2);
        return IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
              ),
              Expanded(
                child: ListTile(
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  leading: Icon(Icons.headphones_outlined, size: 16, color: colorScheme.outline),
                  title: Text(
                    s.label ?? context.l10n.paginationSectionLabel(i + 1),
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text('${formatDuration(start)} – ${formatDuration(s.endPhysical)} $durationUnit',
                      style: const TextStyle(fontSize: 11)),
                  trailing: Text(
                    '${(length > 0 ? covered / length * 100 : 0).toStringAsFixed(0)}%',
                    style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMarkersPage(BuildContext context, List<PaginationMarker> markers) {
    final book = widget.book;

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: markers.length,
      itemBuilder: (context, i) {
        final m = markers[i];
        final color = m.color != null ? Color(int.parse('0xFF${m.color}')) : Theme.of(context).colorScheme.secondary;
        final page = '${context.l10n.paginationCurrentPageShort} ${PaginationHelper.getVisualPage(m.physicalPage, book.paginationConfig)}';
        final duration = widget.audioDuration ?? 0;
        // Plain audiobooks store markers in seconds; mixed ones translate pages.
        final time = widget._audioOnly
            ? m.physicalPage - 1
            : duration > 0 && (book.totalPages ?? 0) > 0
            ? TimeMap(
                totalPages: book.totalPages!,
                duration: duration,
                segments: book.paginationConfig?.segments ?? const [],
                markers: markers,
              ).markerSeconds(m)
            : null;
        return ListTile(
          // Same number as the badge drawn over the bars.
          leading: CircleAvatar(
            radius: 10,
            backgroundColor: color,
            child: Text(
              '${i + 1}',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: ThemeData.estimateBrightnessForColor(color) == Brightness.dark ? Colors.white : Colors.black,
              ),
            ),
          ),
          title: Text(m.label, style: const TextStyle(fontSize: 13)),
          trailing: Text(
            widget._audioOnly
                ? '${formatDuration(time!)} $durationUnit'
                : (time == null ? page : '$page · ${formatDuration(time)} $durationUnit'),
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          visualDensity: VisualDensity.compact,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        );
      },
    );
  }
}
