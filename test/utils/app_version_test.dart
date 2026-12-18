import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:openshelf/utils/app_version.dart';

void main() {
  test('kAppVersion matches the version in pubspec.yaml', () {
    final line = File(
      'pubspec.yaml',
    ).readAsLinesSync().firstWhere((l) => l.startsWith('version:'));
    final pubspec = line.substring('version:'.length).trim().split('+').first;
    expect(
      kAppVersion,
      pubspec,
      reason: 'update kAppVersion when bumping the version',
    );
  });

  group('compareVersions', () {
    test('orders numerically, not as text', () {
      expect(compareVersions('1.10.0', '1.9.0'), greaterThan(0));
      expect(compareVersions('1.6.0', '1.6.1'), lessThan(0));
    });

    test('ignores the build number and missing parts', () {
      expect(compareVersions('1.6.0+11', '1.6.0'), 0);
      expect(compareVersions('1.6', '1.6.0'), 0);
    });
  });
}
