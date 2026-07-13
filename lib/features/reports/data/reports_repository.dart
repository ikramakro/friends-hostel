import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../domain/report_result.dart';

/// Builds every report as a [ReportResult]. All aggregation lives here; the
/// screen only renders and exports the returned structure.
class ReportsRepository {
  ReportsRepository(this._db);

  final AppDatabase _db;

  Future<String> _symbol() async =>
      (await _db.settingsDao.getSettings())?.currencySymbol ?? 'PKR';

  Future<ReportResult> build(ReportType type, DateTime month) async {
    return switch (type) {
      ReportType.monthlyIncome => _monthlyIncome(month),
      ReportType.monthlyDues => _monthlyDues(month),
      ReportType.studentLedger => _studentLedger(),
      ReportType.roomOccupancy => _roomOccupancy(),
      ReportType.expenses => _expenses(month),
      ReportType.netProfit => _netProfit(month),
      ReportType.securityDeposits => _securityDeposits(),
      ReportType.paymentMethods => _paymentMethods(month),
      ReportType.leftStudents => _leftStudents(),
      ReportType.complaints => _complaints(),
    };
  }

  Future<ReportResult> _monthlyIncome(DateTime month) async {
    final sym = await _symbol();
    final normalized = DateUtilsX.firstOfMonth(month);
    final bills = await _db.billingDao.getForMonth(normalized);
    bills.sort((a, b) => a.studentNameSnapshot.compareTo(b.studentNameSnapshot));
    final rows = [
      for (final b in bills)
        [
          b.studentId,
          b.studentNameSnapshot,
          Formatters.currency(b.totalBill, symbol: sym),
          Formatters.currency(b.received, symbol: sym),
          Formatters.currency(b.remaining, symbol: sym),
          b.paymentStatus.label,
        ],
    ];
    final expected = bills.fold<double>(0, (s, b) => s + b.totalBill);
    final received = bills.fold<double>(0, (s, b) => s + b.received);
    return ReportResult(
      title: 'Monthly Income Report',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Student ID', 'Name', 'Total Bill', 'Received', 'Remaining', 'Status'],
      rows: rows,
      summary: [
        ('Bills', '${bills.length}'),
        ('Expected', Formatters.currency(expected, symbol: sym)),
        ('Received', Formatters.currency(received, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _monthlyDues(DateTime month) async {
    final sym = await _symbol();
    final normalized = DateUtilsX.firstOfMonth(month);
    final bills = (await _db.billingDao.getForMonth(normalized))
        .where((b) => b.remaining > 0)
        .toList()
      ..sort((a, b) => b.remaining.compareTo(a.remaining));
    final rows = [
      for (final b in bills)
        [
          b.studentId,
          b.studentNameSnapshot,
          b.roomNoSnapshot ?? '-',
          Formatters.currency(b.remaining, symbol: sym),
          b.paymentStatus.label,
        ],
    ];
    final dues = bills.fold<double>(0, (s, b) => s + b.remaining);
    return ReportResult(
      title: 'Monthly Dues Report',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Student ID', 'Name', 'Room', 'Remaining', 'Status'],
      rows: rows,
      summary: [
        ('Students with dues', '${bills.length}'),
        ('Total Dues', Formatters.currency(dues, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _studentLedger() async {
    final sym = await _symbol();
    final students = await _db.studentsDao.getAll();
    final rows = <List<String>>[];
    for (final s in students) {
      final bills = await _db.billingDao.historyForStudent(s.studentId);
      final billed = bills.fold<double>(0, (a, b) => a + b.totalBill);
      final received = bills.fold<double>(0, (a, b) => a + b.received);
      final remaining = bills.fold<double>(0, (a, b) => a + b.remaining);
      rows.add([
        s.studentId,
        s.name,
        s.status.label,
        Formatters.currency(billed, symbol: sym),
        Formatters.currency(received, symbol: sym),
        Formatters.currency(remaining, symbol: sym),
      ]);
    }
    return ReportResult(
      title: 'Student Ledger',
      subtitle: 'All students · lifetime totals',
      columns: const ['Student ID', 'Name', 'Status', 'Billed', 'Received', 'Outstanding'],
      rows: rows,
      summary: [('Students', '${students.length}')],
    );
  }

  Future<ReportResult> _roomOccupancy() async {
    final rooms = await _db.roomsDao.getAll();
    final rows = <List<String>>[];
    var totalBeds = 0;
    var occupied = 0;
    for (final r in rooms) {
      final students = await _db.studentsDao.activeInRoom(r.roomNo);
      totalBeds += r.totalBeds;
      occupied += students.length;
      final status = students.isEmpty
          ? 'Empty'
          : students.length > r.totalBeds
              ? 'Over Capacity'
              : students.length == r.totalBeds
                  ? 'Full'
                  : 'Available';
      rows.add([
        r.roomNo,
        r.floorSection ?? '-',
        '${r.totalBeds}',
        '${students.length}',
        '${(r.totalBeds - students.length).clamp(-99, 99)}',
        status,
      ]);
    }
    return ReportResult(
      title: 'Room Occupancy Report',
      subtitle: '${rooms.length} rooms',
      columns: const ['Room', 'Section', 'Beds', 'Occupied', 'Available', 'Status'],
      rows: rows,
      summary: [
        ('Total Beds', '$totalBeds'),
        ('Occupied', '$occupied'),
        ('Available', '${totalBeds - occupied}'),
      ],
    );
  }

  Future<ReportResult> _expenses(DateTime month) async {
    final sym = await _symbol();
    final normalized = DateUtilsX.firstOfMonth(month);
    final next = DateUtilsX.firstOfNextMonth(normalized);
    final all = await _db.expensesDao.watchAll().first;
    final scoped = all
        .where((e) => !e.date.isBefore(normalized) && e.date.isBefore(next))
        .toList();
    final rows = [
      for (final e in scoped)
        [
          Formatters.date(e.date),
          e.category,
          e.description ?? '-',
          e.paymentMethod.label,
          Formatters.currency(e.amount, symbol: sym),
        ],
    ];
    final total = scoped.fold<double>(0, (s, e) => s + e.amount);
    return ReportResult(
      title: 'Expense Report',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Date', 'Category', 'Description', 'Method', 'Amount'],
      rows: rows,
      summary: [
        ('Entries', '${scoped.length}'),
        ('Total', Formatters.currency(total, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _netProfit(DateTime month) async {
    final sym = await _symbol();
    final normalized = DateUtilsX.firstOfMonth(month);
    final next = DateUtilsX.firstOfNextMonth(normalized);
    final received = await _db.paymentsDao.receivedForMonth(normalized);
    final expenses = await _db.expensesDao.totalForRange(normalized, next);
    final expected = await _db.billingDao.expectedIncomeForMonth(normalized);
    final net = received - expenses;
    return ReportResult(
      title: 'Net Profit Report',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Metric', 'Amount'],
      rows: [
        ['Expected Income', Formatters.currency(expected, symbol: sym)],
        ['Total Received', Formatters.currency(received, symbol: sym)],
        ['Total Expenses', Formatters.currency(expenses, symbol: sym)],
        ['Net Profit', Formatters.currency(net, symbol: sym)],
      ],
      summary: [('Net Profit', Formatters.currency(net, symbol: sym))],
    );
  }

  Future<ReportResult> _securityDeposits() async {
    final sym = await _symbol();
    final students = await _db.studentsDao.getAll();
    final withDeposit = students.where((s) => s.securityDeposit > 0).toList();
    final rows = [
      for (final s in withDeposit)
        [
          s.studentId,
          s.name,
          Formatters.currency(s.securityDeposit, symbol: sym),
          s.securityDepositStatus.label,
        ],
    ];
    final paid = withDeposit
        .where((s) => s.securityDepositStatus == DepositStatus.paid)
        .fold<double>(0, (a, s) => a + s.securityDeposit);
    return ReportResult(
      title: 'Security Deposit Report',
      subtitle: 'All students',
      columns: const ['Student ID', 'Name', 'Deposit', 'Status'],
      rows: rows,
      summary: [('Collected (Paid)', Formatters.currency(paid, symbol: sym))],
    );
  }

  Future<ReportResult> _paymentMethods(DateTime month) async {
    final sym = await _symbol();
    final normalized = DateUtilsX.firstOfMonth(month);
    final payments = (await _db.paymentsDao.watchAll().first)
        .where((p) => DateUtilsX.firstOfMonth(p.month) == normalized)
        .toList();
    final totals = <PaymentMethod, double>{};
    final counts = <PaymentMethod, int>{};
    for (final p in payments) {
      totals[p.paymentMethod] = (totals[p.paymentMethod] ?? 0) + p.amountPaid;
      counts[p.paymentMethod] = (counts[p.paymentMethod] ?? 0) + 1;
    }
    final rows = [
      for (final m in PaymentMethod.values)
        if ((counts[m] ?? 0) > 0)
          [
            m.label,
            '${counts[m]}',
            Formatters.currency(totals[m] ?? 0, symbol: sym),
          ],
    ];
    final total = totals.values.fold<double>(0, (a, b) => a + b);
    return ReportResult(
      title: 'Payment Method Summary',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Method', 'Count', 'Total'],
      rows: rows,
      summary: [
        ('Payments', '${payments.length}'),
        ('Total', Formatters.currency(total, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _leftStudents() async {
    final students = (await _db.studentsDao.getAll())
        .where((s) => s.status == StudentStatus.left)
        .toList();
    final rows = [
      for (final s in students)
        [
          s.studentId,
          s.name,
          s.roomNo ?? '-',
          Formatters.date(s.joiningDate),
          Formatters.date(s.leavingDate),
        ],
    ];
    return ReportResult(
      title: 'Left Students Report',
      subtitle: 'Students who have left',
      columns: const ['Student ID', 'Name', 'Room', 'Joined', 'Left'],
      rows: rows,
      summary: [('Left Students', '${students.length}')],
    );
  }

  Future<ReportResult> _complaints() async {
    final complaints = await _db.complaintsDao.watchAll().first;
    final rows = [
      for (final c in complaints)
        [
          c.complaintId,
          c.title,
          c.roomNo ?? '-',
          c.priority.label,
          c.status.label,
          Formatters.date(c.createdAt),
        ],
    ];
    final open = complaints
        .where((c) =>
            c.status == ComplaintStatus.open ||
            c.status == ComplaintStatus.inProgress)
        .length;
    return ReportResult(
      title: 'Complaints Report',
      subtitle: 'All complaints',
      columns: const ['ID', 'Title', 'Room', 'Priority', 'Status', 'Created'],
      rows: rows,
      summary: [
        ('Total', '${complaints.length}'),
        ('Open / In Progress', '$open'),
      ],
    );
  }
}
