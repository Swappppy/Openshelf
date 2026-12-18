import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openshelf/views/onboarding/widgets/onboarding_step_layout.dart';

void main() {
  // Issue #5: on a 240x432 phone the onboarding must scroll and its
  // buttons must stay reachable.
  testWidgets(
    'on a tiny screen the content scrolls and the footer stays visible',
    (tester) async {
      tester.view.physicalSize = const Size(240, 432);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      var pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: OnboardingStepLayout(
              footer: FilledButton(
                onPressed: () => pressed = true,
                child: const Text('Next'),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < 20; i++)
                    SizedBox(height: 60, child: Text('Line $i')),
                ],
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull, reason: 'no overflow');
      await tester.tap(find.text('Next'));
      expect(pressed, isTrue);

      expect(find.text('Line 19').hitTestable(), findsNothing);
      await tester.scrollUntilVisible(find.text('Line 19'), 200);
      expect(find.text('Line 19').hitTestable(), findsOneWidget);
      expect(find.text('Next').hitTestable(), findsOneWidget);
    },
  );

  testWidgets('on a tall screen short content is centred', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: OnboardingStepLayout(child: Text('Hello'))),
      ),
    );

    final y = tester.getCenter(find.text('Hello')).dy;
    expect(y, closeTo(450, 40));
  });
}
