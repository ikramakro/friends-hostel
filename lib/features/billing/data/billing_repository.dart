import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/billing_calculator.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/id_generator.dart';

/// Result of a bulk bill-generation run.
class BillGenerationResult {
  const BillGenerationResult({required this.created, required this.skipped});
  final int created;
  final int skipped;
}

/// Generates and maintains monthly bills. Uses [BillingCalculator] for every
/// monetary figure so the formulas live in exactly one place.
class BillingRepository {
  BillingRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<MonthlyBill>> watchAll() => _db.billingDao.watchAll();

  Stream<List<MonthlyBill>> watchForMonth(DateTime month) =>
      _db.billingDao.watchForMonth(DateUtilsX.firstOfMonth(month));

  Future<MonthlyBill?> findById(int id) => _db.billingDao.findById(id);

  /// Full billing history for a student, newest month first.
  Future<List<MonthlyBill>> historyForStudent(String studentId) =>
      _db.billingDao.historyForStudent(studentId);

  /// The bill for a specific student and month, if one exists.
  Future<MonthlyBill?> findForStudentMonth(String studentId, DateTime month) =>
      _db.billingDao.findForStudentMonth(
          studentId, DateUtilsX.firstOfMonth(month));

  /// Generates bills for every active student for [month], skipping any student
  /// who already has a bill that month (one bill per student per month).
  Future<BillGenerationResult> generateForMonth(DateTime month) async {
    final normalized = DateUtilsX.firstOfMonth(month);
    final students =
        await _db.studentsDao.watchByStatus(StudentStatus.active).first;
    var created = 0;
    var skipped = 0;
    var seq = (await _db.billingDao.getForMonth(normalized)).length;

    for (final student in students) {
      final existing =
          await _db.billingDao.findForStudentMonth(student.studentId, normalized);
      if (existing != null) {
        skipped++;
        continue;
      }
      seq++;
      await _createBill(student, normalized, seq);
      created++;
    }

    await _audit.log(
      action: 'bill_generated',
      entityType: 'Billing',
      entityId: Formatters.monthShort(normalized),
      newValue: 'created=$created, skipped=$skipped',
    );
    return BillGenerationResult(created: created, skipped: skipped);
  }

  /// Generates a single bill for one student for [month]; throws if a bill for
  /// that student/month already exists.
  Future<int> generateForStudent(Student student, DateTime month) async {
    final normalized = DateUtilsX.firstOfMonth(month);
    final existing =
        await _db.billingDao.findForStudentMonth(student.studentId, normalized);
    if (existing != null) {
      throw ValidationException(
        'A bill for ${student.name} already exists for ${Formatters.monthLong(normalized)}.',
      );
    }
    final seq = (await _db.billingDao.getForMonth(normalized)).length + 1;
    return _createBill(student, normalized, seq);
  }

  Future<int> _createBill(Student student, DateTime month, int seq) async {
    final previous = await _db.billingDao.lastUnpaidBefore(student.studentId, month);
    final previousBalance = previous?.remaining ?? 0;
    final total = BillingCalculator.totalBill(
      rent: student.monthlyRent,
      food: student.foodFee,
      others: 0,
      previousBalance: previousBalance,
      discount: 0,
    );
    return _db.billingDao.createBill(
      MonthlyBillsCompanion.insert(
        billingId: IdGenerator.bill(month, seq),
        month: month,
        studentId: student.studentId,
        studentNameSnapshot: student.name,
        roomNoSnapshot: Value(student.roomNo),
        rent: Value(student.monthlyRent),
        food: Value(student.foodFee),
        previousBalance: Value(previousBalance),
        totalBill: Value(total),
        remaining: Value(total),
        slipNo: Value(IdGenerator.slip(month, seq)),
        paymentStatus: const Value(PaymentStatus.unpaid),
      ),
    );
  }

  /// Edits the discretionary parts of a bill (others/discount/remarks) and
  /// recomputes totals + status against payments already received.
  Future<void> updateBillExtras(
    MonthlyBill bill, {
    required double others,
    required double discount,
    String? remarks,
  }) async {
    if (others < 0 || discount < 0) {
      throw const ValidationException('Amounts cannot be negative.');
    }
    final total = BillingCalculator.totalBill(
      rent: bill.rent,
      food: bill.food,
      others: others,
      previousBalance: bill.previousBalance,
      discount: discount,
    );
    await _db.billingDao.writeBill(
      bill.id,
      MonthlyBillsCompanion(
        others: Value(others),
        discount: Value(discount),
        totalBill: Value(total),
        remaining: Value(BillingCalculator.remaining(total, bill.received)),
        paymentStatus: Value(BillingCalculator.status(total, bill.received)),
        remarks: Value(remarks),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Recomputes received/remaining/status for a bill from the payments table —
  /// the payments table is the source of truth for received amounts.
  Future<void> recalculateFromPayments(String studentId, DateTime month) async {
    final normalized = DateUtilsX.firstOfMonth(month);
    final bill = await _db.billingDao.findForStudentMonth(studentId, normalized);
    if (bill == null) return;
    final received = await _db.paymentsDao
        .totalReceivedForStudentMonth(studentId, normalized);
    await _db.billingDao.writeBill(
      bill.id,
      MonthlyBillsCompanion(
        received: Value(received),
        remaining: Value(BillingCalculator.remaining(bill.totalBill, received)),
        paymentStatus:
            Value(BillingCalculator.status(bill.totalBill, received)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
