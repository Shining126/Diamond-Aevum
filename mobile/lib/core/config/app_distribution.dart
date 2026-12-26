/// Canale di distribuzione della build Android:
/// - [AndroidDistributionChannel.standalone]: APK scaricata online (es. GitHub Releases),
///   con controllo, download e aggiornamento diretto in-app.
/// - [AndroidDistributionChannel.playstore]: build pubblicata su Google Play Store;
///   nasconde la sezione "Aggiornamenti app" nelle Impostazioni e mostra solo il
///   prompt informativo di sistema con il pulsante OK.
enum AndroidDistributionChannel {
  standalone,
  playstore,
}

class AppDistribution {
  AppDistribution._();

  /// Variabile di build compile-time (`ANDROID_DISTRIBUTION`).
  ///
  /// **Come attivarla in futuro per la versione Play Store:**
  /// - Da terminale / CI:
  ///   `flutter build appbundle --release --dart-define=ANDROID_DISTRIBUTION=playstore`
  /// - Per la versione scaricata online (default):
  ///   `flutter build apk --release --dart-define=ANDROID_DISTRIBUTION=standalone`
  /// - In alternativa puoi cambiare `defaultValue` qui sotto da `'standalone'` a `'playstore'`.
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
