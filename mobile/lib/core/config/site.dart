/// The developer's website, which receives the feedback and the daily count of
/// active users. This is the only place where its address is written.
class Site {
  Site._();

  static const String _testAddress = String.fromEnvironment('SITE_URL');

  /// Another address given while developing:
  /// `flutter run --dart-define=SITE_URL=http://10.0.2.2:8000`
  static const bool isTest = _testAddress != '';

  static const String _address = isTest
      ? _testAddress
      : 'https://portfolio.stefanopislaru.com';

  /// For those who cannot or do not want to use the form.
  static const String email = 'app@stefanopislaru.com';

  /// Name of this app on the website.
  static const String product = 'diamond-aevum';

  static final Uri feedback = Uri.parse('$_address/api/feedback');
  static final Uri usage = Uri.parse('$_address/api/usage');
}
