import 'formatters.dart';

/// Builds the human-facing business identifiers used across the app.
class IdGenerator {
  IdGenerator._();

  static String _seq(int n, {int pad = 4}) =>
      n.toString().padLeft(pad, '0');

  /// e.g. `STU-0001`
  static String student(int nextNumber) => 'STU-${_seq(nextNumber)}';

  /// e.g. `BILL-JUN2026-001`
  static String bill(DateTime month, int nextNumber) =>
      'BILL-${Formatters.receiptMonthToken(month)}-${_seq(nextNumber, pad: 3)}';

  /// e.g. `PAY-0001`
  static String payment(int nextNumber) => 'PAY-${_seq(nextNumber)}';

  /// e.g. `EXP-0001`
  static String expense(int nextNumber) => 'EXP-${_seq(nextNumber)}';

  /// e.g. `CMP-0001`
  static String complaint(int nextNumber) => 'CMP-${_seq(nextNumber)}';

  /// e.g. `INV-0001`
  static String inventory(int nextNumber) => 'INV-${_seq(nextNumber)}';

  /// Last numeric segment of a business id, e.g. `BILL-SEP2026-207` → 207.
  static int? trailingSequence(String id) {
    final dash = id.lastIndexOf('-');
    if (dash < 0 || dash == id.length - 1) return null;
    return int.tryParse(id.substring(dash + 1));
  }

  /// Slip number printed on a bill, e.g. `SLP-JUN2026-001`.
  static String slip(DateTime month, int nextNumber) =>
      'SLP-${Formatters.receiptMonthToken(month)}-${_seq(nextNumber, pad: 3)}';

  /// Receipt number: `{prefix}-{MMMYYYY}-{sequence}` e.g. `FR3-JUN2026-001`.
  static String receipt(String prefix, DateTime month, int nextNumber) =>
      '$prefix-${Formatters.receiptMonthToken(month)}-${_seq(nextNumber, pad: 3)}';
}
