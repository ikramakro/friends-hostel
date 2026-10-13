import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import '../app_database.dart';
import '../tables.dart';

part 'students_dao.g.dart';

@DriftAccessor(tables: [Students])
class StudentsDao extends DatabaseAccessor<AppDatabase>
    with _$StudentsDaoMixin {
  StudentsDao(super.db);

  Future<List<Student>> getAll() =>
      (select(students)..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .get();

  Stream<List<Student>> watchAll() =>
      (select(students)..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .watch();

  Stream<List<Student>> watchByStatus(StudentStatus status) =>
      (select(students)
            ..where((t) => t.status.equalsValue(status))
            ..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .watch();

  Future<Student?> findById(int id) =>
      (select(students)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<Student?> findByStudentId(String studentId) =>
      (select(students)..where((t) => t.studentId.equals(studentId)))
          .getSingleOrNull();

  /// True if [studentId] already belongs to another row.
  Future<bool> studentIdExists(String studentId, {int? excludeId}) async {
    final query = select(students)
      ..where((t) => t.studentId.equals(studentId));
    if (excludeId != null) {
      query.where((t) => t.id.equals(excludeId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  /// True if [cnic] is already used by another row (ignored when empty).
  Future<bool> cnicExists(String cnic, {int? excludeId}) async {
    if (cnic.trim().isEmpty) return false;
    final query = select(students)..where((t) => t.cnic.equals(cnic));
    if (excludeId != null) {
      query.where((t) => t.id.equals(excludeId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  /// True if an *active* student already occupies [roomNo]/[bedNo].
  Future<bool> activeBedTaken(
    String roomNo,
    String bedNo, {
    int? excludeId,
  }) async {
    final query = select(students)
      ..where((t) =>
          t.roomNo.equals(roomNo) &
          t.bedNo.equals(bedNo) &
          t.status.equalsValue(StudentStatus.active));
    if (excludeId != null) {
      query.where((t) => t.id.equals(excludeId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  Future<List<Student>> activeInRoom(String roomNo) => (select(students)
        ..where((t) =>
            t.roomNo.equals(roomNo) &
            t.status.equalsValue(StudentStatus.active)))
      .get();

  Future<int> createStudent(StudentsCompanion entry) =>
      into(students).insert(entry);

  Future<bool> updateStudent(Insertable<Student> entry) =>
      update(students).replace(entry);

  Future<int> markAsLeft(int id, DateTime leavingDate) {
    return _setClosedStatus(id, StudentStatus.left, leavingDate);
  }

  Future<int> cancelSet(int id, DateTime leavingDate) {
    return _setClosedStatus(id, StudentStatus.setCancelled, leavingDate);
  }

  Future<int> _setClosedStatus(
    int id,
    StudentStatus status,
    DateTime leavingDate,
  ) {
    return (update(students)..where((t) => t.id.equals(id))).write(
      StudentsCompanion(
        status: Value(status),
        leavingDate: Value(leavingDate),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> countByStatus(StudentStatus status) async {
    final count = students.id.count();
    final query = selectOnly(students)
      ..addColumns([count])
      ..where(students.status.equalsValue(status));
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<int> countAll() async {
    final count = students.id.count();
    final query = selectOnly(students)..addColumns([count]);
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  /// Sum of monthly rent + food for active students (expected recurring income).
  Future<double> activeMonthlyExpected() async {
    final rentSum = students.monthlyRent.sum();
    final foodSum = students.foodFee.sum();
    final query = selectOnly(students)
      ..addColumns([rentSum, foodSum])
      ..where(students.status.equalsValue(StudentStatus.active));
    final row = await query.getSingle();
    return (row.read(rentSum) ?? 0) + (row.read(foodSum) ?? 0);
  }

  Future<double> securityDepositsCollected() async {
    final sum = students.securityDeposit.sum();
    final query = selectOnly(students)
      ..addColumns([sum])
      ..where(students.securityDepositStatus.equalsValue(DepositStatus.paid));
    final row = await query.getSingle();
    return row.read(sum) ?? 0;
  }
}
