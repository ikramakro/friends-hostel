import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/room_order.dart';
import '../../../core/utils/student_names.dart';
import '../../billing/domain/fee_promise.dart';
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
      ReportType.promisedFees => _promisedFees(month),
      ReportType.studentLedger => _studentLedger(month),
      ReportType.roomOccupancy => _roomOccupancy(),
      ReportType.expenses => _expenses(month),
      ReportType.netProfit => _netProfit(month),
      ReportType.securityDeposits => _securityDeposits(),
      ReportType.paymentMethods => _paymentMethods(month),
      ReportType.leftStudents => _leftStudents(),
      ReportType.setCancelled => _setCancelled(),
      ReportType.complaints => _complaints(),
    };
  }

  Future<Map<String, String>> _sectionByRoom() async {
    final rooms = await _db.roomsDao.getAll();
    return {
      for (final room in rooms)
        room.roomNo: (room.floorSection ?? '').trim().isEmpty
            ? '-'
            : room.floorSection!,
    };
  }

  Future<Map<String, String>> _studentNames() async =>
      StudentNames.index(await _db.studentsDao.getAll());

  Future<Map<String, StudentStatus>> _studentStatus() async => {
        for (final student in await _db.studentsDao.getAll())
          student.studentId: student.status,
      };

  bool _omitOpenSeatBill(MonthlyBill bill, StudentStatus? status) {
    if (status == StudentStatus.setCancelled) return true;
    return status == StudentStatus.left &&
        bill.paymentStatus == PaymentStatus.unpaid;
  }

  Future<Map<String, String?>> _bedsByStudent() async => {
        for (final s in await _db.studentsDao.getAll()) s.studentId: s.bedNo,
      };

  void _sortBills(
    List<MonthlyBill> bills, {
    required Map<String, String> names,
    required Map<String, String?> beds,
  }) {
    bills.sort((a, b) => RoomOrder.compareWalk(
          a.roomNoSnapshot,
          b.roomNoSnapshot,
          bedA: beds[a.studentId],
          bedB: beds[b.studentId],
          nameA: StudentNames.resolve(names, a.studentId, a.studentNameSnapshot),
          nameB: StudentNames.resolve(names, b.studentId, b.studentNameSnapshot),
        ));
  }

  Future<ReportResult> _monthlyIncome(DateTime month) async {
    final sym = await _symbol();
    final sections = await _sectionByRoom();
    final names = await _studentNames();
    final normalized = DateUtilsX.firstOfMonth(month);
    final statusById = await _studentStatus();
    final beds = await _bedsByStudent();
    final bills = [
      for (final bill in await _db.billingDao.getForMonth(normalized))
        if (!_omitOpenSeatBill(bill, statusById[bill.studentId])) bill,
    ];
    _sortBills(bills, names: names, beds: beds);
    final byStudent = await _studentsById();
    final payments = await _paymentsForMonth(normalized);
    final rows = [
      for (var i = 0; i < bills.length; i++)
        [
          '${i + 1}',
          bills[i].studentId,
          StudentNames.resolve(
            names,
            bills[i].studentId,
            bills[i].studentNameSnapshot,
          ),
          bills[i].roomNoSnapshot ?? '-',
          sections[bills[i].roomNoSnapshot] ?? '-',
          Formatters.currency(bills[i].totalBill, symbol: sym),
          Formatters.currency(bills[i].received, symbol: sym),
          Formatters.currency(bills[i].remaining, symbol: sym),
          bills[i].paymentStatus.feeLabel,
        ],
    ];
    final excelRows = _excelForBills(
      bills: bills,
      byStudent: byStudent,
      names: names,
      sections: sections,
      payments: payments,
    );
    final expected = bills.fold<double>(0, (s, b) => s + b.totalBill);
    final received = bills.fold<double>(0, (s, b) => s + b.received);
    var paid = 0, partial = 0, unpaid = 0;
    for (final b in bills) {
      switch (b.paymentStatus) {
        case PaymentStatus.paid:
          paid++;
        case PaymentStatus.partial:
          partial++;
        case PaymentStatus.unpaid:
          unpaid++;
      }
    }
    return ReportResult(
      title: 'Monthly Income Report',
      subtitle: '${Formatters.monthLong(normalized)} · rooms G, F, HA, C, HB',
      columns: const [
        'S. No',
        'Student ID',
        'Name',
        'Room',
        'Section',
        'Total Bill',
        'Received',
        'Remaining',
        'Status',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [
        ('Bills', '${bills.length}'),
        ('Paid', '$paid'),
        ('Partial paid', '$partial'),
        ('Unpaid', '$unpaid'),
        ('Expected', Formatters.currency(expected, symbol: sym)),
        ('Received', Formatters.currency(received, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _monthlyDues(DateTime month) async {
    final sym = await _symbol();
    final sections = await _sectionByRoom();
    final normalized = DateUtilsX.firstOfMonth(month);
    final names = await _studentNames();
    final statusById = await _studentStatus();
    final beds = await _bedsByStudent();
    final bills = [
      for (final bill in await _db.billingDao.getForMonth(normalized))
        if (bill.remaining > 0 &&
            !_omitOpenSeatBill(bill, statusById[bill.studentId]))
          bill,
    ];
    _sortBills(bills, names: names, beds: beds);
    final byStudent = await _studentsById();
    final payments = await _paymentsForMonth(normalized);
    final rows = [
      for (var i = 0; i < bills.length; i++)
        [
          '${i + 1}',
          bills[i].studentId,
          StudentNames.resolve(
            names,
            bills[i].studentId,
            bills[i].studentNameSnapshot,
          ),
          bills[i].roomNoSnapshot ?? '-',
          sections[bills[i].roomNoSnapshot] ?? '-',
          Formatters.currency(bills[i].remaining, symbol: sym),
          FeePromise.label(bills[i]),
          (bills[i].promisedNote ?? '').trim().isEmpty
              ? '-'
              : bills[i].promisedNote!.trim(),
          bills[i].paymentStatus.feeLabel,
        ],
    ];
    final excelRows = _excelForBills(
      bills: bills,
      byStudent: byStudent,
      names: names,
      sections: sections,
      payments: payments,
    );
    final dues = bills.fold<double>(0, (s, b) => s + b.remaining);
    final promised = bills.where((b) => b.promisedPayDate != null).length;
    final overdue = bills
        .where((b) => FeePromise.of(b) == FeePromiseState.overdue)
        .length;
    return ReportResult(
      title: 'Monthly Dues Report',
      subtitle: '${Formatters.monthLong(normalized)} · rooms G, F, HA, C, HB',
      columns: const [
        'S. No',
        'Student ID',
        'Name',
        'Room',
        'Section',
        'Remaining',
        'Promise',
        'Note',
        'Status',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [
        ('Students with dues', '${bills.length}'),
        ('Promised', '$promised'),
        ('Overdue', '$overdue'),
        ('Total Dues', Formatters.currency(dues, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _promisedFees(DateTime month) async {
    final sym = await _symbol();
    final sections = await _sectionByRoom();
    final names = await _studentNames();
    final normalized = DateUtilsX.firstOfMonth(month);
    final statusById = await _studentStatus();
    final beds = await _bedsByStudent();
    final bills = [
      for (final bill in await _db.billingDao.getForMonth(normalized))
        if (bill.remaining > 0 &&
            bill.promisedPayDate != null &&
            !_omitOpenSeatBill(bill, statusById[bill.studentId]))
          bill,
    ];
    _sortBills(bills, names: names, beds: beds);
    final byStudent = await _studentsById();
    final payments = await _paymentsForMonth(normalized);
    final rows = [
      for (var i = 0; i < bills.length; i++)
        [
          '${i + 1}',
          bills[i].studentId,
          StudentNames.resolve(
            names,
            bills[i].studentId,
            bills[i].studentNameSnapshot,
          ),
          bills[i].roomNoSnapshot ?? '-',
          sections[bills[i].roomNoSnapshot] ?? '-',
          Formatters.currency(bills[i].remaining, symbol: sym),
          FeePromise.label(bills[i]),
          (bills[i].promisedNote ?? '').trim().isEmpty
              ? '-'
              : bills[i].promisedNote!.trim(),
          bills[i].paymentStatus.feeLabel,
        ],
    ];
    final excelRows = _excelForBills(
      bills: bills,
      byStudent: byStudent,
      names: names,
      sections: sections,
      payments: payments,
    );
    final due = bills.fold<double>(0, (s, b) => s + b.remaining);
    var overdue = 0, today = 0, upcoming = 0;
    for (final bill in bills) {
      switch (FeePromise.of(bill)) {
        case FeePromiseState.overdue:
          overdue++;
        case FeePromiseState.dueToday:
          today++;
        case FeePromiseState.upcoming:
          upcoming++;
        case FeePromiseState.none:
          break;
      }
    }
    return ReportResult(
      title: 'Promised Fees Report',
      subtitle: '${Formatters.monthLong(normalized)} · rooms G, F, HA, C, HB',
      columns: const [
        'S. No',
        'Student ID',
        'Name',
        'Room',
        'Section',
        'Remaining',
        'Promise',
        'Note',
        'Status',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [
        ('Promised', '${bills.length}'),
        ('Overdue', '$overdue'),
        ('Due today', '$today'),
        ('Upcoming', '$upcoming'),
        ('Amount', Formatters.currency(due, symbol: sym)),
      ],
    );
  }

  Future<ReportResult> _studentLedger(DateTime month) async {
    final sym = await _symbol();
    final students = [
      for (final s in await _db.studentsDao.getAll())
        if (s.status != StudentStatus.setCancelled) s,
    ];
    RoomOrder.sortStudents(students);
    final normalized = DateUtilsX.firstOfMonth(month);
    final monthBills = {
      for (final bill in await _db.billingDao.getForMonth(normalized))
        bill.studentId: bill,
    };
    final lifetimeOutstanding = <String, double>{};
    for (final bill in await _db.billingDao.watchAll().first) {
      lifetimeOutstanding[bill.studentId] =
          (lifetimeOutstanding[bill.studentId] ?? 0) + bill.remaining;
    }

    var paid = 0;
    var partial = 0;
    var unpaid = 0;
    var noBill = 0;
    final rows = <List<String>>[];
    final excelRows = <List<String>>[];
    final sections = await _sectionByRoom();
    final payments = await _paymentsForMonth(normalized);
    for (var i = 0; i < students.length; i++) {
      final s = students[i];
      final bill = monthBills[s.studentId];
      switch (bill?.paymentStatus) {
        case PaymentStatus.paid:
          paid++;
        case PaymentStatus.partial:
          partial++;
        case PaymentStatus.unpaid:
          unpaid++;
        case null:
          noBill++;
      }
      rows.add([
        '${i + 1}',
        s.name,
        s.roomNo ?? '-',
        bill?.paymentStatus.feeLabel ?? 'No bill',
        Formatters.currency(bill?.totalBill ?? 0, symbol: sym),
        Formatters.currency(bill?.received ?? 0, symbol: sym),
        Formatters.currency(bill?.remaining ?? 0, symbol: sym),
        Formatters.currency(lifetimeOutstanding[s.studentId] ?? 0, symbol: sym),
      ]);
      excelRows.add(
        _ReportExcel.studentBillRow(
          serial: '${i + 1}',
          student: s,
          fallbackId: s.studentId,
          fallbackName: s.name,
          fallbackRoom: s.roomNo,
          sections: sections,
          bill: bill,
          payments: payments[s.studentId] ?? const [],
          lifetimeOutstanding: lifetimeOutstanding[s.studentId] ?? 0,
        ),
      );
    }
    return ReportResult(
      title: 'Student Ledger',
      subtitle: '${Formatters.monthLong(normalized)} · rooms G, F, HA, C, HB',
      columns: const [
        'S. No',
        'Name',
        'Room',
        'Fee status',
        'Billed',
        'Received',
        'Remaining',
        'Lifetime outstanding',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [
        ('Students', '${students.length}'),
        ('Paid', '$paid'),
        ('Partial paid', '$partial'),
        ('Unpaid', '$unpaid'),
        ('No bill', '$noBill'),
      ],
    );
  }

  Future<ReportResult> _roomOccupancy() async {
    final rooms = await _db.roomsDao.getAll();
    RoomOrder.sortRooms(rooms);
    final rows = <List<String>>[];
    final excelRows = <List<String>>[];
    var totalBeds = 0;
    var occupied = 0;
    for (final r in rooms) {
      final students = await _db.studentsDao.activeInRoom(r.roomNo);
      RoomOrder.sortStudents(students);
      totalBeds += r.totalBeds;
      occupied += students.length;
      final status = students.isEmpty
          ? 'Empty'
          : students.length > r.totalBeds
              ? 'Over Capacity'
              : students.length == r.totalBeds
                  ? 'Full'
                  : 'Available';
      final occupantNames = [
        for (final s in students) '${s.bedNo ?? '-'} ${s.name}'.trim(),
      ].join('; ');
      rows.add([
        r.roomNo,
        r.floorSection ?? '-',
        '${r.totalBeds}',
        '${students.length}',
        '${(r.totalBeds - students.length).clamp(-99, 99)}',
        status,
      ]);
      excelRows.add([
        r.roomNo,
        r.floorSection ?? '-',
        '${r.totalBeds}',
        '${students.length}',
        '${(r.totalBeds - students.length).clamp(-99, 99)}',
        status,
        occupantNames.isEmpty ? '-' : occupantNames,
        [
          for (final s in students) s.studentId,
        ].join('; '),
        [
          for (final s in students)
            if ((s.contact ?? '').trim().isNotEmpty) s.contact!.trim(),
        ].join('; '),
        r.notes ?? '-',
      ]);
    }
    return ReportResult(
      title: 'Room Occupancy Report',
      subtitle: '${rooms.length} rooms · G, F, HA, C, HB',
      columns: const ['Room', 'Section', 'Beds', 'Occupied', 'Available', 'Status'],
      rows: rows,
      exportColumns: const [
        'Room',
        'Section',
        'Beds',
        'Occupied',
        'Available',
        'Status',
        'Occupants (bed name)',
        'Student IDs',
        'Mobiles',
        'Room notes',
      ],
      exportRows: excelRows,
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
    final excelRows = [
      for (final e in scoped)
        [
          e.expenseId,
          Formatters.date(e.date),
          e.category,
          e.description ?? '-',
          _ReportExcel.amount(e.amount),
          e.paidBy ?? '-',
          e.paymentMethod.label,
          e.remarks ?? '-',
        ],
    ];
    final total = scoped.fold<double>(0, (s, e) => s + e.amount);
    return ReportResult(
      title: 'Expense Report',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Date', 'Category', 'Description', 'Method', 'Amount'],
      rows: rows,
      exportColumns: const [
        'Expense ID',
        'Date',
        'Category',
        'Description',
        'Amount',
        'Paid by',
        'Method',
        'Remarks',
      ],
      exportRows: excelRows,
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
    final statusById = await _studentStatus();
    final expected = [
      for (final bill in await _db.billingDao.getForMonth(normalized))
        if (!_omitOpenSeatBill(bill, statusById[bill.studentId])) bill,
    ].fold<double>(0, (sum, bill) => sum + bill.totalBill);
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
    final sections = await _sectionByRoom();
    final students = await _db.studentsDao.getAll();
    final withDeposit = students.where((s) => s.securityDeposit > 0).toList();
    RoomOrder.sortStudents(withDeposit);
    final rows = [
      for (final s in withDeposit)
        [
          s.studentId,
          s.name,
          s.roomNo ?? '-',
          sections[s.roomNo] ?? '-',
          Formatters.currency(s.securityDeposit, symbol: sym),
          s.securityDepositStatus.label,
        ],
    ];
    final excelRows = [
      for (var i = 0; i < withDeposit.length; i++)
        _ReportExcel.studentBillRow(
          serial: '${i + 1}',
          student: withDeposit[i],
          fallbackId: withDeposit[i].studentId,
          fallbackName: withDeposit[i].name,
          fallbackRoom: withDeposit[i].roomNo,
          sections: sections,
        ),
    ];
    final paid = withDeposit
        .where((s) => s.securityDepositStatus == DepositStatus.paid)
        .fold<double>(0, (a, s) => a + s.securityDeposit);
    return ReportResult(
      title: 'Security Deposit Report',
      subtitle: 'All students · rooms G, F, HA, C, HB',
      columns: const [
        'Student ID',
        'Name',
        'Room',
        'Section',
        'Deposit',
        'Status',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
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
    final students = await _studentsById();
    final sections = await _sectionByRoom();
    payments.sort((a, b) => a.date.compareTo(b.date));
    final excelRows = [
      for (final p in payments)
        [
          Formatters.date(p.date),
          p.paymentId,
          p.receiptNo,
          p.sNo ?? '-',
          p.studentId,
          StudentNames.resolve(
            {
              for (final s in students.entries) s.key: s.value.name,
            },
            p.studentId,
            p.studentNameSnapshot,
          ),
          students[p.studentId]?.roomNo ?? '-',
          students[p.studentId]?.bedNo ?? '-',
          sections[students[p.studentId]?.roomNo] ?? '-',
          Formatters.monthLong(p.month),
          _ReportExcel.amount(p.amountPaid),
          p.paymentMethod.label,
          p.receivedBy ?? '-',
          p.remarks ?? '-',
        ],
    ];
    final total = totals.values.fold<double>(0, (a, b) => a + b);
    return ReportResult(
      title: 'Payment Method Summary',
      subtitle: Formatters.monthLong(normalized),
      columns: const ['Method', 'Count', 'Total'],
      rows: rows,
      exportColumns: const [
        'Date',
        'Payment ID',
        'Receipt No',
        'Paper S. No',
        'Student ID',
        'Name',
        'Room',
        'Bed',
        'Section',
        'Bill month',
        'Amount',
        'Method',
        'Received by',
        'Remarks',
      ],
      exportRows: excelRows,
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
    RoomOrder.sortStudents(students);
    final sections = await _sectionByRoom();
    final rows = [
      for (final s in students)
        [
          s.studentId,
          s.name,
          s.roomNo ?? '-',
          sections[s.roomNo] ?? '-',
          Formatters.date(s.joiningDate),
          Formatters.date(s.leavingDate),
        ],
    ];
    final excelRows = [
      for (var i = 0; i < students.length; i++)
        _ReportExcel.studentBillRow(
          serial: '${i + 1}',
          student: students[i],
          fallbackId: students[i].studentId,
          fallbackName: students[i].name,
          fallbackRoom: students[i].roomNo,
          sections: sections,
        ),
    ];
    return ReportResult(
      title: 'Left Students Report',
      subtitle: 'Students who have left',
      columns: const ['Student ID', 'Name', 'Room', 'Section', 'Joined', 'Left'],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [('Left Students', '${students.length}')],
    );
  }

  Future<ReportResult> _setCancelled() async {
    final students = (await _db.studentsDao.getAll())
        .where((s) => s.status == StudentStatus.setCancelled)
        .toList();
    RoomOrder.sortStudents(students);
    final sections = await _sectionByRoom();
    final rows = [
      for (final s in students)
        [
          s.studentId,
          s.name,
          s.roomNo ?? '-',
          s.bedNo ?? '-',
          sections[s.roomNo] ?? '-',
          Formatters.date(s.joiningDate),
          Formatters.date(s.leavingDate),
        ],
    ];
    final excelRows = [
      for (var i = 0; i < students.length; i++)
        _ReportExcel.studentBillRow(
          serial: '${i + 1}',
          student: students[i],
          fallbackId: students[i].studentId,
          fallbackName: students[i].name,
          fallbackRoom: students[i].roomNo,
          sections: sections,
        ),
    ];
    return ReportResult(
      title: 'Set Cancel Report',
      subtitle: 'Students whose hostel set was cancelled',
      columns: const [
        'Student ID',
        'Name',
        'Room',
        'Bed',
        'Section',
        'Joined',
        'Cancelled',
      ],
      rows: rows,
      exportColumns: _ReportExcel.studentBillHeaders,
      exportRows: excelRows,
      summary: [('Set Cancel', '${students.length}')],
    );
  }

  Future<ReportResult> _complaints() async {
    final complaints = [...await _db.complaintsDao.watchAll().first]
      ..sort((a, b) => RoomOrder.compareWalk(
            a.roomNo,
            b.roomNo,
            nameA: a.title,
            nameB: b.title,
          ));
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
    final excelRows = [
      for (final c in complaints)
        [
          c.complaintId,
          c.title,
          c.description ?? '-',
          c.studentId ?? '-',
          c.roomNo ?? '-',
          c.priority.label,
          c.status.label,
          c.assignedTo ?? '-',
          Formatters.date(c.createdAt),
          Formatters.date(c.resolvedAt),
          c.remarks ?? '-',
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
      exportColumns: const [
        'ID',
        'Title',
        'Description',
        'Student ID',
        'Room',
        'Priority',
        'Status',
        'Assigned to',
        'Created',
        'Resolved',
        'Remarks',
      ],
      exportRows: excelRows,
      summary: [
        ('Total', '${complaints.length}'),
        ('Open / In Progress', '$open'),
      ],
    );
  }

  List<List<String>> _excelForBills({
    required List<MonthlyBill> bills,
    required Map<String, Student> byStudent,
    required Map<String, String> names,
    required Map<String, String> sections,
    required Map<String, List<Payment>> payments,
    Map<String, double> lifetimeOutstanding = const {},
  }) {
    return [
      for (var i = 0; i < bills.length; i++)
        _ReportExcel.studentBillRow(
          serial: '${i + 1}',
          student: byStudent[bills[i].studentId],
          fallbackId: bills[i].studentId,
          fallbackName: StudentNames.resolve(
            names,
            bills[i].studentId,
            bills[i].studentNameSnapshot,
          ),
          fallbackRoom: bills[i].roomNoSnapshot,
          sections: sections,
          bill: bills[i],
          payments: payments[bills[i].studentId] ?? const [],
          lifetimeOutstanding: lifetimeOutstanding[bills[i].studentId] ?? 0,
        ),
    ];
  }

  Future<Map<String, Student>> _studentsById() async => {
        for (final student in await _db.studentsDao.getAll())
          student.studentId: student,
      };

  Future<Map<String, List<Payment>>> _paymentsForMonth(DateTime month) async {
    final normalized = DateUtilsX.firstOfMonth(month);
    final grouped = <String, List<Payment>>{};
    for (final payment in await _db.paymentsDao.getAll()) {
      if (DateUtilsX.firstOfMonth(payment.month) != normalized) continue;
      grouped.putIfAbsent(payment.studentId, () => []).add(payment);
    }
    return grouped;
  }
}

class _ReportExcel {
  _ReportExcel._();

  static const studentBillHeaders = [
    'S. No',
    'Student ID',
    'Name',
    'Father Name',
    'CNIC',
    'Mobile',
    'Guardian Contact',
    'Room',
    'Bed',
    'Section',
    'Student status',
    'Date of Admission',
    'Date Left',
    'Permanent Address',
    'Present Address',
    'Institution',
    'Education Type',
    'Semester',
    'Nationality',
    'Monthly Rent',
    'Food Fee',
    'Security Deposit',
    'Deposit Status',
    'Student remarks',
    'Billing ID',
    'Bill month',
    'Bill date',
    'Slip No',
    'Bill Rent',
    'Bill Food',
    'Bill Others',
    'Discount',
    'Previous Balance',
    'Billed',
    'Received',
    'Remaining',
    'Fee status',
    'Promise date',
    'Promise note',
    'Bill remarks',
    'Payment IDs',
    'Receipt Nos',
    'Paper S. Nos',
    'Payment dates',
    'Payment amounts',
    'Payment methods',
    'Received by',
    'Payment remarks',
    'Lifetime outstanding',
  ];

  static String amount(num value) {
    if (value == value.roundToDouble()) return '${value.round()}';
    return value.toStringAsFixed(2);
  }

  static String _text(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? '-' : trimmed;
  }

  static List<String> studentBillRow({
    String? serial,
    Student? student,
    required String fallbackId,
    required String fallbackName,
    String? fallbackRoom,
    required Map<String, String> sections,
    MonthlyBill? bill,
    List<Payment> payments = const [],
    double lifetimeOutstanding = 0,
  }) {
    final room = student?.roomNo ?? fallbackRoom;
    final orderedPayments = [...payments]
      ..sort((a, b) => a.date.compareTo(b.date));
    return [
      serial ?? '-',
      _text(student?.studentId ?? fallbackId),
      _text(student?.name ?? fallbackName),
      _text(student?.fatherName),
      _text(student?.cnic),
      _text(student?.contact),
      _text(student?.guardianContact),
      _text(room),
      _text(student?.bedNo),
      _text(room == null ? null : sections[room]),
      student?.status.label ?? '-',
      Formatters.date(student?.joiningDate),
      Formatters.date(student?.leavingDate),
      _text(student?.address),
      _text(student?.presentAddress),
      _text(student?.institution),
      _text(student?.educationType),
      _text(student?.semester),
      _text(student?.nationality),
      student == null ? '-' : amount(student.monthlyRent),
      student == null ? '-' : amount(student.foodFee),
      student == null ? '-' : amount(student.securityDeposit),
      student?.securityDepositStatus.label ?? '-',
      _text(student?.notes),
      _text(bill?.billingId),
      bill == null ? '-' : Formatters.monthLong(bill.month),
      bill == null ? '-' : Formatters.date(bill.billDate),
      _text(bill?.slipNo),
      bill == null ? '-' : amount(bill.rent),
      bill == null ? '-' : amount(bill.food),
      bill == null ? '-' : amount(bill.others),
      bill == null ? '-' : amount(bill.discount),
      bill == null ? '-' : amount(bill.previousBalance),
      bill == null ? '-' : amount(bill.totalBill),
      bill == null ? '-' : amount(bill.received),
      bill == null ? '-' : amount(bill.remaining),
      bill?.paymentStatus.feeLabel ?? 'No bill',
      bill == null ? '-' : FeePromise.label(bill),
      _text(bill?.promisedNote),
      _text(bill?.remarks),
      _join(orderedPayments.map((p) => p.paymentId)),
      _join(orderedPayments.map((p) => p.receiptNo)),
      _join([
        for (final p in orderedPayments)
          if ((p.sNo ?? '').trim().isNotEmpty) p.sNo!.trim(),
      ]),
      _join(orderedPayments.map((p) => Formatters.date(p.date))),
      _join(orderedPayments.map((p) => amount(p.amountPaid))),
      _join(orderedPayments.map((p) => p.paymentMethod.label)),
      _join([
        for (final p in orderedPayments)
          if ((p.receivedBy ?? '').trim().isNotEmpty) p.receivedBy!.trim(),
      ]),
      _join([
        for (final p in orderedPayments)
          if ((p.remarks ?? '').trim().isNotEmpty) p.remarks!.trim(),
      ]),
      amount(lifetimeOutstanding),
    ];
  }

  static String _join(Iterable<String> values) {
    final parts = [
      for (final value in values)
        if (value.trim().isNotEmpty) value.trim(),
    ];
    return parts.isEmpty ? '-' : parts.join('; ');
  }
}
