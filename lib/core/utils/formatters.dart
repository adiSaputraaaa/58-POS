import 'date_utils.dart';
import 'number_utils.dart';

export 'date_utils.dart';
export 'input_formatters.dart';
export 'number_utils.dart';

/// Backward-compatible facade delegating to [AppDateUtils] and [AppNumberUtils].
class Formatters {
  const Formatters._();

  static String rupiah(num? value) => AppNumberUtils.rupiah(value);

  static String thousands(num? value, {bool emptyIfZero = false}) =>
      AppNumberUtils.thousands(value, emptyIfZero: emptyIfZero);

  static String dateTime(Object? value) => AppDateUtils.formatDateTime(value);

  static String dateOnly(Object? value) => AppDateUtils.formatDate(value);

  static String fullDate(Object? value) => AppDateUtils.formatFullDate(value);

  static String timeOnly(Object? value) => AppDateUtils.formatTime(value);

  static String relativeDate(Object? value) => AppDateUtils.relative(value);

  static String isoDate(DateTime date) => AppDateUtils.toApiDate(date);

  static String number(num? value) => AppNumberUtils.number(value);

  static double parseDouble(String? input, {double fallback = 0}) =>
      AppNumberUtils.parseDouble(input, fallback: fallback);

  static int parseInt(String? input, {int fallback = 0}) =>
      AppNumberUtils.parseInt(input, fallback: fallback);
}
