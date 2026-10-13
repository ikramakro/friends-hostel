import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/features/billing/data/billing_repository.dart';
import 'package:friends3_hms/features/payments/data/payment_repository.dart';
import 'package:friends3_hms/features/rooms/data/room_repository.dart';
import 'package:friends3_hms/features/students/data/student_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('new student can get this month\'s bill and a first payment', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final dest = (await RoomRepository(db).watchOccupancy().first).firstWhere(
      (o) => o.availableBeds > 0 && o.emptyBedNos.isNotEmpty,
    );
    final students = StudentRepository(db);
    final student = await students.createStudent(
      StudentsCompanion.insert(
        studentId: await students.nextStudentId(),
        name: 'Admission Test Student',
        roomNo: Value(dest.room.roomNo),
        bedNo: Value(dest.emptyBedNos.first),
        monthlyRent: const Value(12000),
        foodFee: const Value(5000),
        status: const Value(StudentStatus.active),
      ),
    );

    final month = Sep2026Ledger.month;
    await BillingRepository(db).generateForStudent(
      student,
      month,
      others: 500,
      discount: 200,
    );
    var bill =
        await db.billingDao.findForStudentMonth(student.studentId, month);
    expect(bill, isNotNull);
    expect(bill!.rent, 12000);
    expect(bill.food, 5000);
    expect(bill.others, 500);
    expect(bill.discount, 200);
    expect(bill.totalBill, 17300);
    expect(bill.paymentStatus, PaymentStatus.unpaid);

    await PaymentRepository(db).addPayment(
      student: student,
      month: month,
      amount: 5000,
      paymentMethod: PaymentMethod.cash,
      remarks: 'Admission',
    );
    bill = await db.billingDao.findForStudentMonth(student.studentId, month);
    expect(bill!.received, 5000);
    expect(bill.remaining, 12300);
    expect(bill.paymentStatus, PaymentStatus.partial);
  });
}
