import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';

/// Drops cancelled-set bills, and unpaid bills for students who have left.
List<MonthlyBill> billsForOpenSeats(
  Iterable<MonthlyBill> bills,
  Iterable<Student> students,
) {
  final statusById = {
    for (final student in students) student.studentId: student.status,
  };
  return [
    for (final bill in bills)
      if (!_omitOpenSeatBill(bill, statusById[bill.studentId])) bill,
  ];
}

bool _omitOpenSeatBill(MonthlyBill bill, StudentStatus? status) {
  if (status == StudentStatus.setCancelled) return true;
  return status == StudentStatus.left &&
      bill.paymentStatus == PaymentStatus.unpaid;
}

/// Bills whose month matches [month] (normalised to the first of the month).
List<MonthlyBill> billsInMonth(Iterable<MonthlyBill> bills, DateTime month) {
  final normalized = DateUtilsX.firstOfMonth(month);
  return [
    for (final bill in bills)
      if (DateUtilsX.firstOfMonth(bill.month) == normalized) bill,
  ];
}

Map<String, PaymentStatus> paymentStatusByStudent(
  Iterable<MonthlyBill> bills,
) {
  return {for (final bill in bills) bill.studentId: bill.paymentStatus};
}

/// Convenience totals for a set of bills.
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

  factory BillingTotals.fromBills(Iterable<MonthlyBill> bills) {
    return BillingTotals(
      count: bills.length,
      total: bills.fold(0, (s, b) => s + b.totalBill),
      received: bills.fold(0, (s, b) => s + b.received),
      remaining: bills.fold(0, (s, b) => s + b.remaining),
    );
  }
}

/// Student counts by Paid / Partial / Unpaid.
class MonthFeeCounts {
  const MonthFeeCounts({
    required this.paid,
    required this.partial,
    required this.unpaid,
  });

  final int paid;
  final int partial;
  final int unpaid;

  factory MonthFeeCounts.fromBills(Iterable<MonthlyBill> bills) {
    var paid = 0;
    var partial = 0;
    var unpaid = 0;
    for (final bill in bills) {
      switch (bill.paymentStatus) {
        case PaymentStatus.paid:
          paid++;
        case PaymentStatus.partial:
          partial++;
        case PaymentStatus.unpaid:
          unpaid++;
      }
    }
    return MonthFeeCounts(paid: paid, partial: partial, unpaid: unpaid);
  }
}

/// Selected-month fee snapshot derived from already-watched streams.
///
/// Do not wrap [billingStreamProvider] / [studentsStreamProvider] in a sync
/// [Provider]. Riverpod 3 invalidates that derived provider when the stream
/// first notifies, which marks [ProviderScope] dirty while a descendant
/// (Rooms, Fee, Students) is still building inside NavigationView's
/// LayoutBuilder.
class MonthFees {
  const MonthFees({
    required this.monthBills,
    required this.openBills,
    required this.counts,
    required this.totals,
    required this.statusByStudent,
  });

  final List<MonthlyBill> monthBills;
  final List<MonthlyBill> openBills;
  final MonthFeeCounts counts;
  final BillingTotals totals;
  final Map<String, PaymentStatus> statusByStudent;

  factory MonthFees.from({
    required Iterable<MonthlyBill> bills,
    required Iterable<Student> students,
    required DateTime month,
  }) {
    final monthBills = billsInMonth(bills, month);
    final openBills = billsForOpenSeats(monthBills, students);
    return MonthFees(
      monthBills: monthBills,
      openBills: openBills,
      counts: MonthFeeCounts.fromBills(openBills),
      totals: BillingTotals.fromBills(openBills),
      statusByStudent: paymentStatusByStudent(monthBills),
    );
  }
}

/// Watch live streams in the widget and derive month fees locally.
MonthFees watchMonthFees(WidgetRef ref) {
  return MonthFees.from(
    bills: ref.watch(billingStreamProvider).value ?? const [],
    students: ref.watch(studentsStreamProvider).value ?? const [],
    month: ref.watch(selectedMonthProvider),
  );
}
