import 'package:flutter/services.dart';

/// Decimals of the currency in use, kept up to date by `AppSettingsController`:
/// 2 for the euro, 0 for the yen, 3 for the Kuwaiti dinar.
int currencyDecimals = 2;

/// An amount as shown on screen, without currency (`14.50`, or `1500` in yen).
String formatAmount(double value) => value.toStringAsFixed(currencyDecimals);

/// Formats a positive integer digit string by inserting `.` as the thousands
/// separator (e.g. `1000` -> `1.000`, `1250000` -> `1.250.000`).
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

/// Formats a numeric amount for European-style text inputs using `.` for
/// thousands and `,` for decimals (`1000.0` -> `"1.000"`, `1250.5` -> `"1.250,50"`).
String formatEuroAmountInput(double value, {bool allowDecimals = true}) {
  if (value <= 0) return '';
  final bool isWhole = value.truncateToDouble() == value ||
      !allowDecimals ||
      currencyDecimals == 0;
  if (isWhole) {
    return formatThousandsDigits(value.round().toString());
  }
  final String fixed = formatAmount(value);
  final List<String> parts = fixed.split('.');
  return '${formatThousandsDigits(parts[0])},${parts[1]}';
}

/// Parses a European-formatted monetary string (`.` thousands, `,` decimals)
/// into a `double` (e.g. `"1.250,50"` -> `1250.5`, `"1.000"` -> `1000.0`).
double? parseEuroAmount(String raw) {
  final String trimmed = raw.trim();
  if (trimmed.isEmpty) return null;
  final String normalized = trimmed.replaceAll('.', '').replaceAll(',', '.');
  return double.tryParse(normalized);
}

/// Live input formatter for European monetary amounts:
/// - Automatically inserts `.` thousands separators as soon as values exceed `999`
///   (`1000` -> `1.000`, `12500` -> `12.500`).
/// - Uses `,` as the decimal separator (as many decimals as the currency has).
/// - Automatically converts a newly typed `.` on decimal keypads lacking a comma
///   key (such as the iOS numeric keypad) into a `,` decimal separator.
class EuroAmountInputFormatter extends TextInputFormatter {
  const EuroAmountInputFormatter({
    this._allowDecimals = true,
    this.maxIntegerDigits = 12,
  });

  final bool _allowDecimals;
  bool get allowDecimals => _allowDecimals && currencyDecimals > 0;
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

    // If the user just typed a new '.' (e.g. on a numeric keypad exposing only '.')
    // and no decimal comma exists yet, convert that '.' into a decimal ','.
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

    // Count how many significant characters (digits + first comma) precede the caret.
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

    // Extract integer digits and optional fractional digits (after the first comma).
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
    if (decDigits.length > currencyDecimals) {
      decDigits = decDigits.substring(0, currencyDecimals);
    }

    // Strip redundant leading zeros ("00" -> "0", "05" -> "5").
    if (intDigits.length > 1) {
      final String stripped = intDigits.replaceFirst(RegExp(r'^0+'), '');
      intDigits = stripped.isEmpty ? '0' : stripped;
    }

    // Leading ',' expands to "0,".
    if (commaIdx >= 0 && intDigits.isEmpty) {
      intDigits = '0';
      if (significantBeforeCursor == 1) {
        significantBeforeCursor = 2; // place caret after "0,"
      }
    }

    if (intDigits.isEmpty && commaIdx < 0) {
      return const TextEditingValue();
    }

    final String formattedInt = formatThousandsDigits(intDigits);
    final String formatted =
        commaIdx >= 0 ? '$formattedInt,$decDigits' : formattedInt;

    // Remap the caret position to the matching logical character offset.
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
