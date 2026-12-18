import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../utils/app_version.dart';

/// A text of the translations.
typedef WhatsNewText = String Function(AppLocalizations l);

/// One novelty of a version: an icon and a title and text from the
/// translations.
class WhatsNewItem {
  final IconData icon;
  final WhatsNewText title;
  final WhatsNewText text;
  const WhatsNewItem(this.icon, this.title, this.text);
}

class WhatsNewRelease {
  final String version;
  final List<WhatsNewItem> items;
  const WhatsNewRelease(this.version, this.items);
}

/// What the "What's new" sheet announces (issue #69, phase 3), newest first.
///
/// Releasing a version: pick three to five points of its notes, add an entry
/// here and its `whatsNew<major><minor>…` keys in Spanish and English. A
/// version without an entry (a patch) shows nothing. Entries can be dropped
/// two releases later.
final List<WhatsNewRelease> whatsNew = [
  WhatsNewRelease('1.7.0', [
    WhatsNewItem(Icons.tips_and_updates_outlined, (l) => l.whatsNew17TipsTitle, (l) => l.whatsNew17TipsText),
    WhatsNewItem(Icons.date_range_outlined, (l) => l.whatsNew17StatsTitle, (l) => l.whatsNew17StatsText),
    WhatsNewItem(Icons.translate, (l) => l.whatsNew17ChineseTitle, (l) => l.whatsNew17ChineseText),
  ]),
  WhatsNewRelease('1.6.0', [
    WhatsNewItem(Icons.headphones_outlined, (l) => l.whatsNew16AudioTitle, (l) => l.whatsNew16AudioText),
    WhatsNewItem(Icons.insights_outlined, (l) => l.whatsNew16ListeningTitle, (l) => l.whatsNew16ListeningText),
    WhatsNewItem(Icons.replay, (l) => l.whatsNew16RereadsTitle, (l) => l.whatsNew16RereadsText),
    WhatsNewItem(Icons.filter_alt_outlined, (l) => l.whatsNew16FiltersTitle, (l) => l.whatsNew16FiltersText),
    WhatsNewItem(Icons.crop_portrait, (l) => l.whatsNew16CropTitle, (l) => l.whatsNew16CropText),
  ]),
];

/// The releases to announce up to [current], newest first: those after
/// [lastSeen], the last version whose sheet was shown.
///
/// With none shown yet: from [installed] on for a fresh install, or every
/// entry for someone updating from a version before this sheet (which can't
/// tell 1.6 from older).
List<WhatsNewRelease> whatsNewSince(
  String? lastSeen, {
  String? installed,
  String current = kAppVersion,
  List<WhatsNewRelease>? releases,
}) => [
  for (final r in releases ?? whatsNew)
    if (compareVersions(r.version, current) <= 0 &&
        (lastSeen != null
            ? compareVersions(r.version, lastSeen) > 0
            : installed == null || compareVersions(r.version, installed) >= 0))
      r,
]..sort((a, b) => compareVersions(b.version, a.version));
