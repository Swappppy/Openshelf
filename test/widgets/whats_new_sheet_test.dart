import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:openshelf/controllers/shared_prefs_provider.dart';
import 'package:openshelf/controllers/tips_controller.dart';
import 'package:openshelf/l10n/app_localizations.dart';
import 'package:openshelf/models/whats_new.dart';
import 'package:openshelf/utils/app_version.dart';
import 'package:openshelf/widgets/whats_new_sheet.dart';

void main() {
  Future<ProviderContainer> pumpApp(WidgetTester tester, Map<String, Object> prefsValues, {Size size = const Size(400, 800)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(prefsValues);
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: Consumer(
          builder: (context, ref, _) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => WhatsNewSheet.maybeShow(context, ref),
                child: const Text('start'),
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('start'));
    await tester.pumpAndSettle();
    return container;
  }

  final current = whatsNewSince(null);

  testWidgets('an update shows the sheet once, with tips off until asked for', (tester) async {
    final c = await pumpApp(tester, {});
    if (current.isEmpty) return; // no entry for this version: nothing to show
    expect(find.text('Version ${current.first.version}'), findsOneWidget);
    expect(c.read(tipsControllerProvider).enabled, isFalse);

    await tester.tap(find.text('Show tips around the app'));
    await tester.pumpAndSettle();
    expect(find.text("What's new"), findsNothing);
    final state = c.read(tipsControllerProvider);
    expect(state.enabled, isTrue);
    expect(state.lastSeenVersion, kAppVersion);
  });

  testWidgets('closing keeps tips off and records the version', (tester) async {
    final c = await pumpApp(tester, {});
    if (current.isEmpty) return;
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(c.read(tipsControllerProvider).enabled, isFalse);
    expect(c.read(tipsControllerProvider).lastSeenVersion, kAppVersion);
  });

  testWidgets('a fresh install sees its own version, tips as chosen', (tester) async {
    final c = await pumpApp(tester, {
      TipsController.keyInstalledVersion: kAppVersion,
      TipsController.keyEnabled: true,
    });
    final own = whatsNewSince(null, installed: kAppVersion);
    if (own.isEmpty) return;
    expect(find.text('Version ${own.first.version}'), findsOneWidget);
    for (final older in whatsNew.where((r) => compareVersions(r.version, kAppVersion) < 0)) {
      expect(find.text('Version ${older.version}'), findsNothing, reason: 'older than the install');
    }
    expect(c.read(tipsControllerProvider).enabled, isTrue);
  });

  testWidgets('nothing once the version was seen', (tester) async {
    await pumpApp(tester, {TipsController.keyLastSeenVersion: kAppVersion});
    expect(find.text("What's new"), findsNothing);
  });

  testWidgets('fits a tiny screen', (tester) async {
    await pumpApp(tester, {}, size: const Size(240, 432));
    expect(tester.takeException(), isNull);
  });
}
