import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import 'currency_data.dart';

@immutable
class AppCurrency {
  const AppCurrency({
    required this.code,
    required this.symbol,
    required this.decimals,
    required this.perEuro,
    required this.countries,
  });

  /// ISO 4217 code: several currencies share the same symbol.
  final String code;
  final String symbol;
  final int decimals;

  /// Units for one euro when the app was released. It only sizes the income
  /// slider: amounts are never converted.
  final double perEuro;

  /// Countries using it, as ISO 3166 codes. The first one gives the flag.
  final List<String> countries;

  /// Step of the income slider: about 50 euros, as 1, 2 or 5 followed by zeros.
  double get incomeStep {
    final double raw = 50 * perEuro;
    final double unit =
        math.pow(10, (math.log(raw) / math.ln10).floor()).toDouble();
    final double lead = raw / unit;
    return unit * (lead < 1.5 ? 1 : lead < 3.5 ? 2 : lead < 7.5 ? 5 : 10);
  }

  /// End of the income slider: about 6,000 euros, with two significant digits.
  double get incomeMax {
    final double raw = 6000 * perEuro;
    final double unit =
        math.pow(10, (math.log(raw) / math.ln10).floor() - 1).toDouble();
    return (raw / unit).round() * unit;
  }

  /// The amount in this currency closest to [euros], on a slider step.
  double fromEuros(double euros) =>
      (euros * perEuro / incomeStep).round() * incomeStep;

  /// Flag emoji: each letter becomes its "regional indicator" character.
  String get flag => String.fromCharCodes(
    countries.first.codeUnits.map((int c) => 0x1F1E6 + c - 0x41),
  );

  String name(String languageCode) {
    final String raw =
        (kCurrencyNames[languageCode] ?? kCurrencyNames['en']!)[code]!;
    return raw[0].toUpperCase() + raw.substring(1);
  }

  /// The country, or the list of countries, to show under the name.
  String countryNames(String languageCode) {
    final Map<String, String> names =
        kCountryNames[languageCode] ?? kCountryNames['en']!;
    return countries.map((String c) => names[c]!).join(', ');
  }
}

/// The most common ones, shown before the alphabetical list.
const List<String> kCommonCurrencyCodes = <String>[
  'EUR', 'USD', 'GBP', 'CHF', 'JPY', 'CNY', 'INR', 'BRL', 'CAD', 'AUD', //
];

final List<AppCurrency> kCurrencies = <AppCurrency>[
  for (final (String, String, int, double, String) row in kCurrencyRows)
    AppCurrency(
      code: row.$1,
      symbol: row.$2,
      decimals: row.$3,
      perEuro: row.$4,
      countries: row.$5.split(' '),
    ),
];

final Map<String, AppCurrency> _byCode = <String, AppCurrency>{
  for (final AppCurrency c in kCurrencies) c.code: c,
};

/// The saved currency. Up to 0.4.4 only the symbol was stored, and the four
/// currencies available then come first in the list.
AppCurrency resolveCurrency({String? code, String? symbol}) =>
    _byCode[code] ??
    kCurrencies.firstWhere(
      (AppCurrency c) => c.symbol == symbol,
      orElse: () => kCurrencies.first,
    );

/// Currencies matching [query] by code, symbol, name or country. Names are
/// searched in the app language and in English.
List<AppCurrency> searchCurrencies(String query, String languageCode) {
  final List<AppCurrency> sorted = List<AppCurrency>.of(kCurrencies)
    ..sort(
      (AppCurrency a, AppCurrency b) =>
          _plain(a.name(languageCode)).compareTo(_plain(b.name(languageCode))),
    );
  final String q = _plain(query.trim());
  if (q.isEmpty) return sorted;

  int rank(AppCurrency c) {
    if (c.code.toLowerCase() == q || c.symbol.toLowerCase() == q) return 0;
    final String name = _plain(c.name(languageCode));
    if (name.startsWith(q) || c.code.toLowerCase().startsWith(q)) return 1;
    final String rest = _plain(
      '$name|${c.countryNames(languageCode)}|${c.name('en')}|${c.countryNames('en')}',
    );
    if (RegExp('(^|[^a-z])${RegExp.escape(q)}').hasMatch(rest)) return 2;
    return rest.contains(q) ? 3 : -1;
  }

  return <AppCurrency>[
    for (int r = 0; r <= 3; r++)
      ...sorted.where((AppCurrency c) => rank(c) == r),
  ];
}

/// Lowercase and without accents, so "perù" and "peru" match.
String _plain(String text) {
  const String from = 'àáâãäåçèéêëìíîïñòóôõöùúûüýÿ’';
  const String to = "aaaaaaceeeeiiiinooooouuuuyy'";
  final StringBuffer out = StringBuffer();
  for (final String ch in text.toLowerCase().split('')) {
    final int i = from.indexOf(ch);
    out.write(i < 0 ? ch : to[i]);
  }
  return out.toString();
}
