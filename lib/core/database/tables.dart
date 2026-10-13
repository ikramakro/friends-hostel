import 'package:drift/drift.dart';

import '../constants/enums.dart';

/// All Drift table definitions for the hostel database.
///
/// Conventions:
///  * Every table carries an auto-increment [id] primary key.
///  * Human-facing business identifiers (studentId, billingId, ...) are stored
///    as unique text columns separate from the surrogate key.
///  * Money is stored as `real` (double) in the app currency's major unit.
///  * `createdAt` / `updatedAt` default to the insert time.
///  * Enums are persisted via `textEnum` so the DB stays human-readable.

class Students extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get studentId => text().unique()();
  TextColumn get name => text()();
  TextColumn get fatherName => text().nullable()();
  TextColumn get cnic => text().nullable()();
  TextColumn get contact => text().nullable()();
  TextColumn get guardianContact => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get presentAddress => text().nullable()();
  TextColumn get institution => text().nullable()();
  TextColumn get nationality => text().nullable()();
  TextColumn get educationType => text().nullable()();
  TextColumn get semester => text().nullable()();
  TextColumn get roomNo => text().nullable()();
  TextColumn get bedNo => text().nullable()();
  DateTimeColumn get joiningDate => dateTime().nullable()();
  DateTimeColumn get leavingDate => dateTime().nullable()();
  TextColumn get status =>
      textEnum<StudentStatus>().withDefault(const Constant('active'))();
  RealColumn get monthlyRent => real().withDefault(const Constant(0))();
  RealColumn get foodFee => real().withDefault(const Constant(0))();
  RealColumn get securityDeposit => real().withDefault(const Constant(0))();
  TextColumn get securityDepositStatus =>
      textEnum<DepositStatus>().withDefault(const Constant('pending'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Rooms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get roomNo => text().unique()();
  TextColumn get floorSection => text().nullable()();
  IntColumn get totalBeds => integer().withDefault(const Constant(2))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class MonthlyBills extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get billingId => text().unique()();

  /// First day of the billing month (normalised) stored as a real date.
  DateTimeColumn get month => dateTime()();
  TextColumn get studentId => text()();
  TextColumn get studentNameSnapshot => text()();
  TextColumn get roomNoSnapshot => text().nullable()();
  RealColumn get rent => real().withDefault(const Constant(0))();
  RealColumn get food => real().withDefault(const Constant(0))();
  RealColumn get others => real().withDefault(const Constant(0))();
  RealColumn get discount => real().withDefault(const Constant(0))();
  RealColumn get previousBalance => real().withDefault(const Constant(0))();
  RealColumn get totalBill => real().withDefault(const Constant(0))();
  RealColumn get received => real().withDefault(const Constant(0))();
  RealColumn get remaining => real().withDefault(const Constant(0))();
  TextColumn get paymentStatus =>
      textEnum<PaymentStatus>().withDefault(const Constant('unpaid'))();
  TextColumn get slipNo => text().nullable()();
  DateTimeColumn get billDate =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get remarks => text().nullable()();

  /// Date the student said they will pay the remaining amount.
  DateTimeColumn get promisedPayDate => dateTime().nullable()();
  TextColumn get promisedNote => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Payments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get paymentId => text().unique()();
  DateTimeColumn get date => dateTime().withDefault(currentDateAndTime)();
  TextColumn get studentId => text()();
  TextColumn get studentNameSnapshot => text()();

  /// First day of the billing month this payment applies to.
  DateTimeColumn get month => dateTime()();
  RealColumn get amountPaid => real()();
  TextColumn get paymentMethod =>
      textEnum<PaymentMethod>().withDefault(const Constant('cash'))();
  TextColumn get receivedBy => text().nullable()();
  TextColumn get receiptNo => text().unique()();

  /// Serial from the paper receipt book (S. No).
  TextColumn get sNo => text().nullable()();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get expenseId => text().unique()();
  DateTimeColumn get date => dateTime().withDefault(currentDateAndTime)();
  TextColumn get category => text()();
  TextColumn get description => text().nullable()();
  RealColumn get amount => real()();
  TextColumn get paidBy => text().nullable()();
  TextColumn get paymentMethod =>
      textEnum<PaymentMethod>().withDefault(const Constant('cash'))();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class StaffUsers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get email => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get username => text().unique()();
  TextColumn get passwordHash => text()();
  TextColumn get salt => text()();
  TextColumn get role =>
      textEnum<UserRole>().withDefault(const Constant('viewer'))();
  TextColumn get status =>
      textEnum<UserStatus>().withDefault(const Constant('active'))();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class StudentDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get studentId => text()();
  TextColumn get documentType => textEnum<DocumentType>()();
  TextColumn get fileName => text()();
  TextColumn get filePath => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Complaints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get complaintId => text().unique()();
  TextColumn get studentId => text().nullable()();
  TextColumn get roomNo => text().nullable()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get priority =>
      textEnum<ComplaintPriority>().withDefault(const Constant('medium'))();
  TextColumn get status =>
      textEnum<ComplaintStatus>().withDefault(const Constant('open'))();
  TextColumn get assignedTo => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  TextColumn get remarks => text().nullable()();
}

class InventoryItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get itemId => text().unique()();
  TextColumn get itemName => text()();
  TextColumn get category => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  TextColumn get condition =>
      textEnum<AssetCondition>().withDefault(const Constant('good'))();
  TextColumn get assignedRoomNo => text().nullable()();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  RealColumn get purchasePrice => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class VisitorLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get visitorName => text()();
  TextColumn get visitorContact => text().nullable()();
  TextColumn get studentId => text().nullable()();
  TextColumn get purpose => text().nullable()();
  DateTimeColumn get checkInTime =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get checkOutTime => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class LeaveLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get studentId => text()();
  TextColumn get leaveType => text().nullable()();
  DateTimeColumn get fromDate => dateTime().nullable()();
  DateTimeColumn get toDate => dateTime().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get approvedBy => text().nullable()();
  TextColumn get status =>
      textEnum<LeaveStatus>().withDefault(const Constant('pending'))();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class AuditLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer().nullable()();
  TextColumn get userName => text().nullable()();
  TextColumn get action => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text().nullable()();
  TextColumn get oldValue => text().nullable()();
  TextColumn get newValue => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get hostelName => text()();
  TextColumn get hostelAddress => text().nullable()();
  TextColumn get hostelContact => text().nullable()();
  RealColumn get defaultRent => real().withDefault(const Constant(12000))();
  RealColumn get defaultFoodFee => real().withDefault(const Constant(5000))();
  RealColumn get defaultSecurityDeposit =>
      real().withDefault(const Constant(0))();
  IntColumn get defaultBedsPerRoom =>
      integer().withDefault(const Constant(4))();
  TextColumn get receiptPrefix =>
      text().withDefault(const Constant('FR3'))();
  TextColumn get currencySymbol =>
      text().withDefault(const Constant('PKR'))();
  TextColumn get systemVersion =>
      text().withDefault(const Constant('1.0.0'))();
  BoolColumn get backupReminderEnabled =>
      boolean().withDefault(const Constant(true))();

  /// JSON-encoded list of expense categories (admin editable).
  TextColumn get expenseCategories => text().nullable()();
  DateTimeColumn get lastBackupAt => dateTime().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

/// Metadata for a created backup archive so the UI can list history.
class BackupRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fileName => text()();
  TextColumn get filePath => text()();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}
