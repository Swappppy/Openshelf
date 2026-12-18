import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:openshelf/controllers/shared_prefs_provider.dart';
import 'package:openshelf/controllers/tips_controller.dart';
import 'package:openshelf/models/tips.dart';

void main() {
  Future<(ProviderContainer, SharedPreferences)> setUpContainer([
    Map<String, Object> initial = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(initial);
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return (container, prefs);
  }

  test('pending tips of a screen come in order and drop once seen', () async {
    final (c, prefs) = await setUpContainer();
    final tips = c.read(tipsControllerProvider.notifier);

    expect(tips.pending(TipScreen.library), [TipId.libraryAdd, TipId.librarySearch, TipId.librarySearchAdvanced, TipId.librarySearchBoolean, TipId.librarySort, TipId.librarySelect, TipId.librarySettings]);

    await tips.markSeen([TipId.libraryAdd]);
    expect(tips.pending(TipScreen.library), [TipId.librarySearch, TipId.librarySearchAdvanced, TipId.librarySearchBoolean, TipId.librarySort, TipId.librarySelect, TipId.librarySettings]);
    expect(prefs.getStringList(TipsController.keySeen), ['libraryAdd']);
  });

  test('skip all hides every tip; show again brings them all back', () async {
    final (c, _) = await setUpContainer();
    final tips = c.read(tipsControllerProvider.notifier);
    await tips.markSeen([TipId.statsAdd]);

    await tips.setEnabled(false);
    expect(tips.pending(TipScreen.stats), isEmpty);
    expect(tips.pending(TipScreen.shelves), isEmpty);

    await tips.resetAll();
    expect(c.read(tipsControllerProvider).enabled, isTrue);
    expect(tips.pending(TipScreen.stats).first, TipId.statsAdd);
  });

  test(
    'state survives a restart and ignores tips that no longer exist',
    () async {
      final (c, _) = await setUpContainer({
        TipsController.keySeen: ['shelvesSmart', 'aTipRemovedLongAgo'],
        TipsController.keyEnabled: false,
        TipsController.keyLastSeenVersion: '1.6.0',
      });
      final state = c.read(tipsControllerProvider);
      expect(state.seen, {TipId.shelvesSmart});
      expect(state.enabled, isFalse);
      expect(state.lastSeenVersion, '1.6.0');
    },
  );

  test('a version is new until its What\'s new is marked as seen', () async {
    final (c, _) = await setUpContainer();
    final tips = c.read(tipsControllerProvider.notifier);

    expect(tips.isNewVersion('1.7.0'), isTrue, reason: 'nothing recorded yet');
    await tips.markVersionSeen('1.7.0');
    expect(tips.isNewVersion('1.7.0'), isFalse);
    expect(tips.isNewVersion('1.7.1'), isTrue);
    expect(tips.isNewVersion('1.6.0'), isFalse);
  });

  test('an update from a version without tips turns them off once', () async {
    final (c, prefs) = await setUpContainer();
    final tips = c.read(tipsControllerProvider.notifier);
    await tips.adoptUpdate();
    expect(c.read(tipsControllerProvider).enabled, isFalse);
    expect(prefs.getBool(TipsController.keyEnabled), isFalse);
  });

  test('an update keeps a tips choice already made', () async {
    final (c, _) = await setUpContainer({TipsController.keyEnabled: true});
    await c.read(tipsControllerProvider.notifier).adoptUpdate();
    expect(c.read(tipsControllerProvider).enabled, isTrue);
  });
}
