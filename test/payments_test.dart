import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_hand_marked_paid.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/core/utils/id_generator.dart';
import 'package:friends3_hms/features/payments/data/payment_repository.dart';
import 'package:friends3_hms/features/receipts/data/receipt_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('next receipt and payment ids skip gaps instead of colliding', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final student = (await db.studentsDao.getAll()).first;
    await db.paymentsDao.createPayment(
      PaymentsCompanion.insert(
        paymentId: 'PAY-9001',
        studentId: student.studentId,
        studentNameSnapshot: student.name,
        month: month,
        amountPaid: 1,
        receiptNo: 'FR3-SEP2026-095',
      ),
    );

    final repo = PaymentRepository(db);
    expect(await repo.nextReceiptNo(month), 'FR3-SEP2026-096');
    expect(await repo.nextPaymentId(), 'PAY-9002');

    final settings = await db.settingsDao.getSettings();
    await db.settingsDao.updateSettings(
      settings!.id,
      const AppSettingsCompanion(receiptPrefix: Value('FR2')),
    );
    await db.paymentsDao.createPayment(
      PaymentsCompanion.insert(
        paymentId: 'PAY-9003',
        studentId: student.studentId,
        studentNameSnapshot: student.name,
        month: month,
        amountPaid: 1,
        receiptNo: 'FR2-SEP2026-095',
      ),
    );
    expect(await repo.nextReceiptNo(month), 'FR2-SEP2026-096');
  });

  test('addPayment stores the paper-book S. No', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final bill = (await db.billingDao.getForMonth(month)).first;
    final student = await db.studentsDao.findByStudentId(bill.studentId);
    expect(student, isNotNull);

    final repo = PaymentRepository(db);
    final payment = await repo.addPayment(
      student: student!,
      month: month,
      amount: 100,
      paymentMethod: PaymentMethod.cash,
      sNo: '245',
    );
    expect(payment.sNo, '245');
    expect(await repo.nextSNo(), '246');
  });

  test('hand-marked paid does not crash on an existing high receipt number',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final settings = await db.settingsDao.getSettings();
    await db.settingsDao.updateSettings(
      settings!.id,
      const AppSettingsCompanion(receiptPrefix: Value('FR2')),
    );

    final student = (await db.studentsDao.getAll()).first;
    await db.paymentsDao.createPayment(
      PaymentsCompanion.insert(
        paymentId: IdGenerator.payment(137),
        studentId: student.studentId,
        studentNameSnapshot: student.name,
        month: Sep2026Ledger.month,
        amountPaid: 1,
        receiptNo: 'FR2-SEP2026-095',
      ),
    );

    expect(await Sep2026HandMarkedPaid.apply(db), greaterThan(0));
    expect(await Sep2026HandMarkedPaid.apply(db), 0);
  });

  test('receipt PDF builds for a ledger payment', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final payment = (await db.paymentsDao.getAll()).first;
    final service = ReceiptService(db);
    final bytes = await service.buildPdf(await service.gather(payment));
    expect(bytes.length, greaterThan(100));
    expect(
      String.fromCharCodes(bytes.take(5)),
      '%PDF-',
    );
  });
}
