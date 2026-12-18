import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/tips.dart';
import '../utils/app_version.dart';
import 'shared_prefs_provider.dart';

/// What the onboarding remembers beyond the first launch: which tips were
/// seen, whether tips are on at all, and the last version whose "What's new"
/// the user saw.
class TipsState {
  final Set<TipId> seen;
  final bool enabled;
  final String? lastSeenVersion;

  const TipsState({
    this.seen = const {},
    this.enabled = true,
    this.lastSeenVersion,
  });

  TipsState copyWith({
    Set<TipId>? seen,
    bool? enabled,
    String? lastSeenVersion,
  }) => TipsState(
    seen: seen ?? this.seen,
    enabled: enabled ?? this.enabled,
    lastSeenVersion: lastSeenVersion ?? this.lastSeenVersion,
  );
}

class TipsController extends Notifier<TipsState> {
  static const keySeen = 'tips_seen';
  static const keyEnabled = 'tips_enabled';
  /// The last version whose "What's new" sheet was shown. (Before the sheet
  /// existed, the first launch recorded its version under another key
  /// without showing anything; that record is ignored.)
  static const keyLastSeenVersion = 'whats_new_shown_version';

  /// The version a fresh install started with: its sheet only announces
  /// from there on, not everything before it.
  static const keyInstalledVersion = 'whats_new_installed_version';

  @override
  TipsState build() {
    final prefs = ref.watch(sharedPrefsProvider);
    final names = prefs.getStringList(keySeen) ?? const <String>[];
    return TipsState(
      // Unknown names (tips removed since) are dropped silently.
      seen: {for (final n in names) ...TipId.values.where((t) => t.name == n)},
      enabled: prefs.getBool(keyEnabled) ?? true,
      lastSeenVersion: prefs.getString(keyLastSeenVersion),
    );
  }

  /// Tips of [screen] still to show, in order; none while tips are off.
  List<TipId> pending(TipScreen screen) {
    if (!state.enabled) return const [];
    return TipId.values
        .where((t) => t.screen == screen && !state.seen.contains(t))
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  Future<void> markSeen(Iterable<TipId> tips) async {
    final seen = {...state.seen, ...tips};
    if (seen.length == state.seen.length) return;
    state = state.copyWith(seen: seen);
    await ref.read(sharedPrefsProvider).setStringList(keySeen, [
      for (final t in seen) t.name,
    ]);
  }

  /// "Skip all": no more tips until they are turned back on.
  Future<void> setEnabled(bool enabled) async {
    state = state.copyWith(enabled: enabled);
    await ref.read(sharedPrefsProvider).setBool(keyEnabled, enabled);
  }

  /// "Show tips again": every tip becomes pending and tips are on.
  Future<void> resetAll() async {
    state = state.copyWith(seen: const {}, enabled: true);
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.remove(keySeen);
    await prefs.setBool(keyEnabled, true);
  }

  /// Whether [current] is newer than the last version whose "What's new" was
  /// shown. With nothing recorded it is: the sheet is due once per version.
  bool isNewVersion([String current = kAppVersion]) {
    final last = state.lastSeenVersion;
    return last == null || compareVersions(current, last) > 0;
  }

  /// Someone updating from a version without tips: they stay off until
  /// asked for (the "What's new" sheet offers them), unless already set.
  Future<void> adoptUpdate() async {
    if (ref.read(sharedPrefsProvider).containsKey(keyEnabled)) return;
    await setEnabled(false);
  }

  /// The version a fresh install started with, if the first launch recorded
  /// one; null for someone who updated.
  String? get installedVersion =>
      ref.read(sharedPrefsProvider).getString(keyInstalledVersion);

  /// End of the first launch: remembers where this install started.
  Future<void> markInstalled([String version = kAppVersion]) async {
    await ref.read(sharedPrefsProvider).setString(keyInstalledVersion, version);
  }

  Future<void> markVersionSeen([String version = kAppVersion]) async {
    state = state.copyWith(lastSeenVersion: version);
    await ref.read(sharedPrefsProvider).setString(keyLastSeenVersion, version);
  }
}

final tipsControllerProvider = NotifierProvider<TipsController, TipsState>(
  TipsController.new,
);
