import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:intl/intl.dart';

import '../../features/billing/data/billing_repository.dart';
import '../../features/expenses/data/expense_repository.dart';
import '../../features/payments/data/payment_repository.dart';
import '../../features/rooms/data/room_repository.dart';
import '../../features/students/data/student_repository.dart';
import '../constants/app_constants.dart';
import '../constants/enums.dart';
import '../database/app_database.dart';
import '../errors/app_exception.dart';
import '../utils/formatters.dart';
import '../utils/id_generator.dart';

enum BulkImportKind { rooms, students, payments, expenses }

class BulkRowIssue {
  const BulkRowIssue(this.row, this.message);
  final int row;
  final String message;
}

class BulkParseResult {
  const BulkParseResult({
    required this.kind,
    required this.rows,
    required this.issues,
  });

  final BulkImportKind kind;
  final List<Map<String, String>> rows;
  final List<BulkRowIssue> issues;

  int get readyCount => rows.length;
}

class BulkImportResult {
  const BulkImportResult({
    required this.created,
    required this.skipped,
    required this.issues,
    this.updated = 0,
    this.roomsCreated = 0,
    this.billsGenerated = 0,
  });

  final int created;
  final int skipped;
  final int updated;
  final List<BulkRowIssue> issues;
  final int roomsCreated;
  final int billsGenerated;
}

class BulkImportOptions {
  const BulkImportOptions({
    this.createMissingRooms = true,
    this.allowPaymentsWithoutBill = true,
    this.generateBills = false,
    this.matchExistingByContact = false,
    this.billMonth,
  });

  final bool createMissingRooms;
  final bool allowPaymentsWithoutBill;
  final bool generateBills;
  final bool matchExistingByContact;
  final DateTime? billMonth;
}

/// Parses CSV files and inserts rooms, students, payments, or expenses.
class BulkImportService {
  BulkImportService(this._db)
      : _rooms = RoomRepository(_db),
        _students = StudentRepository(_db),
        _payments = PaymentRepository(_db),
        _expenses = ExpenseRepository(_db),
        _billing = BillingRepository(_db);

  final AppDatabase _db;
  final RoomRepository _rooms;
  final StudentRepository _students;
  final PaymentRepository _payments;
  final ExpenseRepository _expenses;
  final BillingRepository _billing;

  String templateFileName(BulkImportKind kind) => switch (kind) {
        BulkImportKind.rooms => 'friends3_rooms_template.csv',
        BulkImportKind.students => 'friends3_students_template.csv',
        BulkImportKind.payments => 'friends3_payments_template.csv',
        BulkImportKind.expenses => 'friends3_expenses_template.csv',
      };

  String templateCsv(BulkImportKind kind) {
    final rows = switch (kind) {
      BulkImportKind.rooms => [
          ['room_no', 'section', 'beds', 'notes'],
          ['G1', 'Ground', '4', ''],
          ['HA1', 'Hall A', '6', ''],
        ],
      BulkImportKind.students => [
          [
            'name',
            'student_id',
            'father_name',
            'cnic',
            'contact',
            'guardian_contact',
            'address',
            'room_no',
            'bed_no',
            'joining_date',
            'status',
            'monthly_rent',
            'food_fee',
            'security_deposit',
            'deposit_status',
            'notes',
          ],
          [
            'Ali Khan',
            '',
            'Ahmed Khan',
            '',
            '03001234567',
            '',
            '',
            'G1',
            '1',
            '2026-09-01',
            'active',
            '12000',
            '5000',
            '0',
            'pending',
            '',
          ],
        ],
      BulkImportKind.payments => [
          [
            'student_id',
            'student_name',
            'amount',
            'month',
            'date',
            'method',
            's_no',
            'received_by',
            'remarks',
          ],
          [
            'STU-0001',
            '',
            '12000',
            '2026-09',
            '2026-09-05',
            'cash',
            '',
            '',
            '',
          ],
        ],
      BulkImportKind.expenses => [
          ['category', 'amount', 'date', 'description', 'paid_by', 'method', 'remarks'],
          ['Utilities', '8500', '2026-09-03', 'Electricity', '', 'cash', ''],
        ],
    };
    return Csv(addBom: true).encode(rows);
  }

