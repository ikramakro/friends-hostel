import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/id_generator.dart';

class ExpenseRepository {
  ExpenseRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<Expense>> watchAll() => _db.expensesDao.watchAll();

  Future<void> addExpense({
    required String category,
    required double amount,
    DateTime? date,
    String? description,
    String? paidBy,
    PaymentMethod method = PaymentMethod.cash,
    String? remarks,
  }) async {
    if (amount <= 0) {
      throw const ValidationException('Expense amount must be greater than zero.');
    }
    if (category.trim().isEmpty) {
      throw const ValidationException('Category is required.');
    }
    final count = (await _db.expensesDao.watchAll().first).length;
    final id = await _db.expensesDao.createExpense(
      ExpensesCompanion.insert(
        expenseId: IdGenerator.expense(count + 1),
        category: category,
        amount: amount,
        date: Value(date ?? DateTime.now()),
        description: Value(description),
        paidBy: Value(paidBy),
        paymentMethod: Value(method),
        remarks: Value(remarks),
      ),
    );
    await _audit.log(
      action: 'expense_added',
      entityType: 'Expense',
      entityId: '$id',
      newValue: '$category: $amount',
    );
  }

  Future<void> updateExpense(Expense existing, ExpensesCompanion entry) async {
    await _db.expensesDao.updateExpense(entry.copyWith(id: Value(existing.id)));
    await _audit.log(
      action: 'expense_updated',
      entityType: 'Expense',
      entityId: '${existing.id}',
    );
  }

  Future<void> deleteExpense(Expense expense) async {
    await _db.expensesDao.deleteExpense(expense.id);
    await _audit.log(
      action: 'expense_deleted',
      entityType: 'Expense',
      entityId: expense.expenseId,
      oldValue: '${expense.category}: ${expense.amount}',
    );
  }
}
