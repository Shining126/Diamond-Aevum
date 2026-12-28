/// Target distribution channel for Android builds:
/// - [AndroidDistributionChannel.standalone]: Direct APK distribution (e.g. GitHub Releases)
///   with built-in version checks, HTTPS download, and native package installation.
/// - [AndroidDistributionChannel.playstore]: Google Play Store distribution; hides the
///   standalone APK downloader in Settings and displays an informational store alert.
enum AndroidDistributionChannel {
  standalone,
  playstore,
}

class AppDistribution {
  AppDistribution._();

  /// Compile-time build variable (`ANDROID_DISTRIBUTION`).
  ///
  /// **Usage:**
  /// - Google Play Store App Bundle:
  ///   `flutter build appbundle --release --dart-define=ANDROID_DISTRIBUTION=playstore`
  /// - Standalone APK (default):
  ///   `flutter build apk --release --dart-define=ANDROID_DISTRIBUTION=standalone`
  static const String rawBuildChannel = String.fromEnvironment(
    'ANDROID_DISTRIBUTION',
    defaultValue: 'standalone',
  );

  static AndroidDistributionChannel get buildChannel =>
      rawBuildChannel.trim().toLowerCase() == 'playstore'
          ? AndroidDistributionChannel.playstore
          : AndroidDistributionChannel.standalone;

  static bool get isPlayStoreBuildByDefault =>
      buildChannel == AndroidDistributionChannel.playstore;
}
