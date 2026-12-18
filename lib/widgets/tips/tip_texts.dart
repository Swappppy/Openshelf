import 'package:flutter/widgets.dart';
import '../../l10n/l10n_extension.dart';
import '../../models/tips.dart';

/// Title and text of each tip.
extension TipTexts on TipId {
  String title(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      TipId.libraryAdd => l.tipLibraryAddTitle,
      TipId.librarySearch => l.tipLibrarySearchTitle,
      TipId.librarySearchAdvanced => l.tipLibrarySearchAdvancedTitle,
      TipId.librarySearchBoolean => l.tipLibrarySearchBooleanTitle,
      TipId.librarySort => l.tipLibrarySortTitle,
      TipId.librarySelect => l.tipLibrarySelectTitle,
      TipId.librarySettings => l.tipLibrarySettingsTitle,
      TipId.displayFields => l.tipDisplayFieldsTitle,
      TipId.displayAppSettings => l.tipDisplayAppSettingsTitle,
      TipId.detailProgress => l.tipDetailProgressTitle,
      TipId.detailSections => l.tipDetailSectionsTitle,
      TipId.detailRereads => l.tipDetailRereadsTitle,
      TipId.formMedia => l.tipFormMediaTitle,
      TipId.formPagination => l.tipFormPaginationTitle,
      TipId.formImprints => l.tipFormImprintsTitle,
      TipId.shelvesSmart => l.tipShelvesSmartTitle,
      TipId.shelvesCategories => l.tipShelvesCategoriesTitle,
      TipId.statsAdd => l.tipStatsAddTitle,
      TipId.statsArrange => l.tipStatsArrangeTitle,
      TipId.statsConfigure => l.tipStatsConfigureTitle,
    };
  }

  String text(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      TipId.libraryAdd => l.tipLibraryAddText,
      TipId.librarySearch => l.tipLibrarySearchText,
      TipId.librarySearchAdvanced => l.tipLibrarySearchAdvancedText,
      TipId.librarySearchBoolean => l.tipLibrarySearchBooleanText,
      TipId.librarySort => l.tipLibrarySortText,
      TipId.librarySelect => l.tipLibrarySelectText,
      TipId.librarySettings => l.tipLibrarySettingsText,
      TipId.displayFields => l.tipDisplayFieldsText,
      TipId.displayAppSettings => l.tipDisplayAppSettingsText,
      TipId.detailProgress => l.tipDetailProgressText,
      TipId.detailSections => l.tipDetailSectionsText,
      TipId.detailRereads => l.tipDetailRereadsText,
      TipId.formMedia => l.tipFormMediaText,
      TipId.formPagination => l.tipFormPaginationText,
      TipId.formImprints => l.tipFormImprintsText,
      TipId.shelvesSmart => l.tipShelvesSmartText,
      TipId.shelvesCategories => l.tipShelvesCategoriesText,
      TipId.statsAdd => l.tipStatsAddText,
      TipId.statsArrange => l.tipStatsArrangeText,
      TipId.statsConfigure => l.tipStatsConfigureText,
    };
  }
}
