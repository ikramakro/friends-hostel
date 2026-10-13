/// Central place for all strongly-typed status/category enums used across the
/// application and persisted through Drift `textEnum` converters.
///
/// Keeping these here avoids "stringly-typed" statuses scattered across the UI
/// and guarantees the database and presentation layers stay in sync.
library;

/// Lifecycle state of a student in the hostel.
enum StudentStatus {
  active,
  left,
  pending,
  setCancelled;

  String get label => switch (this) {
        StudentStatus.active => 'Active',
        StudentStatus.left => 'Left',
        StudentStatus.pending => 'Pending',
        StudentStatus.setCancelled => 'Set Cancel',
      };

  /// Active residents occupy a bed on the Rooms screen.
  bool get occupiesRoom => this == StudentStatus.active;

  /// Left or set-cancelled — no longer a current resident.
  bool get isClosed =>
      this == StudentStatus.left || this == StudentStatus.setCancelled;
}

/// Status of a student's refundable security deposit.
enum DepositStatus {
  pending,
  paid,
  returned,
  adjusted;

  String get label => switch (this) {
        DepositStatus.pending => 'Pending',
        DepositStatus.paid => 'Paid',
        DepositStatus.returned => 'Returned',
        DepositStatus.adjusted => 'Adjusted',
      };
}

/// Payment status of a monthly bill. Derived from received vs total amounts.
enum PaymentStatus {
  paid,
  unpaid,
  partial;

  String get label => switch (this) {
        PaymentStatus.paid => 'Paid',
        PaymentStatus.unpaid => 'Unpaid',
        PaymentStatus.partial => 'Partial',
      };

  /// Wording used on Home / Rooms cards and in ledger exports.
  String get feeLabel => switch (this) {
        PaymentStatus.paid => 'Paid',
        PaymentStatus.unpaid => 'Unpaid',
        PaymentStatus.partial => 'Partial paid',
      };
}

/// Whether a remaining bill has a promised pay date, and if that date is due.
enum FeePromiseState {
  none,
  upcoming,
  dueToday,
  overdue;

  String get label => switch (this) {
        FeePromiseState.none => 'No date',
        FeePromiseState.upcoming => 'Promised',
        FeePromiseState.dueToday => 'Due today',
        FeePromiseState.overdue => 'Overdue',
      };
}

/// Filter for promised pay dates on Fee / Home.
enum FeePromiseFilter {
  all,
  promised,
  dueToday,
  overdue,
  noDate;

  String get label => switch (this) {
        FeePromiseFilter.all => 'All promises',
        FeePromiseFilter.promised => 'Has date',
        FeePromiseFilter.dueToday => 'Due today',
        FeePromiseFilter.overdue => 'Overdue',
        FeePromiseFilter.noDate => 'No date',
      };
}

/// How a payment was collected.
enum PaymentMethod {
  cash,
  bankTransfer,
  easypaisa,
  jazzcash,
  other;

  String get label => switch (this) {
        PaymentMethod.cash => 'Cash',
        PaymentMethod.bankTransfer => 'Bank Transfer',
        PaymentMethod.easypaisa => 'Easypaisa',
        PaymentMethod.jazzcash => 'JazzCash',
        PaymentMethod.other => 'Other',
      };
}

/// Roles that gate access to modules.
enum UserRole {
  superAdmin,
  manager,
  accountant,
  viewer;

  String get label => switch (this) {
        UserRole.superAdmin => 'Super Admin',
        UserRole.manager => 'Manager',
        UserRole.accountant => 'Accountant',
        UserRole.viewer => 'Viewer',
      };
}

/// Whether a staff/admin account can currently sign in.
enum UserStatus {
  active,
  disabled;

  String get label => switch (this) {
        UserStatus.active => 'Active',
        UserStatus.disabled => 'Disabled',
      };
}

/// Type of a scanned/attached student document.
enum DocumentType {
  cnic,
  guardianCnic,
  admissionForm,
  agreement,
  other;

  String get label => switch (this) {
        DocumentType.cnic => 'CNIC',
        DocumentType.guardianCnic => 'Guardian CNIC',
        DocumentType.admissionForm => 'Admission Form',
        DocumentType.agreement => 'Agreement',
        DocumentType.other => 'Other',
      };
}

/// Priority of a complaint / maintenance ticket.
enum ComplaintPriority {
  low,
  medium,
  high,
  urgent;

  String get label => switch (this) {
        ComplaintPriority.low => 'Low',
        ComplaintPriority.medium => 'Medium',
        ComplaintPriority.high => 'High',
        ComplaintPriority.urgent => 'Urgent',
      };
}

/// Lifecycle of a complaint / maintenance ticket.
enum ComplaintStatus {
  open,
  inProgress,
  resolved,
  closed;

  String get label => switch (this) {
        ComplaintStatus.open => 'Open',
        ComplaintStatus.inProgress => 'In Progress',
        ComplaintStatus.resolved => 'Resolved',
        ComplaintStatus.closed => 'Closed',
      };
}

/// Physical condition of an inventory asset.
enum AssetCondition {
  good,
  fair,
  poor,
  damaged;

  String get label => switch (this) {
        AssetCondition.good => 'Good',
        AssetCondition.fair => 'Fair',
        AssetCondition.poor => 'Poor',
        AssetCondition.damaged => 'Damaged',
      };
}

/// Approval state of a student leave / exit request.
enum LeaveStatus {
  pending,
  approved,
  rejected;

  String get label => switch (this) {
        LeaveStatus.pending => 'Pending',
        LeaveStatus.approved => 'Approved',
        LeaveStatus.rejected => 'Rejected',
      };
}

/// Derived occupancy state of a room. Never persisted — always calculated.
enum RoomStatus {
  empty,
  available,
  full,
  overCapacity;

  String get label => switch (this) {
        RoomStatus.empty => 'Empty',
        RoomStatus.available => 'Available',
        RoomStatus.full => 'Full',
        RoomStatus.overCapacity => 'Over Capacity',
      };
}
