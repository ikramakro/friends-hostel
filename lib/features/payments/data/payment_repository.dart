import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../../billing/data/billing_repository.dart';

/// Records payments and keeps the related bill in sync. Payments are the source
/// of truth for received amounts.
class PaymentRepository {
  PaymentRepository(this._db)
      : _audit = AuditService(_db),
        _billing = BillingRepository(_db);

  final AppDatabase _db;
  final AuditService _audit;
  final BillingRepository _billing;

  Stream<List<Payment>> watchAll() => _db.paymentsDao.watchAll();

  Future<List<Payment>> forStudent(String studentId) =>
      _db.paymentsDao.forStudent(studentId);

  /// Builds the next receipt number in `{prefix}-{MMMYYYY}-{seq}` format.
  ///
  /// Uses the highest existing suffix, not the row count. Ledger and deleted
  /// payments leave gaps, so `count + 1` can reuse a receipt number.
  Future<String> nextReceiptNo(DateTime month) async {
    final settings = await _db.settingsDao.getSettings();
    final prefix = settings?.receiptPrefix ?? 'FR3';
    final token = '$prefix-${Formatters.receiptMonthToken(month)}-';
    final rows = await _db.paymentsDao.withReceiptPrefix(token);
    var maxSeq = 0;
    for (final row in rows) {
      final n = IdGenerator.trailingSequence(row.receiptNo);
      if (n != null && n > maxSeq) maxSeq = n;
    }
    return IdGenerator.receipt(prefix, month, maxSeq + 1);
  }

  Future<String> nextPaymentId() async {
    final rows = await _db.paymentsDao.getAll();
    var maxSeq = 0;
    for (final row in rows) {
      final n = IdGenerator.trailingSequence(row.paymentId);
      if (n != null && n > maxSeq) maxSeq = n;
    }
    return IdGenerator.payment(maxSeq + 1);
  }

  /// Next paper-book serial after the highest numeric S. No already stored.
  Future<String?> nextSNo() async {
    final rows = await _db.paymentsDao.getAll();
    var maxSeq = 0;
    for (final row in rows) {
      final n = int.tryParse((row.sNo ?? '').trim());
      if (n != null && n > maxSeq) maxSeq = n;
    }
    if (maxSeq == 0) return null;
    return '${maxSeq + 1}';
  }

  /// Adds a payment and recomputes the linked bill. [allowWithoutBill] must be
  /// set by the UI (after confirmation) when no bill exists for the month.
  Future<Payment> addPayment({
    required Student student,
    required DateTime month,
    required double amount,
    required PaymentMethod paymentMethod,
    String? receivedBy,
    String? sNo,
    String? remarks,
    bool allowWithoutBill = false,
  }) async {
    if (amount <= 0) {
      throw const ValidationException('Payment amount must be greater than zero.');
    }
    final normalized = DateUtilsX.firstOfMonth(month);
    final bill =
        await _db.billingDao.findForStudentMonth(student.studentId, normalized);
    if (bill == null && !allowWithoutBill) {
      throw ValidationException(
        'No bill exists for ${student.name} in ${Formatters.monthLong(normalized)}.',
      );
    }

    final receiptNo = await nextReceiptNo(normalized);
    final paymentId = await nextPaymentId();
    final id = await _db.paymentsDao.createPayment(
      PaymentsCompanion.insert(
        paymentId: paymentId,
        studentId: student.studentId,
        studentNameSnapshot: student.name,
        month: normalized,
        amountPaid: amount,
        receiptNo: receiptNo,
        paymentMethod: Value(paymentMethod),
        receivedBy: Value(receivedBy),
        sNo: Value(_emptyToNull(sNo)),
        remarks: Value(remarks),
      ),
    );

    // Keep the bill's received/remaining/status consistent with payments.
    if (bill != null) {
      await _billing.recalculateFromPayments(student.studentId, normalized);
    }

    await _audit.log(
      action: 'payment_added',
      entityType: 'Payment',
      entityId: receiptNo,
      newValue: Formatters.currency(amount),
    );

    final payment = await _db.paymentsDao.findById(id);
    return payment!;
  }

  static String? _emptyToNull(String? value) {
    final t = value?.trim() ?? '';
    return t.isEmpty ? null : t;
  }

  Future<void> deletePayment(Payment payment) async {
    await _db.paymentsDao.deletePayment(payment.id);
    await _billing.recalculateFromPayments(payment.studentId, payment.month);
    await _audit.log(
      action: 'payment_deleted',
      entityType: 'Payment',
      entityId: payment.receiptNo,
      oldValue: Formatters.currency(payment.amountPaid),
    );
  }
}
