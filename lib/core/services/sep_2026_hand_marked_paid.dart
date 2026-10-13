import 'package:drift/drift.dart';

import '../../features/billing/data/billing_repository.dart';
import '../../features/payments/data/payment_repository.dart';
import '../constants/app_constants.dart';
import '../constants/enums.dart';
import '../database/app_database.dart';
import '../utils/formatters.dart';
import '../utils/id_generator.dart';
import 'sep_2026_ledger.dart';

/// A printed-ledger "Paid" tick for one occupant.
class Sep2026PaidMark {
  const Sep2026PaidMark(this.room, this.name, {this.createIfMissing = false});

  final String room;
  final String name;

  /// Add the student to the room when they are not already on the books.
  final bool createIfMissing;
}

/// Students ticked or written **Paid** on the printed September 2026 ledger.
class Sep2026HandMarkedPaid {
  Sep2026HandMarkedPaid._();

  static const remarks =
      'Hand-marked paid from printed September 2026 ledger';

  static const marks = <Sep2026PaidMark>[
    Sep2026PaidMark('G1', 'Zia Ur Rehman'),
    Sep2026PaidMark('G1', 'Shah Mehran'),
    Sep2026PaidMark('G2', 'Hazarat Umar'),
    Sep2026PaidMark('G2', 'M Haris'),
    Sep2026PaidMark('G2', 'Asim Muneer'),
    Sep2026PaidMark('G3', 'Awais Gul'),
    Sep2026PaidMark('G3', 'Izhar Khan'),
    Sep2026PaidMark('G4', 'Mehmood'),
    Sep2026PaidMark('G6', 'M Adnan'),
    Sep2026PaidMark('G6', 'Awais khan'),
    Sep2026PaidMark('G6', 'Kaunain Malik'),
    Sep2026PaidMark('G6', 'sohail khan'),
    Sep2026PaidMark('G7', 'zaifullah'),
    Sep2026PaidMark('G7', 'M Kashif'),
    Sep2026PaidMark('G7', 'Mansoor Khan'),
    Sep2026PaidMark('G9', 'M Adnan'),
    Sep2026PaidMark('G9', 'Adnan'),
    Sep2026PaidMark('G9', 'Saif Ullah'),
    Sep2026PaidMark('G10', 'Wajid'),
    Sep2026PaidMark('G10', 'Abdullah'),
    Sep2026PaidMark('G10', 'Maaz'),
    Sep2026PaidMark('G12', 'Ahmad Umar'),
    Sep2026PaidMark('F1', 'Majeed ullah', createIfMissing: true),
    Sep2026PaidMark('F8', 'Shehzad', createIfMissing: true),
    Sep2026PaidMark('F8', 'Ata Ur Rehman', createIfMissing: true),
    Sep2026PaidMark('F11', 'Saif ur rehman'),
    Sep2026PaidMark('F11', 'Zakir'),
    Sep2026PaidMark('F11', 'M Anas'),
    Sep2026PaidMark('F11', 'M Yaseen'),
    Sep2026PaidMark('F11', 'Zabih Ullah'),
    Sep2026PaidMark('F12', 'Munawar'),
    Sep2026PaidMark('F12', 'Mubashir'),
    Sep2026PaidMark('F15', 'M. Junaid'),
    Sep2026PaidMark('F18', 'Mubashir Ahmad'),
    Sep2026PaidMark('F19', 'Abu zar', createIfMissing: true),
    Sep2026PaidMark('F20', 'Asad'),
    Sep2026PaidMark('F20', 'Mehmood'),
    Sep2026PaidMark('F20', 'Umar', createIfMissing: true),
  ];

  /// Records the remaining September 2026 fee for each marked student.
  /// Safe to call every launch — already-paid bills and existing names are skipped.
  static Future<int> apply(AppDatabase db) async {
    final month = DateUtilsX.firstOfMonth(Sep2026Ledger.month);
    final billing = BillingRepository(db);
    final payments = PaymentRepository(db);
    var students = await db.studentsDao.getAll();
    var updated = 0;

    for (final mark in marks) {
      var matched = _matches(students, mark.room, mark.name);
      if (matched.isEmpty && mark.createIfMissing) {
        final created = await _admit(db, mark);
        if (created != null) {
          students = [...students, created];
          matched = [created];
        }
      }

      for (final student in matched) {
        var bill = await db.billingDao
            .findForStudentMonth(student.studentId, month);
        if (bill == null) {
          await billing.generateForStudent(student, month);
          bill = await db.billingDao
              .findForStudentMonth(student.studentId, month);
        }
        if (bill == null || bill.remaining <= 0) continue;

        await payments.addPayment(
          student: student,
          month: month,
          amount: bill.remaining,
          paymentMethod: PaymentMethod.cash,
          receivedBy: 'Printed ledger',
          remarks: remarks,
        );
        updated++;
      }
    }
    return updated;
  }

  static List<Student> _matches(
    List<Student> students,
    String room,
    String name,
  ) {
    final wantedRoom = room.trim().toUpperCase();
    final inRoom = students
        .where((s) => (s.roomNo ?? '').trim().toUpperCase() == wantedRoom)
        .toList();
    final exact = inRoom.where((s) => _norm(s.name) == _norm(name)).toList();
    if (exact.isNotEmpty) return exact;
    return inRoom.where((s) => _looseName(s.name, name)).toList();
  }

  static Future<Student?> _admit(AppDatabase db, Sep2026PaidMark mark) async {
    if (_matches(await db.studentsDao.getAll(), mark.room, mark.name)
        .isNotEmpty) {
      return null;
    }
    final bedNo = await _nextFreeBed(db, mark.room);
    var nextSeq = await db.studentsDao.countAll() + 1;
    var studentId = IdGenerator.student(nextSeq);
    while (await db.studentsDao.studentIdExists(studentId)) {
      studentId = IdGenerator.student(++nextSeq);
    }
    await db.studentsDao.createStudent(
      StudentsCompanion.insert(
        studentId: studentId,
        name: mark.name,
        roomNo: Value(mark.room),
        bedNo: Value(bedNo),
        joiningDate: Value(Sep2026Ledger.month),
        status: const Value(StudentStatus.active),
        monthlyRent: const Value(AppConstants.defaultRent),
        foodFee: const Value(AppConstants.defaultFoodFee),
      ),
    );
    return db.studentsDao.findByStudentId(studentId);
  }

  static Future<String> _nextFreeBed(AppDatabase db, String roomNo) async {
    var room = await db.roomsDao.findByRoomNo(roomNo);
    if (room == null) {
      await db.roomsDao.createRoom(
        RoomsCompanion.insert(
          roomNo: roomNo,
          totalBeds: const Value(4),
        ),
      );
      room = await db.roomsDao.findByRoomNo(roomNo);
    }
    final occupants = await db.studentsDao.activeInRoom(roomNo);
    final taken = {
      for (final s in occupants)
        if ((s.bedNo ?? '').trim().isNotEmpty) s.bedNo!.trim(),
    };
    var bed = 1;
    while (taken.contains('$bed')) {
      bed++;
    }
    if (room != null && bed > room.totalBeds) {
      await db.roomsDao.updateRoom(
        room.copyWith(totalBeds: bed, updatedAt: DateTime.now()),
      );
    }
    return '$bed';
  }

  static String _norm(String value) =>
      value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();

  static bool _looseName(String live, String printed) {
    final a = _norm(live);
    final b = _norm(printed);
    if (a.isEmpty || b.isEmpty) return false;
    return a.contains(b) || b.contains(a);
  }
}
