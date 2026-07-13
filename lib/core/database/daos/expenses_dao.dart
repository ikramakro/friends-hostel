import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'expenses_dao.g.dart';

@DriftAccessor(tables: [Expenses])
class ExpensesDao extends DatabaseAccessor<AppDatabase>
    with _$ExpensesDaoMixin {
  ExpensesDao(super.db);

  Stream<List<Expense>> watchAll() => (select(expenses)
        ..orderBy([
          (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<List<Expense>> recent({int limit = 5}) => (select(expenses)
        ..orderBy([
          (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
        ])
        ..limit(limit))
      .get();

  Future<Expense?> findById(int id) =>
      (select(expenses)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> createExpense(ExpensesCompanion entry) =>
      into(expenses).insert(entry);

  Future<bool> updateExpense(ExpensesCompanion entry) =>
      update(expenses).replace(entry);

  Future<int> deleteExpense(int id) =>
      (delete(expenses)..where((t) => t.id.equals(id))).go();

  Future<double> totalForRange(DateTime start, DateTime end) async {
    final sum = expenses.amount.sum();
    final query = selectOnly(expenses)
      ..addColumns([sum])
      ..where(expenses.date.isBiggerOrEqualValue(start) &
          expenses.date.isSmallerThanValue(end));
    return (await query.getSingle()).read(sum) ?? 0;
  }

  Future<double> totalAll() async {
    final sum = expenses.amount.sum();
    final query = selectOnly(expenses)..addColumns([sum]);
    return (await query.getSingle()).read(sum) ?? 0;
  }

  /// Expense totals grouped by category (used for the dashboard chart).
  Future<Map<String, double>> totalsByCategory({
    DateTime? start,
    DateTime? end,
  }) async {
    final sum = expenses.amount.sum();
    final query = selectOnly(expenses)
      ..addColumns([expenses.category, sum])
      ..groupBy([expenses.category]);
    if (start != null && end != null) {
      query.where(expenses.date.isBiggerOrEqualValue(start) &
          expenses.date.isSmallerThanValue(end));
    }
    final rows = await query.get();
    return {
      for (final row in rows)
        (row.read(expenses.category) ?? 'Other'): row.read(sum) ?? 0,
    };
  }
}
