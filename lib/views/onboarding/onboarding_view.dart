import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../controllers/app_settings_controller.dart';
import '../../controllers/books_controller.dart';
import '../../controllers/import_controller.dart';
import '../../controllers/tips_controller.dart';
import '../../l10n/l10n_extension.dart';
import '../../widgets/appearance_selectors.dart';
import '../../widgets/app_color_picker.dart';
import '../../widgets/google_books_api_key_card.dart';
import '../../widgets/loading_overlay.dart';
import '../../widgets/os_empty_state.dart' show OpenshelfLogoIcon;
import '../library/library_view.dart';
import 'widgets/onboarding_step_layout.dart';

/// First launch (issue #69, phase 1): five optional steps that leave the
/// user with their library imported and the app set up. Every step scrolls
/// and its buttons stay pinned (issue #5); "Skip" ends the whole flow.
class OnboardingView extends ConsumerStatefulWidget {
  const OnboardingView({super.key});

  @override
  ConsumerState<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends ConsumerState<OnboardingView> {
  static const _steps = 5;
  final _pageController = PageController();
  int _page = 0;
  bool _loading = false;
  String? _loadingMessage;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _setLoading(bool loading, [String? message]) {
    if (!mounted) return;
    setState(() {
      _loading = loading;
      _loadingMessage = message;
    });
  }

  Future<void> _finish() async {
    // A fresh install sees the novelties of the version it started with,
    // not those of every earlier one.
    await ref.read(tipsControllerProvider.notifier).markInstalled();
    ref.read(appSettingsProvider.notifier).setHasSeenOnboarding(true);
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LibraryView()));
  }

  void _next() {
    if (_page == _steps - 1) {
      _finish();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _loading,
      message: _loadingMessage,
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          onPageChanged: (i) => setState(() => _page = i),
          children: [
            _step(const _WelcomeStep()),
            _step(_LibraryStep(onLoading: _setLoading)),
            _step(const _SourcesStep()),
            _step(const _AppearanceStep()),
            _step(const _DoneStep()),
          ],
        ),
      ),
    );
  }

  Widget _step(Widget content) =>
      OnboardingStepLayout(footer: _footer(), child: content);

  Widget _footer() {
    final colorScheme = Theme.of(context).colorScheme;
    final last = _page == _steps - 1;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _steps; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _page == i ? 24 : 8,
                decoration: BoxDecoration(
                  color: _page == i
                      ? colorScheme.primary
                      : colorScheme.onSurface.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (!last)
              Expanded(
                child: TextButton(
                  onPressed: _finish,
                  child: Text(
                    context.l10n.onboardingSkip,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            if (!last) const SizedBox(width: 8),
            Expanded(
              child: FilledButton.icon(
                onPressed: _next,
                icon: Icon(last ? Icons.check : Icons.arrow_forward_rounded),
                label: Text(
                  last
                      ? context.l10n.onboardingStart
                      : context.l10n.onboardingNext,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Title, text and optional body of a step, centred and width-limited.
class _StepContent extends StatelessWidget {
  final Widget? icon;
  final String title;
  final String? text;
  final List<Widget> children;

  const _StepContent({
    this.icon,
    required this.title,
    this.text,
    this.children = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (icon != null) ...[
            Center(child: icon),
            const SizedBox(height: 24),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (text != null) ...[
            const SizedBox(height: 12),
            Text(
              text!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
          if (children.isNotEmpty) ...[const SizedBox(height: 24), ...children],
        ],
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep();

  @override
  Widget build(BuildContext context) {
    return _StepContent(
      icon: OpenshelfLogoIcon(
        size: 80,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: context.l10n.onboardingWelcomeTitle,
      text:
          '${context.l10n.onboardingWelcomeSub}\n\n${context.l10n.onboardingWelcomeBody}',
    );
  }
}

/// Bring an existing library in, with the same importers as Settings.
class _LibraryStep extends ConsumerWidget {
  final void Function(bool, [String?]) onLoading;
  const _LibraryStep({required this.onLoading});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final count = ref.watch(allBooksProvider).value?.length ?? 0;

    Widget source(
      IconData icon,
      String title,
      String subtitle,
      Future<void> Function() onTap,
    ) => Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );

    return _StepContent(
      icon: Icon(
        Icons.download_outlined,
        size: 64,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.onboardingLibraryTitle,
      text: l10n.onboardingLibraryText,
      children: [
        source(
          Icons.shelves,
          l10n.dataManagementOpenShelf,
          l10n.dataManagementRestoreBackup,
          () => ImportController.importNative(context, ref, onLoading),
        ),
        source(
          Icons.star_outline,
          l10n.dataManagementGoodreads,
          l10n.dataManagementImportHint(l10n.dataManagementGoodreads),
          () => ImportController.importGoodreads(context, ref, onLoading),
        ),
        source(
          Icons.account_balance_outlined,
          l10n.dataManagementLibraryThing,
          l10n.dataManagementImportHintJson(l10n.dataManagementLibraryThing),
          () => ImportController.importLibraryThing(context, ref, onLoading),
        ),
        source(
          Icons.bookmark_outline,
          l10n.dataManagementBookshelf,
          l10n.dataManagementImportHint(l10n.dataManagementBookshelf),
          () => ImportController.importBookshelf(context, ref, onLoading),
        ),
        const SizedBox(height: 8),
        Text(
          count == 0
              ? l10n.onboardingLibraryEmpty
              : l10n.onboardingLibraryCount(count),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: count == 0
                ? Theme.of(context).colorScheme.outline
                : Theme.of(context).colorScheme.primary,
            fontWeight: count == 0 ? null : FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// Where book data comes from, and the optional Google Books key.
class _SourcesStep extends ConsumerWidget {
  const _SourcesStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final apiKey = ref.watch(
      appSettingsProvider.select((s) => s.googleBooksApiKey),
    );

    Widget provider(String name, String text) => ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.travel_explore_outlined),
      title: Text(name),
      subtitle: Text(text),
    );

    return _StepContent(
      icon: Icon(
        Icons.travel_explore,
        size: 64,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.onboardingSourcesTitle,
      text: l10n.onboardingSourcesText,
      children: [
        provider('Open Library', l10n.onboardingSourceOpenLibrary),
        provider('Google Books', l10n.onboardingSourceGoogleBooks),
        provider('Inventaire.io', l10n.onboardingSourceInventaire),
        const SizedBox(height: 12),
        GoogleBooksApiKeyCard(
          currentKey: apiKey,
          onSave: (key) =>
              ref.read(appSettingsProvider.notifier).setGoogleBooksApiKey(key),
        ),
      ],
    );
  }
}

class _AppearanceStep extends ConsumerWidget {
  const _AppearanceStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final label = Theme.of(context).textTheme.titleSmall;
    final seedColor = ref.watch(appSettingsProvider.select((s) => s.seedColor));
    return _StepContent(
      icon: Icon(
        Icons.palette_outlined,
        size: 64,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.onboardingAppearanceTitle,
      text: l10n.onboardingAppearanceText,
      children: [
        Text(l10n.settingsLanguage, style: label),
        const SizedBox(height: 8),
        const LanguageDropdown(),
        const SizedBox(height: 24),
        Text(l10n.settingsThemeMode, style: label),
        const SizedBox(height: 8),
        const ThemeModeSelector(),
        const SizedBox(height: 24),
        Text(l10n.settingsAccentColor, style: label),
        const SizedBox(height: 4),
        Text(
          l10n.settingsAccentColorHint,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.outline),
        ),
        const SizedBox(height: 12),
        AppColorPicker(
          selectedColor: seedColor,
          circleSize: 36,
          spacing: 10,
          onColorSelected: (color) {
            if (color != null) ref.read(appSettingsProvider.notifier).setSeedColor(color);
          },
        ),
      ],
    );
  }
}

class _DoneStep extends ConsumerWidget {
  const _DoneStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tipsOn = ref.watch(tipsControllerProvider.select((s) => s.enabled));
    return _StepContent(
      icon: Icon(
        Icons.check_circle_outline,
        size: 64,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.onboardingDoneTitle,
      text: l10n.onboardingDoneText,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: SwitchListTile(
            value: tipsOn,
            onChanged: (v) =>
                ref.read(tipsControllerProvider.notifier).setEnabled(v),
            title: Text(l10n.onboardingTipsSwitch),
            subtitle: Text(l10n.onboardingTipsSwitchSub),
          ),
        ),
      ],
    );
  }
}
