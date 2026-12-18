import 'package:flutter_test/flutter_test.dart';
import 'package:openshelf/models/whats_new.dart';
import 'package:openshelf/utils/app_version.dart';

void main() {
  const r15 = WhatsNewRelease('1.5.0', []);
  const r16 = WhatsNewRelease('1.6.0', []);
  const r17 = WhatsNewRelease('1.7.0', []);
  const all = [r15, r17, r16];

  List<String> since(String? last, String current, {String? installed}) => [
    for (final r in whatsNewSince(last, installed: installed, current: current, releases: all)) r.version,
  ];

  test('announces the versions after the last seen one, newest first', () {
    expect(since('1.5.0', '1.7.0'), ['1.7.0', '1.6.0']);
    expect(since('1.6.0', '1.7.0'), ['1.7.0']);
  });

  test('a patch without an entry announces nothing', () {
    expect(since('1.7.0', '1.7.1'), isEmpty);
  });

  test('never announces a version newer than the running one', () {
    expect(since('1.5.0', '1.6.0'), ['1.6.0']);
  });

  test('with nothing recorded, every version up to the running one', () {
    expect(since(null, '1.7.0'), ['1.7.0', '1.6.0', '1.5.0']);
  });

  test('a fresh install announces from the version it started with', () {
    expect(since(null, '1.6.0', installed: '1.6.0'), ['1.6.0']);
    expect(since(null, '1.7.0', installed: '1.6.0'), ['1.7.0', '1.6.0']);
    expect(since('1.6.0', '1.7.0', installed: '1.6.0'), ['1.7.0']);
  });

  test('the real list: newest first, unique, three to five items each', () {
    final versions = [for (final r in whatsNew) r.version];
    expect(versions.toSet().length, versions.length);
    for (var i = 1; i < whatsNew.length; i++) {
      expect(compareVersions(whatsNew[i - 1].version, whatsNew[i].version), greaterThan(0));
    }
    for (final r in whatsNew) {
      expect(r.items.length, inInclusiveRange(3, 5), reason: r.version);
    }
  });
}
