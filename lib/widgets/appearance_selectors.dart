import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/app_settings_controller.dart';
import '../l10n/l10n_extension.dart';

/// App language picker (null = follow the system). Shared by Settings and
/// the first-launch onboarding.
class LanguageDropdown extends ConsumerWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeCode = ref.watch(
      appSettingsProvider.select((s) => s.locale?.toString()),
    );
    final controller = ref.read(appSettingsProvider.notifier);
    return DropdownButtonFormField<String>(
      initialValue: localeCode,
      isExpanded: true,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        isDense: true,
      ),
      items: [
        DropdownMenuItem(
          value: null,
          child: Text(context.l10n.settingsLanguageSystem),
        ),
        DropdownMenuItem(
          value: 'es',
          child: Text(context.l10n.settingsLanguageSpanish),
        ),
        DropdownMenuItem(
          value: 'en',
          child: Text(context.l10n.settingsLanguageEnglish),
        ),
        DropdownMenuItem(
          value: 'de',
          child: Text(context.l10n.settingsLanguageGerman),
        ),
        DropdownMenuItem(
          value: 'fr',
          child: Text(context.l10n.settingsLanguageFrench),
        ),
        DropdownMenuItem(
          value: 'it',
          child: Text(context.l10n.settingsLanguageItalian),
        ),
        DropdownMenuItem(
          value: 'ca',
          child: Text(context.l10n.settingsLanguageCatalan),
        ),
        DropdownMenuItem(
          value: 'pt',
          child: Text(context.l10n.settingsLanguagePortuguese),
        ),
        DropdownMenuItem(
          value: 'pt_BR',
          child: Text(context.l10n.settingsLanguagePortugueseBR),
        ),
        DropdownMenuItem(
          value: 'ru',
          child: Text(context.l10n.settingsLanguageRussian),
        ),
        DropdownMenuItem(
          value: 'zh',
          child: Text(context.l10n.settingsLanguageChinese),
        ),
      ],
      onChanged: (code) {
        if (code == null) {
          controller.setLocale(null);
        } else {
          final parts = code.split('_');
          controller.setLocale(
            parts.length > 1 ? Locale(parts[0], parts[1]) : Locale(parts[0]),
          );
        }
      },
    );
  }
}

/// Light / system / dark. On narrow screens only the icons are shown, so
/// the three segments never overflow (issue #5).
class ThemeModeSelector extends ConsumerWidget {
  const ThemeModeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appSettingsProvider.select((s) => s.themeMode));
    final controller = ref.read(appSettingsProvider.notifier);
    return LayoutBuilder(
      builder: (context, constraints) {
        final labels = constraints.maxWidth >= 320;
        return SegmentedButton<ThemeMode>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: ThemeMode.light,
              icon: const Icon(Icons.light_mode_outlined),
              label: labels ? Text(context.l10n.settingsThemeLight) : null,
              tooltip: labels ? null : context.l10n.settingsThemeLight,
            ),
            ButtonSegment(
              value: ThemeMode.system,
              icon: const Icon(Icons.brightness_auto_outlined),
              label: labels ? Text(context.l10n.settingsThemeSystem) : null,
              tooltip: labels ? null : context.l10n.settingsThemeSystem,
            ),
            ButtonSegment(
              value: ThemeMode.dark,
              icon: const Icon(Icons.dark_mode_outlined),
              label: labels ? Text(context.l10n.settingsThemeDark) : null,
              tooltip: labels ? null : context.l10n.settingsThemeDark,
            ),
          ],
          selected: {themeMode},
          onSelectionChanged: (s) => controller.setThemeMode(s.first),
        );
      },
    );
  }
}
