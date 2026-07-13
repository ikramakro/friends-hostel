// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_dao.dart';

// ignore_for_file: type=lint
mixin _$BillingDaoMixin on DatabaseAccessor<AppDatabase> {
  $MonthlyBillsTable get monthlyBills => attachedDatabase.monthlyBills;
  BillingDaoManager get managers => BillingDaoManager(this);
}

class BillingDaoManager {
  final _$BillingDaoMixin _db;
  BillingDaoManager(this._db);
  $$MonthlyBillsTableTableManager get monthlyBills =>
      $$MonthlyBillsTableTableManager(_db.attachedDatabase, _db.monthlyBills);
}
