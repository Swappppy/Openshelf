// Builds the ARB files the app is generated from, with English as the
// fallback for anything a language hasn't translated yet.
//
// The translations in lib/l10n/ belong to Weblate, which writes untranslated
// strings as "" (and gen-l10n would show them as blank text) or leaves keys
// out (and gen-l10n would fall back to the Spanish template). This script
// copies every lib/l10n/app_*.arb into l10n_merged/, filling each empty or
// missing message from app_en.arb (or, failing that, from the Spanish
// template). l10n.yaml points gen-l10n at l10n_merged/, so Weblate's files
// are never touched.
//
// Run after changing or pulling translations:
//   dart run tool/l10n_fallback.dart && flutter gen-l10n
import 'dart:convert';
import 'dart:io';

const sourceDir = 'lib/l10n';
const outputDir = 'l10n_merged';
const templateLocale = 'es';
const fallbackLocale = 'en';

void main() {
  final files = Directory(sourceDir)
      .listSync()
      .whereType<File>()
      .where((f) => RegExp(r'app_\w+\.arb$').hasMatch(f.path))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  Map<String, dynamic> read(String locale) =>
      jsonDecode(File('$sourceDir/app_$locale.arb').readAsStringSync()) as Map<String, dynamic>;

  final template = read(templateLocale);
  final fallback = read(fallbackLocale);
  final messages = template.keys.where((k) => !k.startsWith('@')).toList();

  String? text(Map<String, dynamic> arb, String key) {
    final v = arb[key];
    return v is String && v.trim().isNotEmpty ? v : null;
  }

  final out = Directory(outputDir)..createSync(recursive: true);
  for (final old in out.listSync().whereType<File>().where((f) => f.path.endsWith('.arb'))) {
    old.deleteSync();
  }

  const encoder = JsonEncoder.withIndent('  ');
  for (final file in files) {
    final name = file.uri.pathSegments.last;
    final locale = name.substring('app_'.length, name.length - '.arb'.length);
    final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

    final Map<String, dynamic> merged;
    var filled = 0;
    if (locale == templateLocale) {
      // The template keeps its metadata (placeholders, descriptions).
      merged = Map.of(arb)..remove('@@locale');
    } else {
      merged = {};
      for (final key in messages) {
        final own = text(arb, key);
        if (own == null) filled++;
        merged[key] = own ?? text(fallback, key) ?? template[key];
      }
    }
    final content = {'@@locale': locale, ...merged};
    File('$outputDir/$name').writeAsStringSync('${encoder.convert(content)}\n');
    stdout.writeln('$name: ${messages.length - filled}/${messages.length} translated'
        '${filled > 0 ? ', $filled from $fallbackLocale' : ''}');
  }
}
