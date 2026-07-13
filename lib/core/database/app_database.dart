import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/enums.dart';
import 'daos/audit_dao.dart';
import 'daos/billing_dao.dart';
import 'daos/complaints_dao.dart';
import 'daos/expenses_dao.dart';
import 'daos/inventory_dao.dart';
import 'daos/misc_dao.dart';
import 'daos/payments_dao.dart';
import 'daos/rooms_dao.dart';
import 'daos/settings_dao.dart';
import 'daos/staff_dao.dart';
import 'daos/students_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// The single Drift database for the whole application.
///
/// All persistence flows through the DAOs exposed here; UI and repositories
/// never talk to raw SQL directly.
@DriftDatabase(
  tables: [
    Students,
    Rooms,
    MonthlyBills,
    Payments,
    Expenses,
    StaffUsers,
    StudentDocuments,
    Complaints,
    InventoryItems,
    VisitorLogs,
    LeaveLogs,
    AuditLogs,
    AppSettings,
    BackupRecords,
  ],
  daos: [
    StudentsDao,
    RoomsDao,
    BillingDao,
    PaymentsDao,
    ExpensesDao,
    StaffDao,
    ComplaintsDao,
    InventoryDao,
    MiscDao,
    AuditDao,
    SettingsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// Test / custom-executor constructor.
  AppDatabase.forExecutor(super.executor);

  @override
  int get schemaVersion => 1;

  /// Absolute path to the on-disk SQLite file. Exposed so the backup service
  /// can copy/restore the raw database file.
  static Future<File> databaseFile() async {
    final dir = await getApplicationSupportDirectory();
    return File(p.join(dir.path, 'friends3_hms.sqlite'));
  }

  static QueryExecutor _open() {
    return LazyDatabase(() async {
      final file = await databaseFile();
      return NativeDatabase.createInBackground(file);
    });
  }
}
