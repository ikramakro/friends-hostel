import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_hand_marked_paid.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('listed students are marked paid and new entries are admitted', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    Future<List<Student>> inRoom(String room, String name) async {
      return (await db.studentsDao.getAll())
          .where(
            (s) =>
                (s.roomNo ?? '').toUpperCase() == room &&
                s.name.toLowerCase().contains(name.toLowerCase()),
          )
          .toList();
    }

    Future<MonthlyBill?> billFor(String room, String name) async {
      final student = (await inRoom(room, name)).first;
      return db.billingDao.findForStudentMonth(student.studentId, month);
    }

    expect((await billFor('G4', 'Mehmood')), isNull);
    expect(await inRoom('F8', 'Shehzad'), isEmpty);

    final first = await Sep2026HandMarkedPaid.apply(db);
    expect(first, greaterThan(0));
    expect(await Sep2026HandMarkedPaid.apply(db), 0);

    expect((await billFor('G4', 'Mehmood'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('G9', 'Adnan'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('G10', 'Wajid'))!.paymentStatus, PaymentStatus.paid);
    expect(
      (await billFor('F11', 'Saif ur rehman'))!.paymentStatus,
      PaymentStatus.paid,
    );
    expect((await billFor('F11', 'Zakir'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('F11', 'M Anas'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('F11', 'Yaseen'))!.paymentStatus, PaymentStatus.paid);
    expect(
      (await billFor('F11', 'Zabih'))!.paymentStatus,
      PaymentStatus.paid,
    );
    expect((await billFor('F15', 'Junaid'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('G12', 'Ahmad Umar'))!.paymentStatus, PaymentStatus.paid);
    expect(
      (await billFor('F18', 'Mubashir Ahmad'))!.paymentStatus,
      PaymentStatus.paid,
    );
    expect((await billFor('F20', 'Mehmood'))!.paymentStatus, PaymentStatus.paid);

    final asads = await inRoom('F20', 'Asad');
    expect(asads.length, 2);
    for (final s in asads) {
      final bill =
          await db.billingDao.findForStudentMonth(s.studentId, month);
      expect(bill!.paymentStatus, PaymentStatus.paid);
    }

    expect((await billFor('F8', 'Shehzad'))!.paymentStatus, PaymentStatus.paid);
    expect(
      (await billFor('F8', 'Ata Ur Rehman'))!.paymentStatus,
      PaymentStatus.paid,
    );
    expect(
      (await billFor('F1', 'Majeed ullah'))!.paymentStatus,
      PaymentStatus.paid,
    );
    expect((await billFor('F19', 'Abu zar'))!.paymentStatus, PaymentStatus.paid);
    expect((await billFor('F20', 'Umar'))!.paymentStatus, PaymentStatus.paid);

    expect((await billFor('G9', 'Ibrahim'))!.paymentStatus, PaymentStatus.unpaid);
    expect((await billFor('F9', 'Mubashir'))!.paymentStatus, PaymentStatus.unpaid);
  });
}
