import 'package:flutter/material.dart';

/// Layout of every onboarding step: the content scrolls, the actions stay
/// pinned below it.
///
/// On a tall screen the content is centred; on a small one (issue #5: a
/// 240x432 phone) it scrolls, and the buttons that move the user on are
/// always visible, so no screen size can trap someone in the onboarding.
class OnboardingStepLayout extends StatelessWidget {
  final Widget child;

  /// Buttons under the content (next, skip…). Never scrolled away.
  final Widget? footer;

  final EdgeInsetsGeometry padding;

  const OnboardingStepLayout({
    super.key,
    required this.child,
    this.footer,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: padding,
                child: ConstrainedBox(
                  // At least the visible height (minus padding), so short
                  // content stays centred instead of sticking to the top.
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - padding.vertical).clamp(
                      0.0,
                      double.infinity,
                    ),
                  ),
                  child: Center(child: child),
                ),
              ),
            ),
          ),
          if (footer != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: footer,
            ),
        ],
      ),
    );
  }
}
