import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/core/utils/id_generator.dart';
import 'package:friends3_hms/features/billing/data/billing_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('trailingSequence reads the numeric suffix of a billing id', () {
    expect(IdGenerator.trailingSequence('BILL-SEP2026-207'), 207);
    expect(IdGenerator.trailingSequence('BILL-SEP2026-001'), 1);
    expect(IdGenerator.trailingSequence('SLP-SEP2026-12'), 12);
  });

  test('generateForMonth after ledger seed does not collide on billing_id',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();
    await seed.seedHostel2Admissions();

    final month = Sep2026Ledger.month;
    final before = await db.billingDao.getForMonth(month);
    expect(before, isNotEmpty);
    expect(
      before.map((b) => b.billingId),
      contains('BILL-SEP2026-207'),
    );

    final result = await BillingRepository(db).generateForMonth(month);
    expect(result.created, greaterThan(0));

    final after = await db.billingDao.getForMonth(month);
    expect(after.length, before.length + result.created);

    final ids = after.map((b) => b.billingId).toList();
    expect(ids.toSet().length, ids.length);

    final arif = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Arif');
    final arifBill =
        await db.billingDao.findForStudentMonth(arif.studentId, month);
    expect(arifBill, isNotNull);
    expect(arifBill!.paymentStatus, PaymentStatus.unpaid);
  });
}
