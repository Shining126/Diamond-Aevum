import '../utils/plain_text.dart';
import 'currency_data.dart';

/// Languages of the app, each with the name its speakers use.
const Map<String, String> kAppLanguages = <String, String>{
  'de': 'Deutsch',
  'en': 'English',
  'es': 'Español',
  'fr': 'Français',
  'it': 'Italiano',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'ro': 'Română',
  'tr': 'Türkçe',
  'el': 'Ελληνικά',
  'ru': 'Русский',
  'uk': 'Українська',
};

/// Name of a language in another one, e.g. "Rumeno" for Romanian in Italian.
String languageNameIn(String code, String inLanguage) {
  final String name =
      (kLanguageNames[inLanguage] ?? kLanguageNames['en']!)[code]!;
  return name[0].toUpperCase() + name.substring(1);
}

/// Languages whose name contains [query], in the language itself, in the one
/// of the app or in English.
List<String> searchLanguages(String query, String inLanguage) {
  final String q = plainText(query.trim());
  return <String>[
    for (final MapEntry<String, String> l in kAppLanguages.entries)
      if (q.isEmpty ||
          l.key == q ||
          <String>[
            l.value,
            languageNameIn(l.key, inLanguage),
            languageNameIn(l.key, 'en'),
          ].any((String name) => plainText(name).contains(q)))
        l.key,
  ];
}
