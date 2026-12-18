import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:openshelf/controllers/shared_prefs_provider.dart';
import 'package:openshelf/controllers/tips_controller.dart';
import 'package:openshelf/l10n/app_localizations.dart';
import 'package:openshelf/models/tips.dart';
import 'package:openshelf/widgets/tips/tip_tour.dart';

void main() {
  final addKey = GlobalKey();
  final arrangeKey = GlobalKey();

  // Some tests end with the tour still open.
  setUp(TipTour.resetForTest);

  // A tip with a prepare hook waits 350 ms on a timer, which pumpAndSettle
  // doesn't advance once no frame is pending.
  Future<void> settleTour(WidgetTester tester) async {
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
  }

  Future<SharedPreferences> pumpScreen(WidgetTester tester, {Size size = const Size(400, 800), bool withArrange = true}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: TipTourHost(
          screen: TipScreen.stats,
          targets: {TipId.statsAdd: addKey, TipId.statsArrange: arrangeKey},
          child: Scaffold(
            appBar: AppBar(actions: [if (withArrange) IconButton(key: arrangeKey, icon: const Icon(Icons.edit), onPressed: () {})]),
            floatingActionButton: FloatingActionButton(key: addKey, onPressed: () {}, child: const Icon(Icons.add)),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 700)); // the host waits 600 ms
    await tester.pumpAndSettle();
    return prefs;
  }

  testWidgets('shows the pending tips in order and marks each as seen', (tester) async {
    final prefs = await pumpScreen(tester);

    expect(find.text('Add widgets'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Arrange'), findsOneWidget);
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();

    expect(find.text('Arrange'), findsNothing);
    expect(prefs.getStringList(TipsController.keySeen), containsAll(['statsAdd', 'statsArrange']));
  });

  testWidgets('skip tips turns them all off', (tester) async {
    final prefs = await pumpScreen(tester);
    await tester.tap(find.text('Skip tips'));
    await tester.pumpAndSettle();

    expect(find.text('Add widgets'), findsNothing);
    expect(prefs.getBool(TipsController.keyEnabled), isFalse);
  });

  testWidgets('a tip whose control is missing is left for later', (tester) async {
    final prefs = await pumpScreen(tester, withArrange: false);
    expect(find.text('Got it'), findsOneWidget, reason: 'the only shown tip is the last one');
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();

    expect(prefs.getStringList(TipsController.keySeen), ['statsAdd']);
  });

  // Issue #5: on a 240x432 phone the bubble fits and its buttons are reachable.
  testWidgets('the bubble fits a tiny screen', (tester) async {
    await pumpScreen(tester, size: const Size(240, 432));
    expect(tester.takeException(), isNull);
    expect(find.text('Next').hitTestable(), findsOneWidget);
    expect(find.text('Skip tips').hitTestable(), findsOneWidget);
  });

  testWidgets('hooks bring a control up, undo it, and lead on after the tour', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final panelKey = GlobalKey();
    final buttonKey = GlobalKey();
    final panelOpen = ValueNotifier(false);
    var ledOn = false;

    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: TipTourHost(
          screen: TipScreen.stats,
          targets: {TipId.statsAdd: panelKey, TipId.statsArrange: buttonKey},
          hooks: {
            TipId.statsAdd: TipHooks(prepare: () async => panelOpen.value = true, cleanup: () => panelOpen.value = false),
            TipId.statsArrange: TipHooks(then: () => ledOn = true),
          },
          child: Scaffold(
            body: Column(children: [
              IconButton(key: buttonKey, icon: const Icon(Icons.edit), onPressed: () {}),
              ValueListenableBuilder<bool>(
                valueListenable: panelOpen,
                builder: (_, open, _) => open ? SizedBox(key: panelKey, height: 100, child: const Text('Panel')) : const SizedBox(),
              ),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 700));
    await settleTour(tester);

    expect(find.text('Panel'), findsOneWidget, reason: 'prepare opened the panel');
    expect(find.text('Add widgets'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await settleTour(tester);
    expect(find.text('Panel'), findsNothing, reason: 'cleanup closed it');
    expect(find.text('Arrange'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget, reason: 'a tip that leads on is not the last');

    await tester.tap(find.text('Next'));
    await settleTour(tester);
    expect(find.text('Arrange'), findsNothing);
    expect(ledOn, isTrue);
  });

  testWidgets('tips sharing a cleanup keep their panel open between them', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final panelKey = GlobalKey();
    final buttonKey = GlobalKey();
    final mode = ValueNotifier<String?>(null);
    var closes = 0;
    void close() {
      closes++;
      mode.value = null;
    }

    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: TipTourHost(
          screen: TipScreen.stats,
          targets: {TipId.statsAdd: panelKey, TipId.statsArrange: panelKey, TipId.statsConfigure: buttonKey},
          hooks: {
            TipId.statsAdd: TipHooks(prepare: () async => mode.value = 'A', cleanup: close),
            TipId.statsArrange: TipHooks(prepare: () async => mode.value = 'B', cleanup: close),
          },
          child: Scaffold(
            body: Column(children: [
              IconButton(key: buttonKey, icon: const Icon(Icons.edit), onPressed: () {}),
              ValueListenableBuilder<String?>(
                valueListenable: mode,
                builder: (_, m, _) => m == null ? const SizedBox() : SizedBox(key: panelKey, height: 100, child: Text('Mode $m')),
              ),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 700));
    await settleTour(tester);
    expect(find.text('Mode A'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await settleTour(tester);
    expect(find.text('Mode B'), findsOneWidget, reason: 'the panel moved on to the next mode');
    expect(closes, 0, reason: 'not closed inside the group');

    await tester.tap(find.text('Next'));
    await settleTour(tester);
    expect(closes, 1, reason: 'closed once on leaving the group');
    expect(find.text('Adjust each widget'), findsOneWidget);
  });
}
