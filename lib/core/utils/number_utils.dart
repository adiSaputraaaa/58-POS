import 'package:intl/intl.dart';

/// Global utility for formatting and parsing Indonesian numbers & currency.
class AppNumberUtils {
  const AppNumberUtils._();

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final NumberFormat _integer = NumberFormat('#,##0', 'id_ID');
  static final NumberFormat _decimal = NumberFormat('#,##0.##', 'id_ID');

  /// Formats a number as Indonesian Rupiah (e.g., `Rp 15.000`).
  static String rupiah(num? value, {bool withSymbol = true}) {
    final v = value ?? 0;
    return withSymbol ? _currency.format(v) : _integer.format(v.round());
  }

  /// Formats a number with Indonesian dot thousands separator (`1000` -> `1.000`).
  ///
  /// Returns an empty string when [emptyIfZero] is `true` and the value is 0.
  static String thousands(num? value, {bool emptyIfZero = false}) {
    final v = value ?? 0;
    if (emptyIfZero && v == 0) {
      return '';
    }
    return _integer.format(v.round());
  }

  /// Formats integer cleanly (`1.000`) or up to 2 decimal places (`12,5`).
  static String number(num? value) {
    final v = value ?? 0;
    if (v == v.roundToDouble()) {
      return _integer.format(v.toInt());
    }
    return _decimal.format(v);
  }

  /// Formats large numbers compactly in Indonesian (`1,5 rb`, `2,3 jt`, `1,2 M`).
  static String compact(num? value) {
    final v = (value ?? 0).toDouble();
    final abs = v.abs();
    final sign = v < 0 ? '-' : '';
    if (abs >= 1e9) {
      return '$sign${_decimal.format(abs / 1e9)} M';
    }
    if (abs >= 1e6) {
      return '$sign${_decimal.format(abs / 1e6)} jt';
    }
    if (abs >= 1e3) {
      return '$sign${_decimal.format(abs / 1e3)} rb';
    }
    return number(v);
  }

  /// Parses formatted Indonesian currency/number input into a [double].
  ///
  /// Examples:
  /// - `'1.000'` -> `1000.0`
  /// - `'Rp 25.500'` -> `25500.0`
  /// - `''` -> [fallback]
  static double parseDouble(String? input, {double fallback = 0}) {
    if (input == null) {
      return fallback;
    }
    final cleaned = input.replaceAll(RegExp(r'[^0-9,-]'), '').replaceAll(',', '.');
    if (cleaned.isEmpty || cleaned == '-') {
      return fallback;
    }
    return double.tryParse(cleaned) ?? fallback;
  }

  /// Parses formatted Indonesian integer input into an [int].
  ///
  /// Examples:
  /// - `'1.000'` -> `1000`
  /// - `'12.500'` -> `12500`
  static int parseInt(String? input, {int fallback = 0}) {
    if (input == null) {
      return fallback;
    }
    final digits = input.replaceAll(RegExp(r'[^0-9-]'), '');
    if (digits.isEmpty || digits == '-') {
      return fallback;
    }
    return int.tryParse(digits) ?? fallback;
  }
}
