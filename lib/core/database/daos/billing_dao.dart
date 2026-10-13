import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'billing_dao.g.dart';

@DriftAccessor(tables: [MonthlyBills])
class BillingDao extends DatabaseAccessor<AppDatabase>
    with _$BillingDaoMixin {
  BillingDao(super.db);

  Stream<List<MonthlyBill>> watchAll() => (select(monthlyBills)
        ..orderBy([
          (t) => OrderingTerm(expression: t.month, mode: OrderingMode.desc),
        ]))
      .watch();

  Stream<List<MonthlyBill>> watchForMonth(DateTime month) =>
      (select(monthlyBills)
            ..where((t) => t.month.equals(month))
            ..orderBy([(t) => OrderingTerm(expression: t.studentNameSnapshot)]))
          .watch();

  Future<List<MonthlyBill>> getForMonth(DateTime month) =>
      (select(monthlyBills)..where((t) => t.month.equals(month))).get();

  /// Bills whose [billingId] uses this month token (`BILL-SEP2026-…`).
  /// Used so new IDs stay unique even when sequences have gaps.
  Future<List<MonthlyBill>> withBillingIdPrefix(String prefix) =>
      (select(monthlyBills)..where((t) => t.billingId.like('$prefix%'))).get();

  Future<MonthlyBill?> findById(int id) =>
      (select(monthlyBills)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<MonthlyBill?> findForStudentMonth(String studentId, DateTime month) =>
      (select(monthlyBills)
            ..where((t) => t.studentId.equals(studentId) & t.month.equals(month)))
          .getSingleOrNull();

  /// Most recent bill (by month) with an outstanding balance for a student.
  Future<MonthlyBill?> lastUnpaidBefore(String studentId, DateTime month) =>
      (select(monthlyBills)
            ..where((t) =>
                t.studentId.equals(studentId) &
                t.month.isSmallerThanValue(month) &
                t.remaining.isBiggerThanValue(0))
            ..orderBy([
              (t) => OrderingTerm(expression: t.month, mode: OrderingMode.desc),
            ])
            ..limit(1))
          .getSingleOrNull();

  Future<List<MonthlyBill>> historyForStudent(String studentId) =>
      (select(monthlyBills)
            ..where((t) => t.studentId.equals(studentId))
            ..orderBy([
              (t) => OrderingTerm(expression: t.month, mode: OrderingMode.desc),
            ]))
          .get();

  Future<int> createBill(MonthlyBillsCompanion entry) =>
      into(monthlyBills).insert(entry);

  Future<bool> updateBill(MonthlyBillsCompanion entry) =>
      update(monthlyBills).replace(entry);

  Future<int> writeBill(int id, MonthlyBillsCompanion entry) =>
      (update(monthlyBills)..where((t) => t.id.equals(id))).write(entry);

  Future<int> deleteBill(int id) =>
      (delete(monthlyBills)..where((t) => t.id.equals(id))).go();

  /// Copies the current student name onto every bill for [studentId].
  Future<int> updateNameSnapshots(String studentId, String name) {
    return (update(monthlyBills)..where((t) => t.studentId.equals(studentId)))
        .write(
      MonthlyBillsCompanion(
        studentNameSnapshot: Value(name),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> rewriteRoomSnapshot(String fromRoom, String toRoom) {
    return (update(monthlyBills)
          ..where((t) => t.roomNoSnapshot.equals(fromRoom)))
        .write(
      MonthlyBillsCompanion(
        roomNoSnapshot: Value(toRoom),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<double> expectedIncomeForMonth(DateTime month) async {
    final sum = monthlyBills.totalBill.sum();
    final query = selectOnly(monthlyBills)
      ..addColumns([sum])
      ..where(monthlyBills.month.equals(month));
    return (await query.getSingle()).read(sum) ?? 0;
  }

  Future<double> remainingDuesForMonth(DateTime month) async {
    final sum = monthlyBills.remaining.sum();
    final query = selectOnly(monthlyBills)
      ..addColumns([sum])
      ..where(monthlyBills.month.equals(month));
    return (await query.getSingle()).read(sum) ?? 0;
  }

  Future<double> totalRemainingDues() async {
    final sum = monthlyBills.remaining.sum();
    final query = selectOnly(monthlyBills)..addColumns([sum]);
    return (await query.getSingle()).read(sum) ?? 0;
  }

  /// Students with the highest outstanding balance, newest month first.
  Future<List<MonthlyBill>> topUnpaid({int limit = 5}) => (select(monthlyBills)
        ..where((t) => t.remaining.isBiggerThanValue(0))
        ..orderBy([
          (t) => OrderingTerm(expression: t.remaining, mode: OrderingMode.desc),
        ])
        ..limit(limit))
      .get();
}
