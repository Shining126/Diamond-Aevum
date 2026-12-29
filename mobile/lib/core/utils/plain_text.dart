const Map<String, String> _plainLetters = <String, String>{
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', 'ă': 'a', //
  'ą': 'a', 'ç': 'c', 'ć': 'c', 'č': 'c', 'è': 'e', 'é': 'e', 'ê': 'e',
  'ë': 'e', 'ę': 'e', 'ě': 'e', 'ğ': 'g', 'ì': 'i', 'í': 'i', 'î': 'i',
  'ï': 'i', 'ı': 'i', 'ł': 'l', 'ñ': 'n', 'ń': 'n', 'ò': 'o', 'ó': 'o',
  'ô': 'o', 'õ': 'o', 'ö': 'o', 'ő': 'o', 'ř': 'r', 'ś': 's', 'š': 's',
  'ş': 's', 'ș': 's', 'ß': 'ss', 'ţ': 't', 'ț': 't', 'ù': 'u', 'ú': 'u',
  'û': 'u', 'ü': 'u', 'ű': 'u', 'ý': 'y', 'ÿ': 'y', 'ź': 'z', 'ż': 'z',
  'ž': 'z', '’': "'", 'ё': 'е', 'ά': 'α', 'έ': 'ε', 'ή': 'η', 'ί': 'ι',
  'ϊ': 'ι', 'ΐ': 'ι', 'ό': 'ο', 'ύ': 'υ', 'ϋ': 'υ', 'ΰ': 'υ', 'ώ': 'ω',
  'ς': 'σ', //
};

/// Lowercase and without accents, so "Perù" and "peru" match.
String plainText(String text) {
  final StringBuffer out = StringBuffer();
  for (final int rune in text.toLowerCase().runes) {
    // Accents written as separate characters.
    if (rune >= 0x300 && rune <= 0x36F) continue;
    final String ch = String.fromCharCode(rune);
    out.write(rune < 0x80 ? ch : _plainLetters[ch] ?? ch);
  }
  return out.toString();
}
