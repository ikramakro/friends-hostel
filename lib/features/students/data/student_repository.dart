import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/formatters.dart';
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

  Future<Student?> findByStudentId(String studentId) =>
      _db.studentsDao.findByStudentId(studentId);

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

  Future<Student> createStudent(StudentsCompanion entry) async {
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
    final created = await _db.studentsDao.findById(id);
    return created!;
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
    var toWrite = entry.copyWith(id: Value(existing.id));
    if (entry.status.present) {
      final status = entry.status.value;
      if (status.isClosed &&
          existing.leavingDate == null &&
          !entry.leavingDate.present) {
        toWrite = toWrite.copyWith(leavingDate: Value(DateTime.now()));
      }
      if (!status.isClosed &&
          existing.leavingDate != null &&
          !entry.leavingDate.present) {
        toWrite = toWrite.copyWith(leavingDate: const Value(null));
      }
    }
    await _db.studentsDao.updateStudent(toWrite);
    if (entry.name.present && entry.name.value != existing.name) {
      await _db.billingDao
          .updateNameSnapshots(existing.studentId, entry.name.value);
      await _db.paymentsDao
          .updateNameSnapshots(existing.studentId, entry.name.value);
    }
    await _audit.log(
      action: 'student_updated',
      entityType: 'Student',
      entityId: entry.studentId.value,
      newValue: entry.name.value,
    );
  }

  /// Removes the room and bed while keeping the student active.
  Future<void> clearRoomAssignment(Student existing) async {
    await _db.studentsDao.updateStudent(
      existing.copyWith(
        roomNo: const Value(null),
        bedNo: const Value(null),
        updatedAt: DateTime.now(),
      ),
    );
    await _audit.log(
      action: 'student_room_cleared',
      entityType: 'Student',
      entityId: existing.studentId,
      oldValue: '${existing.roomNo ?? '-'} / ${existing.bedNo ?? '-'}',
      newValue: 'unassigned',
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

  /// Cancels the hostel set: student leaves the room occupancy list and
  /// appears under Set Cancel. Last room/bed is kept for the record.
  Future<void> cancelSet(Student student, {DateTime? cancelledAt}) async {
    await _db.studentsDao
        .cancelSet(student.id, cancelledAt ?? DateTime.now());
    await _audit.log(
      action: 'student_set_cancelled',
      entityType: 'Student',
      entityId: student.studentId,
      oldValue: '${student.roomNo ?? '-'} / ${student.bedNo ?? '-'}',
      newValue: StudentStatus.setCancelled.label,
    );
  }

  /// Moves a current student from their present room/bed to another.
  Future<void> shiftRoom(
    Student existing, {
    required String roomNo,
    required String bedNo,
    DateTime? billMonth,
  }) async {
    if (existing.status.isClosed) {
      throw const ValidationException(
        'Left or Set Cancel students cannot be shifted. Restore them first.',
      );
    }
    final room = roomNo.trim();
    final bed = bedNo.trim();
    if (room.isEmpty) {
      throw const ValidationException('Choose the new room.');
    }
    if (bed.isEmpty) {
      throw const ValidationException('Choose the new bed.');
    }
    if (room == (existing.roomNo ?? '').trim() &&
        bed == (existing.bedNo ?? '').trim()) {
      throw const ValidationException('Choose a different room or bed.');
    }
    if (await _db.roomsDao.findByRoomNo(room) == null) {
      throw ValidationException('Room "$room" was not found.');
    }
    await _validate(
      studentId: existing.studentId,
      name: existing.name,
      cnic: existing.cnic,
      roomNo: room,
      bedNo: bed,
      rent: existing.monthlyRent,
      food: existing.foodFee,
      status: existing.status,
      excludeId: existing.id,
    );
    final from = '${existing.roomNo ?? '-'} / ${existing.bedNo ?? '-'}';
    await _db.studentsDao.updateStudent(
      existing.copyWith(
        roomNo: Value(room),
        bedNo: Value(bed),
        updatedAt: DateTime.now(),
      ),
    );
    final month = DateUtilsX.firstOfMonth(billMonth ?? DateTime.now());
    final bill = await _db.billingDao
        .findForStudentMonth(existing.studentId, month);
    if (bill != null) {
      await _db.billingDao.writeBill(
        bill.id,
        MonthlyBillsCompanion(
          roomNoSnapshot: Value(room),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
    await _audit.log(
      action: 'student_room_shifted',
      entityType: 'Student',
      entityId: existing.studentId,
      oldValue: from,
      newValue: '$room / $bed',
    );
  }
}
