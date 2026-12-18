/// Version of the running app, without the build number.
///
/// Kept by hand next to `version:` in pubspec.yaml (a test fails when they
/// drift apart), so the app needs no extra plugin to know its own version.
/// Used to decide whether the "What's new" sheet is due after an update.
const kAppVersion = '1.7.0';

/// Compares dotted versions numerically: negative when [a] is older than
/// [b], zero when equal, positive when newer. Missing parts count as 0 and
/// anything after a `+` or `-` is ignored (`1.6.0+11` == `1.6.0`).
int compareVersions(String a, String b) {
  List<int> parts(String v) => v
      .split(RegExp(r'[+-]'))
      .first
      .split('.')
      .map((p) => int.tryParse(p.trim()) ?? 0)
      .toList();
  final x = parts(a), y = parts(b);
  for (var i = 0; i < (x.length > y.length ? x.length : y.length); i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d;
  }
  return 0;
}
