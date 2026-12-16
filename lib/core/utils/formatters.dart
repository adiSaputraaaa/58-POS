import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final DateFormat _dateTime = DateFormat('dd MMM yyyy, HH:mm');
  static final DateFormat _dateOnly = DateFormat('dd MMM yyyy');
  static final DateFormat _isoDate = DateFormat('yyyy-MM-dd');

  static String rupiah(num? value) => _currency.format(value ?? 0);

  static String dateTime(String? iso) {
    if (iso == null || iso.isEmpty) {
      return '-';
    }
    final parsed = DateTime.tryParse(iso);
    if (parsed == null) {
      return iso;
    }
    return _dateTime.format(parsed.toLocal());
  }

  static String dateOnly(String? iso) {
    if (iso == null || iso.isEmpty) {
      return '-';
    }
    final parsed = DateTime.tryParse(iso);
    if (parsed == null) {
      return iso;
    }
    return _dateOnly.format(parsed.toLocal());
  }

  static String isoDate(DateTime date) => _isoDate.format(date);

  static String number(num? value) {
    final v = value ?? 0;
    if (v == v.roundToDouble()) {
      return v.toInt().toString();
    }
    return v.toStringAsFixed(2);
  }
}
