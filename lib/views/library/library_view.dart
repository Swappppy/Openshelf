import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../book_form/add_book_modal.dart';
import '../shelves/shelves_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/search_filters.dart';
import '../../services/database.dart';
import '../../widgets/tips/tip_tour.dart';
import '../../models/tips.dart';
import '../../controllers/display_preferences_controller.dart';
import '../../controllers/fab_visibility_controller.dart';
import '../../controllers/books_controller.dart';
import '../../controllers/search_filters_controller.dart';
import '../../widgets/sort_bottom_sheet.dart';
import '../../widgets/scrollable_selection_bar.dart';
import '../../widgets/books_list_or_grid.dart';
import '../../l10n/l10n_extension.dart';
import '../../widgets/add_entity_fab.dart';
import '../../widgets/library_app_bar.dart';
import '../../widgets/display_settings_menu.dart';
import '../../widgets/search_panel.dart';
import '../../widgets/whats_new_sheet.dart';

import '../../controllers/library_navigation_controller.dart';
import '../../controllers/shelf_creation_buffer_controller.dart';
import '../../controllers/book_selection_controller.dart';
import '../../widgets/selection_app_bar.dart';
import '../stats/stats_view.dart';

/// Main container for the library, featuring a navigation bar for the three main sections.
class LibraryView extends ConsumerStatefulWidget {
  const LibraryView({super.key});

  @override
  ConsumerState<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends ConsumerState<LibraryView> {
  final List<Widget> _screens = const [
    _LibraryScreen(),
    ShelvesScreen(),
    StatsView(),
  ];

  @override
  void initState() {
    super.initState();
    // After an update: what's new, once (issue #69, phase 3).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) WhatsNewSheet.maybeShow(context, ref);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(libraryNavigationProvider);

    return PopScope(
      canPop: currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        
        // If not on the first tab, go back to it
        if (currentIndex != 0) {
          HapticFeedback.lightImpact();
          ref.read(libraryNavigationProvider.notifier).setIndex(0);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            HapticFeedback.selectionClick();
            ref.read(bookSelectionProvider.notifier).clear();
            ref.read(libraryNavigationProvider.notifier).setIndex(index);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: context.l10n.navLibrary,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bookmarks_outlined),
              selectedIcon: const Icon(Icons.bookmarks),
              label: context.l10n.navShelves,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bar_chart_outlined),
              selectedIcon: const Icon(Icons.bar_chart),
              label: context.l10n.navStats,
            ),
          ],
        ),
      ),
    );
  }
}

/// The main library view showing either a list or a grid of books with advanced filtering.
class _LibraryScreen extends ConsumerStatefulWidget {
  const _LibraryScreen();

