import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/billing/data/billing_repository.dart';
import '../../features/complaints/data/complaint_repository.dart';
import '../../features/dashboard/data/dashboard_repository.dart';
import '../../features/expenses/data/expense_repository.dart';
import '../../features/inventory/data/inventory_repository.dart';
import '../../features/leave/data/leave_repository.dart';
import '../../features/payments/data/payment_repository.dart';
import '../../features/receipts/data/receipt_service.dart';
import '../../features/reports/data/report_exporter.dart';
import '../../features/reports/data/reports_repository.dart';
import '../../features/rooms/data/room_repository.dart';
import '../../features/rooms/domain/room_occupancy.dart';
import '../../features/settings/data/settings_repository.dart';
import '../../features/staff/data/staff_repository.dart';
import '../../features/students/data/document_repository.dart';
import '../../features/students/data/student_repository.dart';
import '../../features/visitors/data/visitor_repository.dart';
import '../database/app_database.dart';
import '../services/backup_service.dart';
import '../services/bulk_import_service.dart';
import '../services/seed_service.dart';

/// Root database instance. Kept alive for the whole app lifetime.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final seedServiceProvider = Provider<SeedService>(
  (ref) => SeedService(ref.watch(databaseProvider)),
);

// --- Repositories ---
final studentRepositoryProvider = Provider<StudentRepository>(
  (ref) => StudentRepository(ref.watch(databaseProvider)),
);
final roomRepositoryProvider = Provider<RoomRepository>(
  (ref) => RoomRepository(ref.watch(databaseProvider)),
);
final billingRepositoryProvider = Provider<BillingRepository>(
  (ref) => BillingRepository(ref.watch(databaseProvider)),
);
final paymentRepositoryProvider = Provider<PaymentRepository>(
  (ref) => PaymentRepository(ref.watch(databaseProvider)),
);
final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepository(ref.watch(databaseProvider)),
);
final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => DashboardRepository(ref.watch(databaseProvider)),
);
final complaintRepositoryProvider = Provider<ComplaintRepository>(
  (ref) => ComplaintRepository(ref.watch(databaseProvider)),
);
final inventoryRepositoryProvider = Provider<InventoryRepository>(
  (ref) => InventoryRepository(ref.watch(databaseProvider)),
);
final staffRepositoryProvider = Provider<StaffRepository>(
  (ref) => StaffRepository(ref.watch(databaseProvider)),
);
final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(databaseProvider)),
);
final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => ReportsRepository(ref.watch(databaseProvider)),
);
final receiptServiceProvider = Provider<ReceiptService>(
  (ref) => ReceiptService(ref.watch(databaseProvider)),
);
final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(databaseProvider)),
);
final bulkImportServiceProvider = Provider<BulkImportService>(
  (ref) => BulkImportService(ref.watch(databaseProvider)),
);
final reportExporterProvider =
    Provider<ReportExporter>((ref) => const ReportExporter());
final leaveRepositoryProvider = Provider<LeaveRepository>(
  (ref) => LeaveRepository(ref.watch(databaseProvider)),
);
final visitorRepositoryProvider = Provider<VisitorRepository>(
  (ref) => VisitorRepository(ref.watch(databaseProvider)),
);
final documentRepositoryProvider = Provider<DocumentRepository>(
  (ref) => DocumentRepository(ref.watch(databaseProvider)),
);

// --- Live data streams (used across list screens and the dashboard) ---
final studentsStreamProvider = StreamProvider<List<Student>>(
  (ref) => ref.watch(studentRepositoryProvider).watchAll(),
);
final roomsOccupancyStreamProvider = StreamProvider<List<RoomOccupancy>>(
  (ref) => ref.watch(roomRepositoryProvider).watchOccupancy(),
);
final billingStreamProvider = StreamProvider<List<MonthlyBill>>(
  (ref) => ref.watch(billingRepositoryProvider).watchAll(),
);
final paymentsStreamProvider = StreamProvider<List<Payment>>(
  (ref) => ref.watch(paymentRepositoryProvider).watchAll(),
);
final expensesStreamProvider = StreamProvider<List<Expense>>(
  (ref) => ref.watch(expenseRepositoryProvider).watchAll(),
);
final settingsStreamProvider = StreamProvider<AppSetting?>(
  (ref) => ref.watch(databaseProvider).settingsDao.watchSettings(),
);
final complaintsStreamProvider = StreamProvider<List<Complaint>>(
  (ref) => ref.watch(databaseProvider).complaintsDao.watchAll(),
);
final inventoryStreamProvider = StreamProvider<List<InventoryItem>>(
  (ref) => ref.watch(databaseProvider).inventoryDao.watchAll(),
);
final staffStreamProvider = StreamProvider<List<StaffUser>>(
  (ref) => ref.watch(databaseProvider).staffDao.watchAll(),
);
final auditLogStreamProvider = StreamProvider<List<AuditLog>>(
  (ref) => ref.watch(databaseProvider).auditDao.watchAll(),
);
final backupsStreamProvider = StreamProvider<List<BackupRecord>>(
  (ref) => ref.watch(databaseProvider).settingsDao.watchBackups(),
);
final leaveLogsStreamProvider = StreamProvider<List<LeaveLog>>(
  (ref) => ref.watch(leaveRepositoryProvider).watchAll(),
);
final visitorsStreamProvider = StreamProvider<List<VisitorLog>>(
  (ref) => ref.watch(visitorRepositoryProvider).watchAll(),
);