  BulkParseResult parse(BulkImportKind kind, String raw) {
    final text = raw.replaceFirst(RegExp(r'^\uFEFF'), '').trim();
    if (text.isEmpty) {
      throw const ValidationException('The file is empty.');
    }
    List<List<dynamic>> table;
    try {
      table = csv.decode(text);
    } catch (_) {
      table = Csv(fieldDelimiter: ';', autoDetect: false).decode(text);
    }
    table = [
      for (final row in table)
        if (row.any((c) => '$c'.trim().isNotEmpty)) row,
    ];
    if (table.length < 2) {
      throw const ValidationException(
        'The file needs a header row and at least one data row.',
      );
    }

    final aliases = _aliases(kind);
    final headers = [
      for (final cell in table.first)
        aliases[_headerKey('$cell')] ?? _headerKey('$cell'),
    ];
    final required = _requiredHeaders(kind);
    for (final key in required) {
      if (!headers.contains(key)) {
        throw ValidationException(
          'Missing column "$key". Download the template and keep the header row.',
        );
      }
    }

    final rows = <Map<String, String>>[];
    final issues = <BulkRowIssue>[];
    for (var i = 1; i < table.length; i++) {
      final line = table[i];
      final map = <String, String>{};
      for (var c = 0; c < headers.length; c++) {
        final key = headers[c];
        if (key.isEmpty) continue;
        map[key] = c < line.length ? '${line[c]}'.trim() : '';
      }
      final error = _validateRow(kind, map);
      if (error != null) {
        issues.add(BulkRowIssue(i + 1, error));
        continue;
      }
      rows.add(map);
    }
    return BulkParseResult(kind: kind, rows: rows, issues: issues);
  }

  Future<BulkImportResult> importParsed(
    BulkParseResult parsed, {
    BulkImportOptions options = const BulkImportOptions(),
  }) async {
    return switch (parsed.kind) {
      BulkImportKind.rooms => _importRooms(parsed),
      BulkImportKind.students => _importStudents(parsed, options),
      BulkImportKind.payments => _importPayments(parsed, options),
      BulkImportKind.expenses => _importExpenses(parsed),
    };
  }

  Future<BulkImportResult> _importRooms(BulkParseResult parsed) async {
    final issues = [...parsed.issues];
    var created = 0;
    var skipped = 0;
    final seen = <String>{};
    for (final row in parsed.rows) {
      final roomNo = row['room_no']!.trim();
      if (seen.contains(roomNo.toLowerCase()) ||
          await _db.roomsDao.roomNoExists(roomNo)) {
        skipped++;
        issues.add(BulkRowIssue(0, 'Room "$roomNo" already exists — skipped.'));
        continue;
      }
      seen.add(roomNo.toLowerCase());
      final beds = int.tryParse(row['beds'] ?? '') ?? 0;
      try {
        await _rooms.addRoom(
          roomNo: roomNo,
          floorSection: _emptyToNull(row['section']),
          totalBeds: beds <= 0 ? 4 : beds,
          notes: _emptyToNull(row['notes']),
        );
        created++;
      } catch (e) {
        skipped++;
        issues.add(BulkRowIssue(0, e.toString()));
      }
    }
    return BulkImportResult(created: created, skipped: skipped, issues: issues);
  }

