import 'package:flutter/services.dart';

/// Formatta un numero intero positivo inserendo il punto `.` come separatore
/// delle migliaia (es. `1000` -> `1.000`, `1250000` -> `1.250.000`).
String formatThousandsDigits(String rawDigits) {
  if (rawDigits.isEmpty) return '';
  final StringBuffer out = StringBuffer();
  final int len = rawDigits.length;
  for (int i = 0; i < len; i++) {
    if (i > 0 && (len - i) % 3 == 0) {
      out.write('.');
    }
    out.write(rawDigits[i]);
  }
  return out.toString();
}

/// Formatta un importo numerico per pre-compilare un campo di testo nel formato
/// europeo/italiano: punto `.` per le migliaia e virgola `,` per i decimali.
/// Esempi: `1000.0` -> `"1.000"`, `1250.5` -> `"1.250,50"`, `49.9` -> `"49,90"`.
String formatEuroAmountInput(double value, {bool allowDecimals = true}) {
  if (value <= 0) return '';
  final bool isWhole = value.truncateToDouble() == value || !allowDecimals;
  if (isWhole) {
    return formatThousandsDigits(value.round().toString());
  }
  final String fixed = value.toStringAsFixed(2);
  final List<String> parts = fixed.split('.');
  return '${formatThousandsDigits(parts[0])},${parts[1]}';
}

/// Interpreta una stringa formattata con punto `.` per le migliaia e virgola `,`
/// per i decimali (es. `"1.250,50"` -> `1250.5`, `"1.000"` -> `1000.0`).
double? parseEuroAmount(String raw) {
  final String trimmed = raw.trim();
  if (trimmed.isEmpty) return null;
  final String normalized = trimmed.replaceAll('.', '').replaceAll(',', '.');
  return double.tryParse(normalized);
}

/// Formatter in tempo reale per importi in stile europeo/italiano:
/// - Inserisce **automaticamente il punto `.` per le migliaia** appena si supera `999`
///   (`1000` -> `1.000`, `12500` -> `12.500`).
/// - Usa **la virgola `,` come separatore decimale** (max 2 cifre decimali).
/// - Se la tastiera del dispositivo digita un nuovo `.` (es. tastierino numerico
///   iOS senza virgola), lo converte automaticamente in `,` decimale.
class EuroAmountInputFormatter extends TextInputFormatter {
  const EuroAmountInputFormatter({
    this.allowDecimals = true,
    this.maxIntegerDigits = 9,
  });

  final bool allowDecimals;
  final int maxIntegerDigits;

  int _countChar(String text, String ch) {
    int count = 0;
    for (int i = 0; i < text.length; i++) {
      if (text[i] == ch) count++;
    }
    return count;
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String raw = newValue.text;
    int selectionEnd = newValue.selection.end.clamp(0, raw.length);

    if (raw.isEmpty) {
      return const TextEditingValue();
    }

    // Se l'utente ha appena digitato un nuovo punto '.' (es. tastierino numerico
    // che espone solo '.') e non c'è ancora la virgola decimale, trattalo come ','.
    if (allowDecimals && !oldValue.text.contains(',') && !raw.contains(',')) {
      final int oldDots = _countChar(oldValue.text, '.');
      final int newDots = _countChar(raw, '.');
      if (newDots > oldDots) {
        int dotIndex = selectionEnd - 1;
        if (dotIndex < 0 || dotIndex >= raw.length || raw[dotIndex] != '.') {
          dotIndex = raw.lastIndexOf('.');
        }
        if (dotIndex >= 0) {
          raw = '${raw.substring(0, dotIndex)},${raw.substring(dotIndex + 1)}';
        }
      }
    }

    // Conta quanti caratteri significativi (cifre + eventuale prima virgola) precedono il cursore.
    int significantBeforeCursor = 0;
    bool seenCommaBeforeCursor = false;
    for (int i = 0; i < selectionEnd; i++) {
      final int code = raw.codeUnitAt(i);
      final bool isDigit = code >= 48 && code <= 57;
      if (isDigit) {
        significantBeforeCursor++;
      } else if (allowDecimals && raw[i] == ',' && !seenCommaBeforeCursor) {
        seenCommaBeforeCursor = true;
        significantBeforeCursor++;
      }
    }

    // Estrai solo parte intera (cifre) e parte decimale (dopo la prima virgola).
    final int commaIdx = allowDecimals ? raw.indexOf(',') : -1;
    final String rawIntPart =
        commaIdx >= 0 ? raw.substring(0, commaIdx) : raw;
    final String rawDecPart =
        commaIdx >= 0 ? raw.substring(commaIdx + 1) : '';

    String intDigits = rawIntPart.replaceAll(RegExp(r'[^0-9]'), '');
    String decDigits = rawDecPart.replaceAll(RegExp(r'[^0-9]'), '');

    if (intDigits.length > maxIntegerDigits) {
      intDigits = intDigits.substring(0, maxIntegerDigits);
    }
    if (decDigits.length > 2) {
      decDigits = decDigits.substring(0, 2);
    }

    // Normalizza zeri iniziali superflui ("00" -> "0", "05" -> "5").
    if (intDigits.length > 1) {
      final String stripped = intDigits.replaceFirst(RegExp(r'^0+'), '');
      intDigits = stripped.isEmpty ? '0' : stripped;
    }

    // Se l'utente digita direttamente ',' -> "0,"
    if (commaIdx >= 0 && intDigits.isEmpty) {
      intDigits = '0';
      if (significantBeforeCursor == 1) {
        significantBeforeCursor = 2; // dopo "0,"
      }
    }

    if (intDigits.isEmpty && commaIdx < 0) {
      return const TextEditingValue();
    }

    final String formattedInt = formatThousandsDigits(intDigits);
    final String formatted =
        commaIdx >= 0 ? '$formattedInt,$decDigits' : formattedInt;

    // Rimappa la posizione del cursore sullo stesso indice logico (cifre + virgola).
    int newCursorOffset = 0;
    int seenSignificant = 0;
    while (newCursorOffset < formatted.length &&
        seenSignificant < significantBeforeCursor) {
      final String ch = formatted[newCursorOffset];
      if (ch != '.') {
        seenSignificant++;
      }
      newCursorOffset++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursorOffset),
    );
  }
}
