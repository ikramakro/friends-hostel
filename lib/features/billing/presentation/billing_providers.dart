import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';

/// Bills belonging to the currently selected month, derived from the live
/// billing stream so the list refreshes automatically after any change.
final billsForSelectedMonthProvider =
    Provider<AsyncValue<List<MonthlyBill>>>((ref) {
  final month = DateUtilsX.firstOfMonth(ref.watch(selectedMonthProvider));
  return ref.watch(billingStreamProvider).whenData(
        (bills) => bills
            .where((b) => DateUtilsX.firstOfMonth(b.month) == month)
            .toList(),
      );
});

/// Convenience totals for the selected month's bills.
class BillingTotals {
  const BillingTotals({
    required this.count,
    required this.total,
    required this.received,
    required this.remaining,
  });
  final int count;
  final double total;
  final double received;
  final double remaining;
}

final billingTotalsProvider = Provider<BillingTotals>((ref) {
  final bills = ref.watch(billsForSelectedMonthProvider).asData?.value ?? [];
  return BillingTotals(
    count: bills.length,
    total: bills.fold(0, (s, b) => s + b.totalBill),
    received: bills.fold(0, (s, b) => s + b.received),
    remaining: bills.fold(0, (s, b) => s + b.remaining),
  );
});
