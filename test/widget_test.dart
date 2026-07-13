import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/utils/billing_calculator.dart';

void main() {
  group('BillingCalculator', () {
    test('totalBill applies the rent + food + others + previous - discount formula',
        () {
      final total = BillingCalculator.totalBill(
        rent: 11000,
        food: 6000,
        others: 500,
        previousBalance: 2000,
        discount: 1500,
      );
      expect(total, 18000);
    });

    test('totalBill never goes negative', () {
      final total = BillingCalculator.totalBill(
        rent: 1000,
        food: 0,
        others: 0,
        previousBalance: 0,
        discount: 5000,
      );
      expect(total, 0);
    });

    test('remaining is clamped at zero on overpayment', () {
      expect(BillingCalculator.remaining(10000, 12000), 0);
      expect(BillingCalculator.remaining(10000, 4000), 6000);
    });

    test('status reflects paid / partial / unpaid', () {
      expect(BillingCalculator.status(10000, 0), PaymentStatus.unpaid);
      expect(BillingCalculator.status(10000, 4000), PaymentStatus.partial);
      expect(BillingCalculator.status(10000, 10000), PaymentStatus.paid);
      expect(BillingCalculator.status(10000, 15000), PaymentStatus.paid);
    });
  });
}
