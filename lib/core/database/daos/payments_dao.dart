import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'payments_dao.g.dart';

@DriftAccessor(tables: [Payments])
class PaymentsDao extends DatabaseAccessor<AppDatabase>
    with _$PaymentsDaoMixin {
  PaymentsDao(super.db);

  Stream<List<Payment>> watchAll() => (select(payments)
        ..orderBy([
          (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<List<Payment>> recent({int limit = 5}) => (select(payments)
        ..orderBy([
          (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ])
        ..limit(limit))
      .get();

  Future<Payment?> findById(int id) =>
      (select(payments)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Payment>> forStudent(String studentId) => (select(payments)
        ..where((t) => t.studentId.equals(studentId))
        ..orderBy([
          (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ]))
      .get();

  /// Total already received against a specific student's monthly bill.
  Future<double> totalReceivedForStudentMonth(
    String studentId,
    DateTime month,
  ) async {
    final sum = payments.amountPaid.sum();
    final query = selectOnly(payments)
      ..addColumns([sum])
      ..where(payments.studentId.equals(studentId) &
          payments.month.equals(month));
    return (await query.getSingle()).read(sum) ?? 0;
  }

  Future<double> receivedForMonth(DateTime month) async {
    final sum = payments.amountPaid.sum();
    final query = selectOnly(payments)
      ..addColumns([sum])
      ..where(payments.month.equals(month));
    return (await query.getSingle()).read(sum) ?? 0;
  }

  Future<double> totalReceived() async {
    final sum = payments.amountPaid.sum();
    final query = selectOnly(payments)..addColumns([sum]);
    return (await query.getSingle()).read(sum) ?? 0;
  }

  /// Count of receipts already issued for a given prefix+month token, used to
  /// build the next sequence number.
  Future<int> countByReceiptPrefix(String prefix) async {
    final count = payments.id.count();
    final query = selectOnly(payments)
      ..addColumns([count])
      ..where(payments.receiptNo.like('$prefix%'));
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<int> createPayment(PaymentsCompanion entry) =>
      into(payments).insert(entry);

  Future<int> deletePayment(int id) =>
      (delete(payments)..where((t) => t.id.equals(id))).go();
}
