import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/errors/app_exception.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/features/billing/data/billing_repository.dart';
import 'package:friends3_hms/features/billing/domain/fee_promise.dart';
import 'package:friends3_hms/features/payments/data/payment_repository.dart';
import 'package:friends3_hms/features/reports/data/reports_repository.dart';
import 'package:friends3_hms/features/reports/domain/report_result.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('FeePromise classifies overdue, today, and upcoming dates', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final bill = (await db.billingDao.getForMonth(month))
        .firstWhere((b) => b.remaining > 0);
    final now = DateTime(2026, 9, 11);
    final repo = BillingRepository(db);

    await repo.setPaymentPromise(bill, date: DateTime(2026, 9, 5), note: 'late');
    var updated = await db.billingDao.findById(bill.id);
    expect(FeePromise.of(updated!, now: now), FeePromiseState.overdue);
    expect(updated.promisedNote, 'late');

    await repo.setPaymentPromise(updated, date: DateTime(2026, 9, 11));
    updated = await db.billingDao.findById(bill.id);
    expect(FeePromise.of(updated!, now: now), FeePromiseState.dueToday);

    await repo.setPaymentPromise(updated, date: DateTime(2026, 9, 20));
    updated = await db.billingDao.findById(bill.id);
    expect(FeePromise.of(updated!, now: now), FeePromiseState.upcoming);
    expect(FeePromise.matches(updated, FeePromiseFilter.promised, now: now),
        isTrue);
  });

  test('paid bills cannot keep a promise and full payment clears the date',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final unpaid = (await db.billingDao.getForMonth(month))
        .firstWhere((b) => b.remaining > 0);
    final student =
        (await db.studentsDao.findByStudentId(unpaid.studentId))!;
    final billing = BillingRepository(db);

    await billing.setPaymentPromise(
      unpaid,
      date: DateTime(2026, 9, 15),
      note: 'after salary',
    );

    final paid = (await db.billingDao.getForMonth(month))
        .firstWhere((b) => b.paymentStatus == PaymentStatus.paid);
    expect(
      () => billing.setPaymentPromise(paid, date: DateTime(2026, 9, 20)),
      throwsA(isA<ValidationException>()),
    );

    await PaymentRepository(db).addPayment(
      student: student,
      month: month,
      amount: unpaid.remaining,
      paymentMethod: PaymentMethod.cash,
      remarks: 'promised payment',
    );
    final after = await db.billingDao.findById(unpaid.id);
    expect(after!.remaining, 0);
    expect(after.promisedPayDate, isNull);
    expect(after.promisedNote, isNull);
  });

  test('promised fees report lists overdue students and omits paid bills',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();

    final month = Sep2026Ledger.month;
    final bill = (await db.billingDao.getForMonth(month))
        .firstWhere((b) => b.remaining > 0);
    await BillingRepository(db).setPaymentPromise(
      bill,
      date: DateTime(2026, 9, 1),
      note: 'will pay 1 Sep',
    );

    final report = await ReportsRepository(db).build(
      ReportType.promisedFees,
      month,
    );
    expect(report.title, 'Promised Fees Report');
    expect(
      report.rows.any((row) => row.first == bill.studentId),
      isTrue,
    );
    expect(report.columns, containsAll(['Promise', 'Note']));
    expect(report.summary.map((s) => s.$1), contains('Overdue'));
  });
}
