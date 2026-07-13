import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/id_generator.dart';

/// CRUD + validation for students. All uniqueness/business rules live here so
/// forms never talk to the database directly.
class StudentRepository {
  StudentRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<Student>> watchAll() => _db.studentsDao.watchAll();

  Stream<List<Student>> watchByStatus(StudentStatus status) =>
      _db.studentsDao.watchByStatus(status);

  Future<Student?> findById(int id) => _db.studentsDao.findById(id);

  /// Suggests the next `STU-####` id based on the current count.
  Future<String> nextStudentId() async {
    final count = await _db.studentsDao.countAll();
    return IdGenerator.student(count + 1);
  }

  Future<void> _validate({
    required String studentId,
    required String name,
    String? cnic,
    String? roomNo,
    String? bedNo,
    required double rent,
    required double food,
    required StudentStatus status,
    int? excludeId,
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationException('Student name is required.');
    }
    if (studentId.trim().isEmpty) {
      throw const ValidationException('Student ID is required.');
    }
    if (rent < 0 || food < 0) {
      throw const ValidationException('Rent and food fee cannot be negative.');
    }
    if (await _db.studentsDao.studentIdExists(studentId, excludeId: excludeId)) {
      throw ValidationException('Student ID "$studentId" already exists.');
    }
    if (cnic != null &&
        await _db.studentsDao.cnicExists(cnic, excludeId: excludeId)) {
      throw ValidationException('CNIC "$cnic" is already registered.');
    }
    // An active student must occupy a unique room+bed.
    if (status == StudentStatus.active &&
        roomNo != null &&
        roomNo.isNotEmpty &&
        bedNo != null &&
        bedNo.isNotEmpty &&
        await _db.studentsDao.activeBedTaken(roomNo, bedNo, excludeId: excludeId)) {
      throw ValidationException(
        'Room $roomNo / Bed $bedNo is already occupied by an active student.',
      );
    }
  }

  Future<int> createStudent(StudentsCompanion entry) async {
    await _validate(
      studentId: entry.studentId.value,
      name: entry.name.value,
      cnic: entry.cnic.present ? entry.cnic.value : null,
      roomNo: entry.roomNo.present ? entry.roomNo.value : null,
      bedNo: entry.bedNo.present ? entry.bedNo.value : null,
      rent: entry.monthlyRent.present ? entry.monthlyRent.value : 0,
      food: entry.foodFee.present ? entry.foodFee.value : 0,
      status: entry.status.present ? entry.status.value : StudentStatus.active,
    );
    final id = await _db.studentsDao.createStudent(entry);
    await _audit.log(
      action: 'student_created',
      entityType: 'Student',
      entityId: entry.studentId.value,
      newValue: entry.name.value,
    );
    return id;
  }

  Future<void> updateStudent(Student existing, StudentsCompanion entry) async {
    await _validate(
      studentId: entry.studentId.value,
      name: entry.name.value,
      cnic: entry.cnic.present ? entry.cnic.value : null,
      roomNo: entry.roomNo.present ? entry.roomNo.value : null,
      bedNo: entry.bedNo.present ? entry.bedNo.value : null,
      rent: entry.monthlyRent.present ? entry.monthlyRent.value : 0,
      food: entry.foodFee.present ? entry.foodFee.value : 0,
      status: entry.status.present ? entry.status.value : StudentStatus.active,
      excludeId: existing.id,
    );
    await _db.studentsDao
        .updateStudent(entry.copyWith(id: Value(existing.id)));
    await _audit.log(
      action: 'student_updated',
      entityType: 'Student',
      entityId: entry.studentId.value,
      newValue: entry.name.value,
    );
  }

  /// Marks a student as Left instead of deleting — history is preserved.
  Future<void> markAsLeft(Student student, {DateTime? leavingDate}) async {
    await _db.studentsDao.markAsLeft(student.id, leavingDate ?? DateTime.now());
    await _audit.log(
      action: 'student_marked_left',
      entityType: 'Student',
      entityId: student.studentId,
      oldValue: student.status.label,
      newValue: StudentStatus.left.label,
    );
  }
}
