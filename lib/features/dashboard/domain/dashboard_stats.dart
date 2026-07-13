import '../../../core/database/app_database.dart';

/// One month's received income vs expenses, used for the trend chart.
class MonthlyTrendPoint {
  const MonthlyTrendPoint({
    required this.month,
    required this.received,
    required this.expenses,
  });

  final DateTime month;
  final double received;
  final double expenses;

  double get net => received - expenses;
}

/// Immutable snapshot of every KPI shown on the dashboard for a given month.
/// All values are computed from the database — nothing is hard-coded.
class DashboardStats {
  const DashboardStats({
    required this.month,
    required this.totalStudents,
    required this.activeStudents,
    required this.leftStudents,
    required this.pendingStudents,
    required this.totalRooms,
    required this.totalBeds,
    required this.occupiedBeds,
    required this.availableBeds,
    required this.monthlyExpectedIncome,
    required this.totalReceived,
    required this.remainingDues,
    required this.monthlyExpenses,
    required this.securityDepositsCollected,
    required this.openComplaints,
    required this.overCapacityRooms,
    required this.expensesByCategory,
    required this.topUnpaid,
    required this.recentPayments,
    required this.recentExpenses,
    required this.lastBackupAt,
    required this.incomeTrend,
    required this.backupReminderEnabled,
  });

  final DateTime month;
  final int totalStudents;
  final int activeStudents;
  final int leftStudents;
  final int pendingStudents;
  final int totalRooms;
  final int totalBeds;
  final int occupiedBeds;
  final int availableBeds;
  final double monthlyExpectedIncome;
  final double totalReceived;
  final double remainingDues;
  final double monthlyExpenses;
  final double securityDepositsCollected;
  final int openComplaints;
  final int overCapacityRooms;
  final Map<String, double> expensesByCategory;
  final List<MonthlyBill> topUnpaid;
  final List<Payment> recentPayments;
  final List<Expense> recentExpenses;
  final DateTime? lastBackupAt;
  final List<MonthlyTrendPoint> incomeTrend;
  final bool backupReminderEnabled;

  /// Net profit = received income − expenses for the selected month.
  double get netProfit => totalReceived - monthlyExpenses;

  bool get hasBackup => lastBackupAt != null;

  /// True when reminders are on and the last backup is missing or older than a
  /// week — used to nudge the admin to back up.
  bool get backupStale {
    if (!backupReminderEnabled) return false;
    if (lastBackupAt == null) return true;
    return DateTime.now().difference(lastBackupAt!).inDays >= 7;
  }
}
