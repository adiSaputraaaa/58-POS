import 'package:flutter/services.dart';

/// Input mask that formats integer digits with Indonesian dot thousand
/// separators as the user types (e.g., `1000` -> `1.000`, `1250000` -> `1.250.000`).
class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  const ThousandsSeparatorInputFormatter({
    this.separator = '.',
    this.maxDigits = 12,
  });

  final String separator;
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final rawText = newValue.text;
    if (rawText.isEmpty) {
      return const TextEditingValue();
    }

    // Count how many digits appeared before the user's cursor in the new value.
    final selectionEnd = newValue.selection.end.clamp(0, rawText.length);
    var digitsBeforeCursor = 0;
    for (var i = 0; i < selectionEnd; i++) {
      if (_isDigit(rawText.codeUnitAt(i))) {
        digitsBeforeCursor++;
      }
    }

    // Extract digits only and strip leading zeros (keep single '0').
    var digits = rawText.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue();
    }

    final originalLen = digits.length;
    digits = digits.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    final strippedLeadingZeros = originalLen - digits.length;
    digitsBeforeCursor = (digitsBeforeCursor - strippedLeadingZeros).clamp(
      0,
      digits.length,
    );

    if (digits.length > maxDigits) {
      digits = digits.substring(0, maxDigits);
      digitsBeforeCursor = digitsBeforeCursor.clamp(0, digits.length);
    }

    final formatted = formatDigits(digits, separator: separator);

    // Map digit count back to exact cursor offset in the formatted string.
    var cursorOffset = 0;
    var seenDigits = 0;
    while (cursorOffset < formatted.length && seenDigits < digitsBeforeCursor) {
      if (_isDigit(formatted.codeUnitAt(cursorOffset))) {
        seenDigits++;
      }
      cursorOffset++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: cursorOffset),
    );
  }

  /// Inserts [separator] every 3 digits from right to left.
  static String formatDigits(String digits, {String separator = '.'}) {
    if (digits.length <= 3) {
      return digits;
    }
    final buffer = StringBuffer();
    final remainder = digits.length % 3;
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (i - remainder) % 3 == 0) {
        buffer.write(separator);
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  static bool _isDigit(int codeUnit) => codeUnit >= 48 && codeUnit <= 57;
}

/// Reusable presets for `FTextField.inputFormatters`.
class AppInputFormatters {
  const AppInputFormatters._();

  /// Currency / numeric input mask (`1000` -> `1.000`).
  static List<TextInputFormatter> rupiah({int maxDigits = 12}) => [
    ThousandsSeparatorInputFormatter(maxDigits: maxDigits),
  ];

  /// Integer quantity / conversion input mask (`1000` -> `1.000`).
  static List<TextInputFormatter> integer({int maxDigits = 9}) => [
    ThousandsSeparatorInputFormatter(maxDigits: maxDigits),
  ];

  /// Digits only without thousand separators (e.g., phone numbers).
  static List<TextInputFormatter> digitsOnly({int? maxLength}) => [
    FilteringTextInputFormatter.digitsOnly,
    if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
  ];
}