  @override
  ConsumerState<_LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<_LibraryScreen> {
  bool _searchVisible = false;
  late final ScrollController _scrollController;
  final _addKey = GlobalKey();
  final _emptyAddKey = GlobalKey();
  final _searchPanelKey = GlobalKey();
  final _sortKey = GlobalKey();
  final _settingsKey = GlobalKey();
  final _booksKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  /// Opens the search panel in [mode], for the search tips.
  Future<void> _showSearchMode(SearchMode mode) async {
    if (!mounted) return;
    setState(() => _searchVisible = true);
    ref.read(searchFiltersProvider.notifier).setMode(mode);
  }

  /// Closes the panel the search tips opened, leaving no search behind.
  /// The three search tips pass this same method, which makes them a group.
  void _closeSearchTour() {
    if (!mounted) return;
    setState(() => _searchVisible = false);
    ref.read(searchFiltersProvider.notifier).clearAll();
  }

  void _openShelfCreation(SearchFilters filters) {
    setState(() => _searchVisible = false);
    ref.read(shelfCreationBufferProvider.notifier).set(filters);
    ref.read(libraryNavigationProvider.notifier).setIndex(1);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    ref.read(fabVisibilityProvider.notifier).handleScroll(_scrollController);
  }

  @override
  Widget build(BuildContext context) {
    final isFabVisible = ref.watch(fabVisibilityProvider);
    final filters = ref.watch(searchFiltersProvider);
    final booksAsync = ref.watch(filteredBooksProvider);
    final selectedIds = ref.watch(bookSelectionProvider);
    final isSelecting = selectedIds.isNotEmpty;

    final visibleBookIds = booksAsync.maybeWhen(
      data: (list) => list.map((b) => b.id).toList(),
      orElse: () => <int>[],
    );

    final isEmpty = booksAsync.maybeWhen(
      data: (list) => list.isEmpty && filters.isEmpty && filters.status == null,
      orElse: () => false,
    );

    final onScreen = ref.watch(libraryNavigationProvider) == 0;
    final hasBooks = booksAsync.maybeWhen(data: (list) => list.isNotEmpty, orElse: () => false);

    return TipTourHost(
      screen: TipScreen.library,
      // Only over a real state: an empty library (nothing imported yet) or
      // books on screen; never while a filter shows an empty list.
      active: onScreen && (isEmpty || hasBooks) && !isSelecting && !_searchVisible,
      // An empty library only gets the add tip, on its own button; search
      // and selection wait until there are books.
      targets: isEmpty
          ? {TipId.libraryAdd: _emptyAddKey}
          : {
              TipId.libraryAdd: _addKey,
              TipId.librarySearch: _searchPanelKey,
              TipId.librarySearchAdvanced: _searchPanelKey,
              TipId.librarySearchBoolean: _searchPanelKey,
              TipId.librarySort: _sortKey,
              TipId.librarySelect: _booksKey,
              TipId.librarySettings: _settingsKey,
            },
      hooks: {
        // The search tips open the panel and walk through its three modes;
        // they share one cleanup, so it closes only after the last of them.
        TipId.librarySearch: TipHooks(prepare: () => _showSearchMode(SearchMode.basic), cleanup: _closeSearchTour),
        TipId.librarySearchAdvanced: TipHooks(prepare: () => _showSearchMode(SearchMode.advanced), cleanup: _closeSearchTour),
        TipId.librarySearchBoolean: TipHooks(prepare: () => _showSearchMode(SearchMode.boolean), cleanup: _closeSearchTour),
        // The last tip opens the display settings, which have their own tips.
        TipId.librarySettings: TipHooks(then: () {
          if (mounted) DisplaySettingsMenu.show(context);
        }),
      },
      child: PopScope(
      canPop: !isSelecting && !_searchVisible,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (isSelecting) {
          ref.read(bookSelectionProvider.notifier).clear();
          return;
        }
        if (_searchVisible) {
          setState(() => _searchVisible = false);
          ref.read(searchFiltersProvider.notifier).clearAll();
        }
      },
      child: Scaffold(
        appBar: isSelecting
            ? SelectionAppBar(visibleBookIds: visibleBookIds)
            : LibraryAppBar(
                settingsKey: _settingsKey,
                searchVisible: _searchVisible,
                onSearchToggle: () {
                  setState(() => _searchVisible = !_searchVisible);
                  if (!_searchVisible) {
                    ref.read(searchFiltersProvider.notifier).clearAll();
                  }
                },
              ),
        body: Column(
          children: [
            ScrollableSelectionBar<ReadingStatus?>(
              items: [
                SelectionItem(value: null, label: context.l10n.shelfAllBooks),
                SelectionItem(value: ReadingStatus.reading, label: context.l10n.statusReading, color: Colors.blue),
                SelectionItem(value: ReadingStatus.wantToRead, label: context.l10n.statusWantToRead, color: Colors.orange),
                SelectionItem(value: ReadingStatus.read, label: context.l10n.statusRead, color: Colors.green),
                SelectionItem(value: ReadingStatus.paused, label: context.l10n.statusPaused, color: const Color(0xFFB39DDB)),
                SelectionItem(value: ReadingStatus.abandoned, label: context.l10n.statusAbandoned, color: Colors.red),
              ],
              selectedValue: filters.status,
              onSelected: (status) {
                ref.read(searchFiltersProvider.notifier).setStatus(status);
              },
              sortKey: _sortKey,
              onSortTap: () {
                final controller = ref.read(displayPreferencesProvider.notifier);
                final l10n = context.l10n;

                SortBottomSheet.show(
                  context,
                  title: l10n.sortTitle,
                  orderSelector: (p) => p.sortOrder,
                  directionsSelector: (p) => p.sortDirections,
                  labels: {
                    'title': l10n.fieldTitle,
                    'author': l10n.fieldAuthor,
                    'publisher': l10n.fieldPublisher,
                    'collection': l10n.fieldCollection,
                    'imprint': l10n.managementImprints,
                    'publishYear': l10n.fieldYear,
                    'createdAt': l10n.bookDetailFieldAdded,
                    'finishedAt': l10n.bookDetailFieldFinished,
                    'rating': l10n.fieldRating,
                  },
                  onReorder: controller.reorderSort,
                  onToggleDirection: controller.toggleFieldSortDirection,
                  showEmptyToggle: true,
                  emptyAtEndSelector: (p) => p.emptyAtEnd,
                  onToggleEmpty: controller.toggleEmptyAtEnd,
                );
              },
            ),
            if (_searchVisible)
              Padding(
                key: _searchPanelKey,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SearchPanel(
                  filters: filters,
                  onChanged: (f) =>
                      ref.read(searchFiltersProvider.notifier).setFilters(f),
                  onSaveAsShelf: () => _openShelfCreation(filters),
                ),
              ),
            Expanded(
              child: Container(
                key: _booksKey,
                color: Theme.of(context).scaffoldBackgroundColor,
                child: BooksListOrGrid(
                  booksAsync: booksAsync,
                  scrollController: _scrollController,
                  filters: filters,
                  onAddPressed: () => AddBookModal.show(context),
                  emptyActionKey: _emptyAddKey,
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: isEmpty ? null : KeyedSubtree(key: _addKey, child: AddEntityFab(visible: isFabVisible)),
      ),
      ),
    );
  }
}