  Future<BulkImportResult> _importStudents(
    BulkParseResult parsed,
    BulkImportOptions options,
  ) async {
    final issues = [...parsed.issues];
    final settings = await _db.settingsDao.getSettings();
    var created = 0;
    var skipped = 0;
    var updated = 0;
    var roomsCreated = 0;
    var nextSeq = await _db.studentsDao.countAll() + 1;
    final usedIds = <String>{};
    final usedBeds = <String>{};
    final usedCnic = <String>{};
    final existingByPhone = <String, Student>{};

    for (final s in await _db.studentsDao.getAll()) {
      usedIds.add(s.studentId.toLowerCase());
      if ((s.cnic ?? '').trim().isNotEmpty) {
        usedCnic.add(s.cnic!.trim().toLowerCase());
      }
      if (s.status == StudentStatus.active &&
          (s.roomNo ?? '').isNotEmpty &&
          (s.bedNo ?? '').isNotEmpty) {
        usedBeds.add('${s.roomNo}|${s.bedNo}'.toLowerCase());
      }
      final phone = _digits(s.contact);
      if (phone != null) existingByPhone[phone] = s;
    }

    for (final row in parsed.rows) {
      final name = row['name']!.trim();
      final contact = _emptyToNull(row['contact']);
      final phone = _digits(contact);
      final matched = options.matchExistingByContact && phone != null
          ? existingByPhone[phone]
          : null;

      var studentId = (row['student_id'] ?? '').trim();
      if (matched != null) {
        studentId = matched.studentId;
      } else if (studentId.isEmpty) {
        do {
          studentId = IdGenerator.student(nextSeq++);
        } while (usedIds.contains(studentId.toLowerCase()));
      }
      if (matched == null && usedIds.contains(studentId.toLowerCase())) {
        skipped++;
        issues.add(
            BulkRowIssue(0, 'Student ID "$studentId" already exists — skipped.'));
        continue;
      }
      final cnic = _emptyToNull(row['cnic']);
      if (cnic != null &&
          usedCnic.contains(cnic.toLowerCase()) &&
          matched?.cnic?.toLowerCase() != cnic.toLowerCase()) {
        skipped++;
        issues.add(BulkRowIssue(0, 'CNIC "$cnic" already exists — skipped.'));
        continue;
      }
      final roomNo = _normalizeRoom(row['room_no']) ?? matched?.roomNo;
      final bedNo = _emptyToNull(row['bed_no']) ?? matched?.bedNo;
      final status = _parseStatus(row['status']) ??
          matched?.status ??
          StudentStatus.active;
      if (status == StudentStatus.active &&
          roomNo != null &&
          bedNo != null) {
        final key = '$roomNo|$bedNo'.toLowerCase();
        final ownKey =
            '${matched?.roomNo}|${matched?.bedNo}'.toLowerCase();
        if (usedBeds.contains(key) && key != ownKey) {
          skipped++;
          issues.add(BulkRowIssue(
              0, '$name: Room $roomNo / Bed $bedNo is already taken — skipped.'));
          continue;
        }
      }
      if (roomNo != null &&
          options.createMissingRooms &&
          !await _db.roomsDao.roomNoExists(roomNo)) {
        await _rooms.addRoom(
          roomNo: roomNo,
          totalBeds: settings?.defaultBedsPerRoom ?? 4,
        );
        roomsCreated++;
      }

      final rent = _money(
        row['monthly_rent'],
        matched?.monthlyRent ?? settings?.defaultRent,
      );
      final food = _money(
        row['food_fee'],
        matched?.foodFee ?? settings?.defaultFoodFee,
      );

      try {
        final resolvedCnic = cnic ?? matched?.cnic;
        final entry = StudentsCompanion(
          studentId: Value(studentId),
          name: Value(name),
          fatherName: Value(
            _emptyToNull(row['father_name']) ?? matched?.fatherName,
          ),
          cnic: Value(resolvedCnic),
          contact: Value(contact ?? matched?.contact),
          guardianContact: Value(
            _emptyToNull(row['guardian_contact']) ?? matched?.guardianContact,
          ),
          address: Value(_emptyToNull(row['address']) ?? matched?.address),
          presentAddress: Value(
            _emptyToNull(row['present_address']) ?? matched?.presentAddress,
          ),
          institution: Value(
            _emptyToNull(row['institution']) ?? matched?.institution,
          ),
          nationality: Value(
            _emptyToNull(row['nationality']) ?? matched?.nationality,
          ),
          educationType: Value(_educationType(row, matched)),
          semester: Value(_semester(row, matched)),
          roomNo: Value(roomNo),
          bedNo: Value(bedNo),
          joiningDate: Value(
            _parseDate(row['joining_date'] ?? '') ?? matched?.joiningDate,
          ),
          status: Value(status),
          monthlyRent: Value(rent),
          foodFee: Value(food),
          securityDeposit: Value(_money(
            row['security_deposit'],
            matched?.securityDeposit ?? 0,
          )),
          securityDepositStatus: Value(
            _parseDeposit(row['deposit_status']) ??
                matched?.securityDepositStatus ??
                DepositStatus.pending,
          ),
          notes: Value(_notesOrNull(row['notes']) ?? matched?.notes),
          updatedAt: Value(DateTime.now()),
        );
        if (matched != null) {
          await _students.updateStudent(matched, entry);
          updated++;
        } else {
          await _students.createStudent(entry);
          created++;
          usedIds.add(studentId.toLowerCase());
        }
        if (resolvedCnic != null) usedCnic.add(resolvedCnic.toLowerCase());
        final saved = await _db.studentsDao.findByStudentId(studentId);
        if (saved != null) {
          final savedPhone = _digits(saved.contact);
          if (savedPhone != null) existingByPhone[savedPhone] = saved;
        }
        if (status == StudentStatus.active && roomNo != null && bedNo != null) {
          usedBeds.add('$roomNo|$bedNo'.toLowerCase());
        }
      } catch (e) {
        skipped++;
        issues.add(BulkRowIssue(0, '$name: $e'));
      }
    }

    var billsGenerated = 0;
    if (options.generateBills) {
      final month = DateUtilsX.firstOfMonth(
          options.billMonth ?? DateUtilsX.currentMonth());
      final result = await _billing.generateForMonth(month);
      billsGenerated = result.created;
    }

    return BulkImportResult(
      created: created,
      skipped: skipped,
      updated: updated,
      issues: issues,
      roomsCreated: roomsCreated,
      billsGenerated: billsGenerated,
    );
  }

