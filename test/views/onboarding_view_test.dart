import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/native.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:openshelf/views/onboarding/onboarding_view.dart';
import 'package:openshelf/services/database.dart';
import 'package:openshelf/controllers/database_provider.dart';
import 'package:openshelf/controllers/shared_prefs_provider.dart';
import 'package:openshelf/controllers/tips_controller.dart';
import 'package:openshelf/l10n/app_localizations.dart';

void main() {
  late AppDatabase db;

  Future<SharedPreferences> pumpOnboarding(
    WidgetTester tester,
    Size size,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    db = AppDatabase(NativeDatabase.memory());
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          sharedPrefsProvider.overrideWithValue(prefs),
        ],
        child: const MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [Locale('en')],
          home: OnboardingView(),
        ),
      ),
    );
    await tester.pump();
    return prefs;
  }

  // The steps watch the books table: unmount them and let drift close its
  // query streams, then close the database inside the test body. A teardown
  // runs outside the test's fake clock, where drift's close never finishes.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 100));
    await db.close();
  }

  // Issue #5: every step must work on a 240x432 phone. The "Next" button
  // stays reachable on every step and nothing overflows.
  testWidgets('every step can be passed on a tiny screen', (tester) async {
    await pumpOnboarding(tester, const Size(240, 432));

    for (var step = 0; step < 4; step++) {
      expect(tester.takeException(), isNull, reason: 'step $step overflows');
      final next = find.text('Next');
      expect(
        next.hitTestable(),
        findsOneWidget,
        reason: 'step $step hides Next',
      );
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(tester.takeException(), isNull);
    expect(find.text('Start now').hitTestable(), findsOneWidget);
    expect(find.text('Show tips while using the app'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('the tips switch on the last step turns tips off', (
    tester,
  ) async {
    final prefs = await pumpOnboarding(tester, const Size(400, 800));
    for (var step = 0; step < 4; step++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(prefs.getBool(TipsController.keyEnabled), isFalse);
    await unmount(tester);
  });
}
