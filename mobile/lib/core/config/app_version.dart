/// Version of the app, the only place in the code where it is written.
///
/// To change it run `dart run tool/set_version.dart 0.5.2 22`, which also
/// updates `pubspec.yaml`, `version.json` and the README. A test checks that
/// they all agree.
class AppVersion {
  AppVersion._();

  static const String name = '0.6.1';
  static const int build = 24;

  /// `v0.5.1`
  static const String tag = 'v$name';

  /// `v0.5.1 (build 21)`
  static const String full = '$tag (build $build)';
}