  Future<BulkImportResult> _importPayments(
    BulkParseResult parsed,
    BulkImportOptions options,
  ) async {
    final issues = [...parsed.issues];
    var created = 0;
    var skipped = 0;
    final students = await _db.studentsDao.getAll();
    final byId = {for (final s in students) s.studentId.toLowerCase(): s};
    final byName = <String, List<Student>>{};
    for (final s in students) {
      byName.putIfAbsent(s.name.trim().toLowerCase(), () => []).add(s);
    }

    for (final row in parsed.rows) {
      final amount = _money(row['amount'], null);
      if (amount <= 0) {
        skipped++;
        issues.add(BulkRowIssue(0, 'Amount must be greater than zero — skipped.'));
        continue;
      }
      Student? student;
      final id = (row['student_id'] ?? '').trim();
      final name = (row['student_name'] ?? '').trim();
      if (id.isNotEmpty) student = byId[id.toLowerCase()];
      if (student == null && name.isNotEmpty) {
        final matches = byName[name.toLowerCase()] ?? const [];
        if (matches.length == 1) student = matches.first;
      }
      if (student == null) {
        skipped++;
        issues.add(BulkRowIssue(
          0,
          'No student matched "${id.isNotEmpty ? id : name}" — skipped.',
        ));
        continue;
      }
      final month = _parseDate(row['month'] ?? '') ??
          options.billMonth ??
          DateUtilsX.currentMonth();
      try {
        await _payments.addPayment(
          student: student,
          month: month,
          amount: amount,
          paymentMethod: _parseMethod(row['method']) ?? PaymentMethod.cash,
          receivedBy: _emptyToNull(row['received_by']),
          sNo: _emptyToNull(row['s_no']),
          remarks: _emptyToNull(row['remarks']),
          allowWithoutBill: options.allowPaymentsWithoutBill,
        );
        created++;
      } catch (e) {
        skipped++;
        issues.add(BulkRowIssue(0, '${student.name}: $e'));
      }
    }
    return BulkImportResult(created: created, skipped: skipped, issues: issues);
  }

  Future<BulkImportResult> _importExpenses(BulkParseResult parsed) async {
    final issues = [...parsed.issues];
    var created = 0;
    var skipped = 0;
    for (final row in parsed.rows) {
      try {
        await _expenses.addExpense(
          category: row['category']!.trim(),
          amount: _money(row['amount'], null),
          date: _parseDate(row['date'] ?? ''),
          description: _emptyToNull(row['description']),
          paidBy: _emptyToNull(row['paid_by']),
          method: _parseMethod(row['method']) ?? PaymentMethod.cash,
          remarks: _emptyToNull(row['remarks']),
        );
        created++;
      } catch (e) {
        skipped++;
        issues.add(BulkRowIssue(0, e.toString()));
      }
    }
    return BulkImportResult(created: created, skipped: skipped, issues: issues);
  }

  static List<String> _requiredHeaders(BulkImportKind kind) => switch (kind) {
        BulkImportKind.rooms => ['room_no'],
        BulkImportKind.students => ['name'],
        BulkImportKind.payments => ['amount'],
        BulkImportKind.expenses => ['category', 'amount'],
      };

