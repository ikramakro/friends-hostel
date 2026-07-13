import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'misc_dao.g.dart';

/// Grouped accessor for the smaller supporting logs: student documents,
/// visitor logs and leave/exit logs.
@DriftAccessor(tables: [StudentDocuments, VisitorLogs, LeaveLogs])
class MiscDao extends DatabaseAccessor<AppDatabase> with _$MiscDaoMixin {
  MiscDao(super.db);

  // --- Student documents ---
  Future<List<StudentDocument>> documentsFor(String studentId) =>
      (select(studentDocuments)..where((t) => t.studentId.equals(studentId)))
          .get();

  Future<int> addDocument(StudentDocumentsCompanion entry) =>
      into(studentDocuments).insert(entry);

  Future<int> deleteDocument(int id) =>
      (delete(studentDocuments)..where((t) => t.id.equals(id))).go();

  // --- Visitor logs ---
  Stream<List<VisitorLog>> watchVisitors() => (select(visitorLogs)
        ..orderBy([
          (t) =>
              OrderingTerm(expression: t.checkInTime, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<int> addVisitor(VisitorLogsCompanion entry) =>
      into(visitorLogs).insert(entry);

  Future<int> checkoutVisitor(int id, DateTime time) =>
      (update(visitorLogs)..where((t) => t.id.equals(id))).write(
        VisitorLogsCompanion(checkOutTime: Value(time)),
      );

  Future<int> deleteVisitor(int id) =>
      (delete(visitorLogs)..where((t) => t.id.equals(id))).go();

  // --- Leave / exit logs ---
  Future<List<LeaveLog>> leavesFor(String studentId) =>
      (select(leaveLogs)..where((t) => t.studentId.equals(studentId))).get();

  Stream<List<LeaveLog>> watchLeaves() => (select(leaveLogs)
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<int> addLeave(LeaveLogsCompanion entry) =>
      into(leaveLogs).insert(entry);

  Future<bool> updateLeave(LeaveLogsCompanion entry) =>
      update(leaveLogs).replace(entry);

  Future<int> deleteLeave(int id) =>
      (delete(leaveLogs)..where((t) => t.id.equals(id))).go();
}
