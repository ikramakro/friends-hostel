import '../constants/enums.dart';

/// The single source of truth for every monetary formula in the app.
///
/// UI and repositories must call these helpers instead of re-implementing the
/// arithmetic, so a change to the billing rules only ever happens in one place.
class BillingCalculator {
  BillingCalculator._();

  /// totalBill = rent + food + others + previousBalance - discount
  static double totalBill({
    required double rent,
    required double food,
    required double others,
    required double previousBalance,
    required double discount,
  }) {
    final total = rent + food + others + previousBalance - discount;
    return total < 0 ? 0 : total;
  }

  /// remaining = max(totalBill - received, 0)
  static double remaining(double totalBill, double received) {
    final rem = totalBill - received;
    return rem < 0 ? 0 : rem;
  }

  /// Any amount paid beyond the total bill (candidate advance balance).
  static double overpayment(double totalBill, double received) {
    final over = received - totalBill;
    return over < 0 ? 0 : over;
  }

  /// Paid when nothing remains, Unpaid when nothing received, else Partial.
  static PaymentStatus status(double totalBill, double received) {
    if (received <= 0) return PaymentStatus.unpaid;
    if (remaining(totalBill, received) <= 0) return PaymentStatus.paid;
    return PaymentStatus.partial;
  }
}
