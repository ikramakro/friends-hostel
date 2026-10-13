import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/features/reports/data/reports_repository.dart';
import 'package:friends3_hms/features/reports/domain/report_result.dart';
import 'package:friends3_hms/features/billing/presentation/billing_providers.dart';
import 'package:friends3_hms/features/rooms/data/room_repository.dart';
import 'package:friends3_hms/features/students/data/student_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('cancelSet frees the bed and keeps the last room on the student',
      () async {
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
    final roomNo = student.roomNo!;

    expect(
      (await db.studentsDao.activeInRoom(roomNo))
          .any((s) => s.id == student.id),
      isTrue,
    );

    await StudentRepository(db).cancelSet(student);

    final updated = await db.studentsDao.findById(student.id);
    expect(updated, isNotNull);
    expect(updated!.status, StudentStatus.setCancelled);
    expect(updated.roomNo, roomNo);
    expect(updated.bedNo, student.bedNo);
    expect(updated.leavingDate, isNotNull);

    expect(
      (await db.studentsDao.activeInRoom(roomNo))
          .any((s) => s.id == student.id),
      isFalse,
    );

    final occupancy = await RoomRepository(db).occupancyForRoomNo(roomNo);
    expect(occupancy, isNotNull);
    expect(
      occupancy!.assignedStudents.any((s) => s.id == student.id),
      isFalse,
    );
  });

  test('monthly dues report omits students whose set was cancelled', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final unpaid = (await db.billingDao.getForMonth(month))
        .firstWhere((b) => b.remaining > 0);
    final student =
        await db.studentsDao.findByStudentId(unpaid.studentId);
    expect(student, isNotNull);

    final reports = ReportsRepository(db);
    final before =
        await reports.build(ReportType.monthlyDues, month);
    expect(
      before.rows.any((row) => row.first == student!.studentId),
      isTrue,
    );

    await StudentRepository(db).cancelSet(student!);

    final after = await reports.build(ReportType.monthlyDues, month);
    expect(
      after.rows.any((row) => row.first == student.studentId),
      isFalse,
    );

    final openBills = billsForOpenSeats(
      await db.billingDao.getForMonth(month),
      await db.studentsDao.getAll(),
    );
    final counts = MonthFeeCounts.fromBills(openBills);
    expect(counts.partial + counts.unpaid, after.rows.length);

    final income = await reports.build(ReportType.monthlyIncome, month);
    expect(
      income.rows.any((row) => row.first == student.studentId),
      isFalse,
    );
    expect(
      income.summary,
      containsAll([
        ('Paid', '${counts.paid}'),
        ('Partial paid', '${counts.partial}'),
        ('Unpaid', '${counts.unpaid}'),
      ]),
    );

    final ledger = await reports.build(ReportType.studentLedger, month);
    expect(
      ledger.summary,
      containsAll([
        ('Paid', '${counts.paid}'),
        ('Partial paid', '${counts.partial}'),
        ('Unpaid', '${counts.unpaid}'),
      ]),
    );
  });

  test('unpaid left students are omitted from the unpaid fee lists', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final unpaid = (await db.billingDao.getForMonth(month)).firstWhere(
      (b) => b.paymentStatus == PaymentStatus.unpaid,
    );
    final student = await db.studentsDao.findByStudentId(unpaid.studentId);
    expect(student, isNotNull);

    await StudentRepository(db).markAsLeft(student!);

    final openBills = billsForOpenSeats(
      await db.billingDao.getForMonth(month),
      await db.studentsDao.getAll(),
    );
    expect(
      openBills.any((b) => b.studentId == student.studentId),
      isFalse,
    );
    expect(
      MonthFeeCounts.fromBills(openBills).unpaid,
      (await db.billingDao.getForMonth(month))
          .where((b) => b.paymentStatus == PaymentStatus.unpaid)
          .where((b) => b.studentId != student.studentId)
          .length,
    );

    final dues = await ReportsRepository(db).build(ReportType.monthlyDues, month);
    expect(
      dues.rows.any((row) => row.first == student.studentId),
      isFalse,
    );
  });
}
