import 'package:flutter/widgets.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';

/// Classifies and compares the promised pay date on a monthly bill.
class FeePromise {
  FeePromise._();

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static FeePromiseState of(MonthlyBill bill, {DateTime? now}) {
    if (bill.remaining <= 0 || bill.promisedPayDate == null) {
      return FeePromiseState.none;
    }
    final today = dateOnly(now ?? DateTime.now());
    final promised = dateOnly(bill.promisedPayDate!);
    if (promised.isBefore(today)) return FeePromiseState.overdue;
    if (promised == today) return FeePromiseState.dueToday;
    return FeePromiseState.upcoming;
  }

  static bool matches(
    MonthlyBill bill,
    FeePromiseFilter filter, {
    DateTime? now,
  }) {
    final state = of(bill, now: now);
    return switch (filter) {
      FeePromiseFilter.all => true,
      FeePromiseFilter.promised => state != FeePromiseState.none,
      FeePromiseFilter.dueToday => state == FeePromiseState.dueToday,
      FeePromiseFilter.overdue => state == FeePromiseState.overdue,
      FeePromiseFilter.noDate =>
        bill.remaining > 0 && state == FeePromiseState.none,
    };
  }

  /// Overdue first, then due today, then upcoming by date, then no date.
  static int compare(MonthlyBill a, MonthlyBill b, {DateTime? now}) {
    const rank = {
      FeePromiseState.overdue: 0,
      FeePromiseState.dueToday: 1,
      FeePromiseState.upcoming: 2,
      FeePromiseState.none: 3,
    };
    final stateA = of(a, now: now);
    final stateB = of(b, now: now);
    final byState = rank[stateA]!.compareTo(rank[stateB]!);
    if (byState != 0) return byState;
    if (stateA != FeePromiseState.none &&
        a.promisedPayDate != null &&
        b.promisedPayDate != null) {
      final byDate = dateOnly(a.promisedPayDate!)
          .compareTo(dateOnly(b.promisedPayDate!));
      if (byDate != 0) return byDate;
    }
    return b.remaining.compareTo(a.remaining);
  }

  static String label(MonthlyBill bill, {DateTime? now}) {
    final state = of(bill, now: now);
    if (state == FeePromiseState.none) return '-';
    final date = Formatters.date(bill.promisedPayDate);
    return switch (state) {
      FeePromiseState.overdue => '$date · Overdue',
      FeePromiseState.dueToday => '$date · Today',
      FeePromiseState.upcoming => date,
      FeePromiseState.none => '-',
    };
  }

  static Color color(FeePromiseState state) => switch (state) {
        FeePromiseState.overdue => AppColors.danger,
        FeePromiseState.dueToday => AppColors.warning,
        FeePromiseState.upcoming => AppColors.info,
        FeePromiseState.none => AppColors.neutral,
      };
}