  static Map<String, String> _aliases(BulkImportKind kind) => switch (kind) {
        BulkImportKind.rooms => {
            'room': 'room_no',
            'roomno': 'room_no',
            'roomnumber': 'room_no',
            'section': 'section',
            'floor': 'section',
            'floorsection': 'section',
            'beds': 'beds',
            'totalbeds': 'beds',
            'notes': 'notes',
          },
        BulkImportKind.students => {
            'name': 'name',
            'studentname': 'name',
            'fullname': 'name',
            'studentid': 'student_id',
            'id': 'student_id',
            'father': 'father_name',
            'fathername': 'father_name',
            'cnic': 'cnic',
            'contact': 'contact',
            'phone': 'contact',
            'mobile': 'contact',
            'mobilenumber': 'contact',
            'phonenumber': 'contact',
            'whatsapp': 'contact',
            'whatsappnumber': 'contact',
            'guardian': 'guardian_contact',
            'guardiancontact': 'guardian_contact',
            'guardianmobile': 'guardian_contact',
            'address': 'address',
            'permanentaddress': 'address',
            'presentaddress': 'present_address',
            'institution': 'institution',
            'college': 'institution',
            'universityname': 'institution',
            'nationality': 'nationality',
            'education': 'education_type',
            'educationtype': 'education_type',
            'class': 'education_type',
            'program': 'education_type',
            'semester': 'semester',
            'unisemester': 'semester',
            'room': 'room_no',
            'roomno': 'room_no',
            'roomnumber': 'room_no',
            'bed': 'bed_no',
            'bedno': 'bed_no',
            'joining': 'joining_date',
            'joiningdate': 'joining_date',
            'dateofadmission': 'joining_date',
            'admissiondate': 'joining_date',
            'dateofjoining': 'joining_date',
            'status': 'status',
            'rent': 'monthly_rent',
            'monthlyrent': 'monthly_rent',
            'food': 'food_fee',
            'foodfee': 'food_fee',
            'deposit': 'security_deposit',
            'securitydeposit': 'security_deposit',
            'depositstatus': 'deposit_status',
            'notes': 'notes',
            'remarks': 'notes',
          },
        BulkImportKind.payments => {
            'studentid': 'student_id',
            'id': 'student_id',
            'student': 'student_name',
            'name': 'student_name',
            'studentname': 'student_name',
            'amount': 'amount',
            'paid': 'amount',
            'received': 'amount',
            'month': 'month',
            'date': 'date',
            'method': 'method',
            'paymentmethod': 'method',
            'receivedby': 'received_by',
            'sno': 's_no',
            'snumber': 's_no',
            'serial': 's_no',
            'serialno': 's_no',
            'serialnumber': 's_no',
            'remarks': 'remarks',
          },
        BulkImportKind.expenses => {
            'category': 'category',
            'amount': 'amount',
            'date': 'date',
            'description': 'description',
            'paidby': 'paid_by',
            'method': 'method',
            'paymentmethod': 'method',
            'remarks': 'remarks',
          },
      };

  String? _validateRow(BulkImportKind kind, Map<String, String> row) {
    return switch (kind) {
      BulkImportKind.rooms =>
        (row['room_no'] ?? '').trim().isEmpty ? 'Room number is required.' : null,
      BulkImportKind.students =>
        (row['name'] ?? '').trim().isEmpty ? 'Student name is required.' : null,
      BulkImportKind.payments => () {
          if (_money(row['amount'], null) <= 0) {
            return 'Amount must be greater than zero.';
          }
          if ((row['student_id'] ?? '').trim().isEmpty &&
              (row['student_name'] ?? '').trim().isEmpty) {
            return 'Provide student_id or student_name.';
          }
          return null;
        }(),
      BulkImportKind.expenses => () {
          if ((row['category'] ?? '').trim().isEmpty) {
            return 'Category is required.';
          }
          if (_money(row['amount'], null) <= 0) {
            return 'Amount must be greater than zero.';
          }
          return null;
        }(),
    };
  }

  static String? _educationType(Map<String, String> row, Student? matched) {
    return EducationCatalog.parseType(row['education_type']) ??
        matched?.educationType;
  }

  static String? _semester(Map<String, String> row, Student? matched) {
    final type = _educationType(row, matched);
    if (!EducationCatalog.isUniversity(type)) return null;
    return EducationCatalog.parseSemester(row['semester']) ?? matched?.semester;
  }

  static String _headerKey(String value) =>
      _norm(value).replaceFirst(RegExp(r'^\d+'), '');

