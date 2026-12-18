import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/app_settings_controller.dart';
import '../../../models/app_settings.dart';
import '../../../l10n/l10n_extension.dart';
import '../widgets/section_header.dart';
import '../../../widgets/google_books_api_key_card.dart';

class SearchSection extends ConsumerWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchServers = ref.watch(
      appSettingsProvider.select((s) => s.searchServers),
    );
    final disabledSearchServers = ref.watch(
      appSettingsProvider.select((s) => s.disabledSearchServers),
    );
    final googleBooksApiKey = ref.watch(
      appSettingsProvider.select((s) => s.googleBooksApiKey),
    );
    final controller = ref.read(appSettingsProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;

    final allServers = <BookSearchServer>[
      ...searchServers,
      ...disabledSearchServers,
    ];
    for (final s in BookSearchServer.values) {
      if (!allServers.contains(s)) {
        allServers.add(s);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(context.l10n.settingsSectionSearch),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.settingsSearchServer,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.settingsSearchServerHint,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                ),
                const SizedBox(height: 12),
                ReorderableListView(
                  buildDefaultDragHandles: false,
                  shrinkWrap: true,
                  onReorderStart: (index) => HapticFeedback.mediumImpact(),
                  onReorderItem: (oldIndex, newIndex) {
                    final list = List<BookSearchServer>.from(allServers);
                    final item = list.removeAt(oldIndex);
                    list.insert(newIndex, item);

                    final newActive = list
                        .where((s) => searchServers.contains(s))
                        .toList();
                    final newDisabled = list
                        .where((s) => !searchServers.contains(s))
                        .toList();

                    controller.setSearchServers(
                      newActive,
                      disabledServers: newDisabled,
                    );
                  },
                  children: allServers.asMap().entries.map((entry) {
                    final index = entry.key;
                    final server = entry.value;
                    final isEnabled = searchServers.contains(server);
                    final isOnlyActive = isEnabled && searchServers.length == 1;

                    return ListTile(
                      key: ValueKey(server),
                      contentPadding: EdgeInsets.zero,
                      leading: ReorderableDragStartListener(
                        index: index,
                        child: const Icon(Icons.drag_handle),
                      ),
                      title: Text(
                        _SearchServerHelper.label(context, server),
                        style: TextStyle(
                          color: isEnabled ? null : colorScheme.outline,
                        ),
                      ),
                      subtitle: Text(
                        _SearchServerHelper.url(server),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                      trailing: Switch.adaptive(
                        value: isEnabled,
                        onChanged: isOnlyActive
                            ? null
                            : (val) {
                                controller.toggleSearchServer(server, val);
                              },
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        GoogleBooksApiKeyCard(
          currentKey: googleBooksApiKey,
          onSave: (key) => controller.setGoogleBooksApiKey(key),
        ),
      ],
    );
  }
}

class _SearchServerHelper {
  static String label(BuildContext context, BookSearchServer server) {
    switch (server) {
      case BookSearchServer.openLibrary:
        return 'Open Library';
      case BookSearchServer.googleBooks:
        return 'Google Books';
      case BookSearchServer.inventaire:
        return 'Inventaire.io';
    }
  }

  static String url(BookSearchServer server) {
    switch (server) {
      case BookSearchServer.openLibrary:
        return 'openlibrary.org';
      case BookSearchServer.googleBooks:
        return 'books.googleapis.com';
      case BookSearchServer.inventaire:
        return 'inventaire.io';
    }
  }
}
