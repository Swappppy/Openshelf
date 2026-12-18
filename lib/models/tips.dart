/// Screens that run a contextual tour (onboarding, issue #69).
enum TipScreen { library, displaySettings, bookDetail, bookForm, shelves, stats }

/// Every contextual tip, in one place: each points at one real control of
/// its [screen], and tips of a screen are shown in [order]. When a screen
/// changes, this list says which tips may need to follow.
///
/// The ids are stored in preferences once seen: renaming one shows it again,
/// removing one is harmless.
enum TipId {
  libraryAdd(TipScreen.library, 0),
  librarySearch(TipScreen.library, 1),
  librarySearchAdvanced(TipScreen.library, 2),
  librarySearchBoolean(TipScreen.library, 3),
  librarySort(TipScreen.library, 4),
  librarySelect(TipScreen.library, 5),
  librarySettings(TipScreen.library, 6),

  displayFields(TipScreen.displaySettings, 0),
  displayAppSettings(TipScreen.displaySettings, 1),

  detailProgress(TipScreen.bookDetail, 0),
  detailSections(TipScreen.bookDetail, 1),
  detailRereads(TipScreen.bookDetail, 2),

  formMedia(TipScreen.bookForm, 0),
  formPagination(TipScreen.bookForm, 1),
  formImprints(TipScreen.bookForm, 2),

  shelvesSmart(TipScreen.shelves, 0),
  shelvesCategories(TipScreen.shelves, 1),

  statsAdd(TipScreen.stats, 0),
  statsArrange(TipScreen.stats, 1),
  statsConfigure(TipScreen.stats, 2);

  final TipScreen screen;
  final int order;
  const TipId(this.screen, this.order);
}
