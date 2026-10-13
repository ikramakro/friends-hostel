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
  int get schemaVersion => 11;

  /// v2 replaced the original sample seed with the June–August 2026 ledger.
  /// v3–v5 wiped hostel rows and kept accounts. v6 adds hostel config columns.
  /// v7 replaces rooms/students/fees with the full September 2026 ledger.
  /// v8 adds present address, institution, and nationality on students.
  /// v9 adds education type and university semester on students.
  /// v10 adds promised pay date/note on monthly bills.
  /// v11 adds paper-book S. No on payments.
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          for (final table in allTables) {
            await m.deleteTable(table.actualTableName);
            await m.createTable(table);
          }
        }
        if (from < 5) {
          await clearOperationalData();
        }
        if (from < 6) {
          await m.addColumn(appSettings, appSettings.hostelAddress);
          await m.addColumn(appSettings, appSettings.hostelContact);
          await m.addColumn(appSettings, appSettings.defaultSecurityDeposit);
          await m.addColumn(appSettings, appSettings.defaultBedsPerRoom);
        }
        if (from < 7) {
          await clearOperationalData();
        }
        if (from < 8) {
          await m.addColumn(students, students.presentAddress);
          await m.addColumn(students, students.institution);
          await m.addColumn(students, students.nationality);
        }
        if (from < 9) {
          await m.addColumn(students, students.educationType);
          await m.addColumn(students, students.semester);
        }
        if (from < 10) {
          await m.addColumn(monthlyBills, monthlyBills.promisedPayDate);
          await m.addColumn(monthlyBills, monthlyBills.promisedNote);
        }
        if (from < 11) {
          await m.addColumn(payments, payments.sNo);
        }
      },
    );
  }

  /// Deletes hostel records while leaving [staffUsers] and [appSettings].
  Future<void> clearOperationalData() async {
    const tables = [
      'students',
      'rooms',
      'monthly_bills',
      'payments',
      'expenses',
      'student_documents',
      'complaints',
      'inventory_items',
      'visitor_logs',
      'leave_logs',
      'audit_logs',
      'backup_records',
    ];
    for (final table in tables) {
      await customStatement('DELETE FROM $table');
    }
  }

  /// Writes each student's current name onto their bills and payments.
  Future<void> syncStudentNameSnapshots() async {
    for (final student in await studentsDao.getAll()) {
      await billingDao.updateNameSnapshots(student.studentId, student.name);
      await paymentsDao.updateNameSnapshots(student.studentId, student.name);
    }
  }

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
