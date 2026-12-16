import 'package:intl/intl.dart';

/// Global utility for parsing and formatting dates & times consistently.
class AppDateUtils {
  const AppDateUtils._();

  static const String _locale = 'id_ID';

  static DateFormat _safeFormat(String pattern) {
    try {
      return DateFormat(pattern, _locale);
    } catch (_) {
      return DateFormat(pattern);
    }
  }

  /// Parses a [DateTime] or ISO-8601 [String] into a local [DateTime].
  static DateTime? parse(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is DateTime) {
      return value.toLocal();
    }
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) {
        return null;
      }
      return DateTime.tryParse(trimmed)?.toLocal();
    }
    return null;
  }

  /// Formats as `17 Des 2026, 00:45`.
  static String formatDateTime(Object? value, {String fallback = '-'}) {
    final parsed = parse(value);
    if (parsed == null) {
      return value is String && value.isNotEmpty ? value : fallback;
    }
    return _safeFormat('dd MMM yyyy, HH:mm').format(parsed);
  }

  /// Formats as `17 Des 2026`.
  static String formatDate(Object? value, {String fallback = '-'}) {
    final parsed = parse(value);
    if (parsed == null) {
      return value is String && value.isNotEmpty ? value : fallback;
    }
    return _safeFormat('dd MMM yyyy').format(parsed);
  }

  /// Formats as `Kamis, 17 Desember 2026`.
  static String formatFullDate(Object? value, {String fallback = '-'}) {
    final parsed = parse(value);
    if (parsed == null) {
      return value is String && value.isNotEmpty ? value : fallback;
    }
    return _safeFormat('EEEE, dd MMMM yyyy').format(parsed);
  }

  /// Formats as `00:45`.
  static String formatTime(Object? value, {String fallback = '-'}) {
    final parsed = parse(value);
    if (parsed == null) {
      return fallback;
    }
    return _safeFormat('HH:mm').format(parsed);
  }

  /// Formats a [DateTime] as `yyyy-MM-dd` for backend query parameters.
  static String toApiDate(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  /// Nullable variant of [toApiDate].
  static String? toApiDateNullable(DateTime? date) =>
      date != null ? toApiDate(date) : null;

  /// Human-readable Indonesian relative time (`Baru saja`, `5 menit lalu`, etc.).
  static String relative(Object? value, {String fallback = '-'}) {
    final parsed = parse(value);
    if (parsed == null) {
      return fallback;
    }
    final diff = DateTime.now().difference(parsed);
    if (diff.isNegative || diff.inSeconds < 60) {
      return 'Baru saja';
    }
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} menit lalu';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours} jam lalu';
    }
    if (diff.inDays == 1) {
      return 'Kemarin, ${formatTime(parsed)}';
    }
    if (diff.inDays < 7) {
      return '${diff.inDays} hari lalu';
    }
    return formatDate(parsed);
  }
}
