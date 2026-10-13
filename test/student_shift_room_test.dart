import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/errors/app_exception.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/features/rooms/data/room_repository.dart';
import 'package:friends3_hms/features/students/data/student_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('shiftRoom moves the student and updates this month\'s bill room',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final rooms = await RoomRepository(db).watchOccupancy().first;
    final student = rooms
        .expand((o) => o.assignedStudents)
        .firstWhere((s) => s.status == StudentStatus.active);
    final dest = rooms.firstWhere(
      (o) =>
          o.availableBeds > 0 &&
          o.room.roomNo != student.roomNo &&
          o.emptyBedNos.isNotEmpty,
    );
    final bed = dest.emptyBedNos.first;
    final fromRoom = student.roomNo!;

    await StudentRepository(db).shiftRoom(
      student,
      roomNo: dest.room.roomNo,
      bedNo: bed,
      billMonth: Sep2026Ledger.month,
    );

    final moved = await db.studentsDao.findById(student.id);
    expect(moved!.roomNo, dest.room.roomNo);
    expect(moved.bedNo, bed);
    expect(
      (await db.studentsDao.activeInRoom(fromRoom))
          .any((s) => s.id == student.id),
      isFalse,
    );
    expect(
      (await db.studentsDao.activeInRoom(dest.room.roomNo))
          .any((s) => s.id == student.id),
      isTrue,
    );

    final bill = await db.billingDao
        .findForStudentMonth(student.studentId, Sep2026Ledger.month);
    if (bill != null) {
      expect(bill.roomNoSnapshot, dest.room.roomNo);
    }
  });

  test('shiftRoom rejects cancelled students and the same bed', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final student = (await db.studentsDao.getAll()).firstWhere(
      (s) =>
          s.status == StudentStatus.active &&
          (s.roomNo ?? '').isNotEmpty &&
          (s.bedNo ?? '').isNotEmpty,
    );
    final repo = StudentRepository(db);

    expect(
      () => repo.shiftRoom(
        student,
        roomNo: student.roomNo!,
        bedNo: student.bedNo!,
      ),
      throwsA(isA<ValidationException>()),
    );

    await repo.cancelSet(student);
    final cancelled = await db.studentsDao.findById(student.id);
    expect(
      () => repo.shiftRoom(
        cancelled!,
        roomNo: 'G2',
        bedNo: '1',
      ),
      throwsA(isA<ValidationException>()),
    );
  });
}
