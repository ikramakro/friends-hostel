import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../domain/dashboard_stats.dart';

/// Aggregates KPI numbers from every DAO. This is the only place dashboard
/// figures are computed — screens simply render the returned [DashboardStats].
class DashboardRepository {
  DashboardRepository(this._db);

  final AppDatabase _db;

  Future<DashboardStats> load(DateTime month) async {
    final normalized = DateUtilsX.firstOfMonth(month);
    final nextMonth = DateUtilsX.firstOfNextMonth(normalized);

    final totalStudents = await _db.studentsDao.countAll();
    final activeStudents =
        await _db.studentsDao.countByStatus(StudentStatus.active);
    final leftStudents =
        await _db.studentsDao.countByStatus(StudentStatus.left);
    final pendingStudents =
        await _db.studentsDao.countByStatus(StudentStatus.pending);

    final totalRooms = await _db.roomsDao.countAll();
    final totalBeds = await _db.roomsDao.totalBeds();
    // Occupied beds = number of active students that hold a bed assignment.
    final activeList =
        await _db.studentsDao.watchByStatus(StudentStatus.active).first;
    final occupiedBeds = activeList
        .where((s) => (s.roomNo ?? '').isNotEmpty && (s.bedNo ?? '').isNotEmpty)
        .length;
    final availableBeds =
        (totalBeds - occupiedBeds) < 0 ? 0 : totalBeds - occupiedBeds;

    // Over-capacity detection: group active students by room and compare to
    // that room's total beds.
    final rooms = await _db.roomsDao.getAll();
    var overCapacity = 0;
    for (final room in rooms) {
      final count = activeList.where((s) => s.roomNo == room.roomNo).length;
      if (count > room.totalBeds) overCapacity++;
    }

    final expectedIncome = await _db.billingDao.expectedIncomeForMonth(normalized);
    final received = await _db.paymentsDao.receivedForMonth(normalized);
    final remainingDues = await _db.billingDao.remainingDuesForMonth(normalized);
    final monthlyExpenses =
        await _db.expensesDao.totalForRange(normalized, nextMonth);
    final deposits = await _db.studentsDao.securityDepositsCollected();
    final openComplaints = await _db.complaintsDao.countOpen();
    final expensesByCategory = await _db.expensesDao
        .totalsByCategory(start: normalized, end: nextMonth);
    final topUnpaid = await _db.billingDao.topUnpaid();
    final recentPayments = await _db.paymentsDao.recent();
    final recentExpenses = await _db.expensesDao.recent();
    final settings = await _db.settingsDao.getSettings();

    // If billing hasn't been generated yet, fall back to the recurring expected
    // income from active students so the KPI isn't misleadingly zero.
    final expectedFallback = expectedIncome > 0
        ? expectedIncome
        : await _db.studentsDao.activeMonthlyExpected();

    // Six-month received-vs-expense trend ending at the selected month.
    final trend = <MonthlyTrendPoint>[];
    for (var i = 5; i >= 0; i--) {
      final m = DateTime(normalized.year, normalized.month - i);
      final mNext = DateUtilsX.firstOfNextMonth(m);
      final rec = await _db.paymentsDao.receivedForMonth(m);
      final exp = await _db.expensesDao.totalForRange(m, mNext);
      trend.add(MonthlyTrendPoint(month: m, received: rec, expenses: exp));
    }

    return DashboardStats(
      month: normalized,
      totalStudents: totalStudents,
      activeStudents: activeStudents,
      leftStudents: leftStudents,
      pendingStudents: pendingStudents,
      totalRooms: totalRooms,
      totalBeds: totalBeds,
      occupiedBeds: occupiedBeds,
      availableBeds: availableBeds,
      monthlyExpectedIncome: expectedFallback,
      totalReceived: received,
      remainingDues: remainingDues,
      monthlyExpenses: monthlyExpenses,
      securityDepositsCollected: deposits,
      openComplaints: openComplaints,
      overCapacityRooms: overCapacity,
      expensesByCategory: expensesByCategory,
      topUnpaid: topUnpaid,
      recentPayments: recentPayments,
      recentExpenses: recentExpenses,
      lastBackupAt: settings?.lastBackupAt,
      incomeTrend: trend,
      backupReminderEnabled: settings?.backupReminderEnabled ?? true,
    );
  }
}