  static String _norm(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  static String? _emptyToNull(String? value) {
    final t = value?.trim() ?? '';
    return t.isEmpty ? null : t;
  }

  static String? _notesOrNull(String? value) {
    final t = _emptyToNull(value);
    if (t == null) return null;
    final n = t.toLowerCase();
    if (n == 'null' || n == 'n/a' || n == 'na' || n == '-') return null;
    return t;
  }

  static String? _digits(String? raw) {
    var t = (raw ?? '').replaceAll(RegExp(r'\D'), '');
    if (t.isEmpty) return null;
    if (t.startsWith('92') && t.length >= 12) {
      t = '0${t.substring(2)}';
    } else if (!t.startsWith('0')) {
      t = '0$t';
    }
    return t;
  }

  static String? _normalizeRoom(String? raw) {
    var t = (raw ?? '').trim();
    if (t.isEmpty) return null;
    final hall = RegExp(
      r'hall\s*-?\s*([ab])[\s,]*room\s*-?\s*([a-z0-9]+)',
      caseSensitive: false,
    ).firstMatch(t);
    if (hall != null) {
      return 'H${hall.group(1)!.toUpperCase()}${hall.group(2)!.toUpperCase()}';
    }
    t = t.replaceAll(' ', '');
    final dashed = RegExp(r'^([A-Za-z]+)-0*([0-9]+)$').firstMatch(t);
    if (dashed != null) {
      return '${dashed.group(1)!.toUpperCase()}${int.parse(dashed.group(2)!)}';
    }
    return t.toUpperCase();
  }

  static double _money(String? raw, double? fallback) {
    final t = (raw ?? '').trim().replaceAll(',', '');
    if (t.isEmpty) return fallback ?? 0;
    return double.tryParse(t) ?? fallback ?? 0;
  }

  static DateTime? _parseDate(String raw) {
    final t = raw.trim();
    if (t.isEmpty) return null;
    final iso = DateTime.tryParse(t);
    if (iso != null) return iso;
    final slash = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{2,4})$').firstMatch(t);
    if (slash != null) {
      final a = int.parse(slash.group(1)!);
      final b = int.parse(slash.group(2)!);
      var year = int.parse(slash.group(3)!);
      if (year < 100) year += 2000;
      if (b > 12 && a >= 1 && a <= 12) return DateTime(year, a, b);
      if (a > 12 && b >= 1 && b <= 12) return DateTime(year, b, a);
      // Google Forms date items export month/day/year.
      return DateTime(year, a, b);
    }
    for (final pattern in [
      'dd-MM-yyyy',
      'd-M-yyyy',
      'dd MMM yyyy',
      'd MMM yyyy',
      'MMM yyyy',
      'MMMM yyyy',
      'yyyy-MM',
    ]) {
      try {
        return DateFormat(pattern).parseLoose(t);
      } catch (_) {}
    }
    final serial = double.tryParse(t.replaceAll(',', ''));
    if (serial != null && serial > 20000 && serial < 80000) {
      return DateTime(1899, 12, 30).add(Duration(days: serial.round()));
    }
    return null;
  }

  static StudentStatus? _parseStatus(String? raw) {
    final n = _norm(raw ?? '');
    if (n.isEmpty) return null;
    if (n == 'setcancel' ||
        n == 'setcancelled' ||
        n == 'cancelled' ||
        n == 'cancel') {
      return StudentStatus.setCancelled;
    }
    for (final s in StudentStatus.values) {
      if (_norm(s.name) == n || _norm(s.label) == n) return s;
    }
    return null;
  }

  static DepositStatus? _parseDeposit(String? raw) {
    final n = _norm(raw ?? '');
    if (n.isEmpty) return null;
    for (final s in DepositStatus.values) {
      if (_norm(s.name) == n || _norm(s.label) == n) return s;
    }
    return null;
  }

  static PaymentMethod? _parseMethod(String? raw) {
    final n = _norm(raw ?? '');
    if (n.isEmpty) return null;
    if (n == 'bank' || n == 'transfer' || n == 'banktransfer') {
      return PaymentMethod.bankTransfer;
    }
    if (n == 'easy' || n == 'easypaisa') return PaymentMethod.easypaisa;
    if (n == 'jazz' || n == 'jazzcash') return PaymentMethod.jazzcash;
    for (final m in PaymentMethod.values) {
      if (_norm(m.name) == n || _norm(m.label) == n) return m;
    }
    return PaymentMethod.other;
  }
}
