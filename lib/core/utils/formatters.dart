import 'package:intl/intl.dart';

/// Centralised formatting helpers so currency/date rendering stays consistent
/// across every screen. Never format money/dates ad-hoc inside widgets.
class Formatters {
  Formatters._();

  static final NumberFormat _amount = NumberFormat('#,##0.##');
  static final NumberFormat _whole = NumberFormat('#,##0');

  /// Formats [value] as `PKR 11,000` using the provided [symbol].
  static String currency(num? value, {String symbol = 'PKR'}) {
    final v = value ?? 0;
    return '$symbol ${_amount.format(v)}';
  }

  static String number(num? value) => _whole.format(value ?? 0);

  /// e.g. `07 Jul 2026`
  static String date(DateTime? date) =>
      date == null ? '-' : DateFormat('dd MMM yyyy').format(date);

  /// e.g. `07 Jul 2026, 07:51 PM`
  static String dateTime(DateTime? date) =>
      date == null ? '-' : DateFormat('dd MMM yyyy, hh:mm a').format(date);

  /// e.g. `June 2026`
  static String monthLong(DateTime date) =>
      DateFormat('MMMM yyyy').format(date);

  /// e.g. `Jun 2026`
  static String monthShort(DateTime date) =>
      DateFormat('MMM yyyy').format(date);

  /// Token used inside receipt numbers, e.g. `JUN2026`.
  static String receiptMonthToken(DateTime date) =>
      DateFormat('MMMyyyy').format(date).toUpperCase();
}

/// Date helpers for normalising billing months to the first day of the month.
class DateUtilsX {
  DateUtilsX._();

  /// Returns the first day of [date]'s month at midnight — the canonical form
  /// stored in the `month` columns so equality comparisons are reliable.
  static DateTime firstOfMonth(DateTime date) => DateTime(date.year, date.month);

  /// First day of the month *after* [month]. Useful for `< end` range queries.
  static DateTime firstOfNextMonth(DateTime month) =>
      DateTime(month.year, month.month + 1);

  static DateTime currentMonth() => firstOfMonth(DateTime.now());
}
