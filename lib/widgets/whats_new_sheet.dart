import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/tips_controller.dart';
import '../l10n/l10n_extension.dart';
import '../models/whats_new.dart';

/// The sheet with the novelties of the versions since the last one the user
/// saw (issue #69, phase 3). It pops `true` when the user asks for the tips.
class WhatsNewSheet extends StatelessWidget {
  final List<WhatsNewRelease> releases;
  const WhatsNewSheet({super.key, required this.releases});

  /// At startup: shows what's new once per installed version, then records
  /// it. A patch without an entry only records it.
  ///
  /// The version is recorded when the sheet closes, not before: the change
  /// lets the screen's tips start, and closing the app with the sheet open
  /// shows it again next time.
  static Future<void> maybeShow(BuildContext context, WidgetRef ref) async {
    if (_showing) return;
    final tips = ref.read(tipsControllerProvider.notifier);
    if (!tips.isNewVersion()) return;
    _showing = true;
    try {
      await _show(context, ref, tips);
    } finally {
      _showing = false;
    }
  }

  static bool _showing = false;

  static Future<void> _show(BuildContext context, WidgetRef ref, TipsController tips) async {
    final lastSeen = ref.read(tipsControllerProvider).lastSeenVersion;
    final installed = tips.installedVersion;
    // Nothing shown and no first launch recorded: an update from a version
    // without tips. They aren't forced on anyone; this sheet offers them.
    if (lastSeen == null && installed == null) await tips.adoptUpdate();

    final releases = whatsNewSince(lastSeen, installed: installed);
    var showTips = false;
    if (releases.isNotEmpty && context.mounted) {
      showTips = await showModalBottomSheet<bool>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            showDragHandle: true,
            builder: (_) => WhatsNewSheet(releases: releases),
          ) ??
          false;
    }
    await tips.markVersionSeen();
    if (showTips) await tips.resetAll();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Scrolls between a fixed title and fixed buttons, so it never traps
    // anyone on a small screen (#5).
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(l.whatsNewTitle, style: theme.textTheme.headlineSmall),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  for (final release in releases) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 4),
                      child: Text(
                        l.whatsNewVersion(release.version),
                        style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
                      ),
                    ),
                    for (final item in release.items)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(item.icon, color: colors.primary),
                        title: Text(item.title(l)),
                        subtitle: Text(item.text(l)),
                      ),
                  ],
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                    child: Text(
                      l.whatsNewFullNotes,
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.outline),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(l.whatsNewClose),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(l.whatsNewShowTips),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
