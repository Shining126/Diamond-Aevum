import 'dart:convert';
import 'dart:io';

import 'package:diamond_aevum/core/config/app_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the version is the same everywhere', () {
    const String both = '${AppVersion.name}+${AppVersion.build}';
    expect(File('pubspec.yaml').readAsStringSync(), contains('version: $both\n'));

    final Map<String, dynamic> root =
        jsonDecode(File('../version.json').readAsStringSync())
            as Map<String, dynamic>;
    final Map<String, dynamic> mobile =
        (root['components'] as Map<String, dynamic>)['mobile']
            as Map<String, dynamic>;
    expect(root['version'], AppVersion.name);
    expect(mobile['version'], AppVersion.name);
    expect(root['buildNumber'], AppVersion.build);
    expect(
      mobile['androidDownloadUrl'],
      endsWith(
        '/${AppVersion.tag}/Diamond-Aevum-${AppVersion.tag}-android.apk',
      ),
    );

    final String readme = File('../README.md').readAsStringSync();
    expect(readme, contains('version-${AppVersion.name}%2B${AppVersion.build}'));
    expect(readme, contains('(v$both)'));
  });

  test('no text of the app repeats it', () {
    for (final FileSystemEntity f in Directory('lib/l10n').listSync()) {
      if (f is File && f.path.endsWith('.arb')) {
        expect(f.readAsStringSync(), isNot(contains(AppVersion.name)));
      }
    }
  });
}
