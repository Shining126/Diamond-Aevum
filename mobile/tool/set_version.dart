// Writes a new version everywhere it is needed. From `mobile/`:
//
//   dart run tool/set_version.dart 0.5.2 22
import 'dart:io';

void main(List<String> args) {
  if (args.length != 2 ||
      !RegExp(r'^\d+\.\d+\.\d+$').hasMatch(args[0]) ||
      !RegExp(r'^\d+$').hasMatch(args[1])) {
    stderr.writeln('usage: dart run tool/set_version.dart <x.y.z> <build>');
    exit(64);
  }
  final String name = args[0];
  final String build = args[1];
  const String any = r'\d+\.\d+\.\d+';

  _replace('lib/core/config/app_version.dart', <RegExp, String>{
    RegExp("(?<=name = ')$any"): name,
    RegExp(r'(?<=build = )\d+'): build,
  });
  _replace('pubspec.yaml', <RegExp, String>{
    RegExp('(?<=^version: )$any\\+\\d+', multiLine: true): '$name+$build',
  });
  _replace('../version.json', <RegExp, String>{
    // The one at the top and the one of the mobile app, not the desktop one.
    RegExp('(?<="version": ")(?!0\\.0\\.0")$any'): name,
    RegExp(r'(?<="buildNumber": )[1-9]\d*'): build,
    RegExp('(?<=/download/v)$any(?=/Diamond)'): name,
    RegExp('(?<=Diamond-Aevum-v)$any(?=-android)'): name,
  });
  _replace('../README.md', <RegExp, String>{
    RegExp('(?<=badge/version-)$any%2B\\d+'): '$name%2B$build',
    RegExp('(?<=Version )$any\\+\\d+'): '$name+$build',
    RegExp('(?<=manifest \\(v)$any\\+\\d+'): '$name+$build',
  });
  stdout.writeln('v$name (build $build)');
}

void _replace(String path, Map<RegExp, String> changes) {
  final File file = File(path);
  String text = file.readAsStringSync();
  changes.forEach((RegExp old, String value) {
    if (!old.hasMatch(text)) {
      stderr.writeln('$path: no match for ${old.pattern}');
      exit(1);
    }
    text = text.replaceAll(old, value);
  });
  file.writeAsStringSync(text);
}
