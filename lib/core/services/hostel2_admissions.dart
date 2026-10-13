import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import '../constants/enums.dart';
import '../database/app_database.dart';
import '../utils/id_generator.dart';

/// FRIEND'S BOYS Hostel-II admission list (14 students, Sep 2026).
class Hostel2Admission {
  const Hostel2Admission({
    required this.name,
    required this.roomNo,
    required this.section,
    required this.joined,
    required this.permanentAddress,
    this.presentAddress,
    this.institution,
    this.nationality = 'Pakistani',
    required this.mobile,
    this.altMobile,
    this.matchName,
  });

  final String name;
  final String roomNo;
  final String section;
  final DateTime joined;
  final String permanentAddress;
  final String? presentAddress;
  final String? institution;
  final String nationality;
  final String mobile;
  final String? altMobile;

  /// Existing ledger name to update instead of inserting a duplicate.
  final String? matchName;
}

class Hostel2Admissions {
  Hostel2Admissions._();

  static const hostelName = "FRIEND'S BOYS Hostel-II";
  static const hostelAddress =
      '4/1 Kakakhel street, Danish Abad, Shaheen Town, Near Board Bazar Peshawar';
  static const hostelContact = '03259840691';

  static const retiredRoomHba = 'HBA';
  static const hbaReplacementRoom = 'HB5';

  static final students = <Hostel2Admission>[
    Hostel2Admission(
      name: 'Muhammad Idrees',
      roomNo: 'HA2',
      section: 'Hall A',
      joined: DateTime(2026, 8, 30),
      permanentAddress: 'Swabi',
      presentAddress: 'Swabi',
      nationality: 'Pakistani',
      mobile: '03479617116',
      matchName: 'Idress',
    ),
    Hostel2Admission(
      name: 'Yasin Khan Musaki',
      roomNo: 'HB5',
      section: 'Hall B',
      joined: DateTime(2026, 8, 29),
      permanentAddress: 'Waziristan',
      presentAddress: 'Peshawar',
      nationality: 'Pakistani',
      mobile: '03259942802',
    ),
    Hostel2Admission(
      name: 'Hamid Ullah Musaki',
      roomNo: 'HB5',
      section: 'Hall B',
      joined: DateTime(2026, 8, 29),
      permanentAddress: 'Waziristan',
      presentAddress: 'Peshawar',
      nationality: 'Pakistani',
      mobile: '03492571482',
    ),
    Hostel2Admission(
      name: 'Hazrat Bilal',
      roomNo: 'C15',
      section: 'Floor C',
      joined: DateTime(2026, 8, 31),
      permanentAddress: 'Kot, Distt Malakand',
      presentAddress: 'Kot, Distt Malakand',
      nationality: 'Pakistani',
      mobile: '03315359074',
      matchName: 'Bilal',
    ),
    Hostel2Admission(
      name: 'Aziz Ullah',
      roomNo: 'C15',
      section: 'Floor C',
      joined: DateTime(2026, 8, 31),
      permanentAddress: 'Lower Dir',
      presentAddress: 'Lower Dir',
      nationality: 'Pakistani',
      mobile: '03049753214',
      matchName: 'Aziz',
    ),
    Hostel2Admission(
      name: 'Shahzad Khan',
      roomNo: 'F9',
      section: 'Floor F',
      joined: DateTime(2026, 9, 1),
      permanentAddress:
          'Koto, Tehsil Suleiman Khel, Zagai Lakh Mian',
      nationality: 'Pakistani',
      mobile: '03045676690',
    ),
    Hostel2Admission(
      name: 'Muhammad Intesham',
      roomNo: 'G12',
      section: 'Ground',
      joined: DateTime(2026, 9, 1),
      permanentAddress: 'Tajizai, Marwat',
      institution: 'Govt School Hayatabad, Peshawar',
      nationality: 'Pakistani',
      mobile: '03180903761',
      altMobile: '03040273355',
      matchName: 'Ihtesham',
    ),
    Hostel2Admission(
      name: 'Umer Farooq',
      roomNo: 'F10',
      section: 'Floor F',
      joined: DateTime(2026, 9, 1),
      permanentAddress: 'North Waziristan, Dara Khan',
      institution: 'Student',
      nationality: 'Pakistani',
      mobile: '03379030048',
    ),
    Hostel2Admission(
      name: 'Shaheed Ullah',
      roomNo: 'F16',
      section: 'Floor F',
      joined: DateTime(2026, 9, 4),
      permanentAddress: 'Norwia, Patool Khel, District Bannu',
      presentAddress: 'Peshawar',
      nationality: 'Pakistani',
      mobile: '03319038736',
    ),
    Hostel2Admission(
      name: 'Ata Ur Rahman',
      roomNo: 'F8',
      section: 'Floor F',
      joined: DateTime(2026, 9, 5),
      permanentAddress: 'Badragga, Malakand',
      presentAddress: 'Danish Abad, Board Bazar, Peshawar',
      institution: 'University of Peshawar',
      nationality: 'Pakistani',
      mobile: '03139058574',
    ),
    Hostel2Admission(
      name: 'Akhtar Ali',
      roomNo: 'C15',
      section: 'Floor C',
      joined: DateTime(2026, 9, 6),
      permanentAddress: 'Dir Upper',
      institution: 'Islamia College Peshawar',
      nationality: 'Pakistani',
      mobile: '03119548522',
      matchName: 'Akhtar',
    ),
    Hostel2Admission(
      name: 'Mansoor Khan',
      roomNo: 'G7',
      section: 'Ground',
      joined: DateTime(2026, 9, 6),
      permanentAddress: 'V & PO Lardi Jalandri, Domel Bannu',
      presentAddress: 'V & PO Lardi Jalandri Domeli Bannu',
      institution: 'FCA Peshawar',
      nationality: 'Pakistani',
      mobile: '03329386703',
    ),
    Hostel2Admission(
      name: 'Muhammad Zubair',
      roomNo: 'G1',
      section: 'Ground',
      joined: DateTime(2026, 9, 6),
      permanentAddress: 'Gul Guri, Karak',
      institution: 'Excel Academy',
      nationality: 'Pakistani',
      mobile: '03265697552',
    ),
    Hostel2Admission(
      name: 'Sohaib Umar',
      roomNo: 'C13',
      section: 'Floor C',
      joined: DateTime(2026, 9, 5),
      permanentAddress:
          'Village Tappi Karak, Post Office Karak, Tehsil and District Karak',
      presentAddress:
          'Village Tappi Karak, Post Office Karak, Tehsil and District Karak',
      institution: 'Islamia College Peshawar',
      nationality: 'Pakistani',
      mobile: '03193450581',
    ),
  ];
}

extension Hostel2Seed on AppDatabase {
  /// Updates hostel identity and upserts the 14 Hostel-II admissions.
  /// Safe to call on every launch — already imported students are updated, not duplicated.
  Future<void> seedHostel2Admissions() async {
    final settings = await settingsDao.getSettings();
    if (settings != null) {
      await settingsDao.updateSettings(
        settings.id,
        AppSettingsCompanion(
          hostelName: const Value(Hostel2Admissions.hostelName),
          hostelAddress: const Value(Hostel2Admissions.hostelAddress),
          hostelContact: const Value(Hostel2Admissions.hostelContact),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }

    final existing = await studentsDao.getAll();
    var nextSeq = existing.length + 1;

    for (final row in Hostel2Admissions.students) {
      final match = _matchStudent(existing, row);
      if (match != null) {
        await studentsDao.updateStudent(
          match.copyWith(
            name: row.name,
            contact: Value(row.mobile),
            guardianContact: Value(row.altMobile),
            address: Value(row.permanentAddress),
            presentAddress: Value(row.presentAddress),
            institution: Value(row.institution),
            nationality: Value(row.nationality),
            roomNo: Value(row.roomNo),
            joiningDate: Value(row.joined),
            updatedAt: DateTime.now(),
          ),
        );
        continue;
      }

      final bedNo = await _nextFreeBed(row.roomNo);
      var studentId = IdGenerator.student(nextSeq++);
      while (await studentsDao.studentIdExists(studentId)) {
        studentId = IdGenerator.student(nextSeq++);
      }
      await studentsDao.createStudent(
        StudentsCompanion.insert(
          studentId: studentId,
          name: row.name,
          contact: Value(row.mobile),
          guardianContact: Value(row.altMobile),
          address: Value(row.permanentAddress),
          presentAddress: Value(row.presentAddress),
          institution: Value(row.institution),
          nationality: Value(row.nationality),
          roomNo: Value(row.roomNo),
          bedNo: Value(bedNo),
          joiningDate: Value(row.joined),
          status: const Value(StudentStatus.active),
          monthlyRent: const Value(AppConstants.defaultRent),
          foodFee: const Value(AppConstants.defaultFoodFee),
        ),
      );
      existing.add(
        (await studentsDao.findByStudentId(studentId))!,
      );
    }

    await syncStudentNameSnapshots();
    await _retireRoomHba();
  }

  /// Drops the leftover Hall-B Room-A row and moves anyone still assigned there.
  Future<void> _retireRoomHba() async {
    const retired = Hostel2Admissions.retiredRoomHba;
    const destination = Hostel2Admissions.hbaReplacementRoom;
    final room = await roomsDao.findByRoomNo(retired);
    if (room == null) return;

    final occupants = (await studentsDao.getAll())
        .where((s) => (s.roomNo ?? '').trim().toUpperCase() == retired)
        .toList();
    for (final student in occupants) {
      final bedNo = await _nextFreeBed(destination);
      await studentsDao.updateStudent(
        student.copyWith(
          roomNo: const Value(destination),
          bedNo: Value(bedNo),
          updatedAt: DateTime.now(),
        ),
      );
    }
    await billingDao.rewriteRoomSnapshot(retired, destination);
    await roomsDao.deleteRoom(room.id);
  }

  Student? _matchStudent(List<Student> existing, Hostel2Admission row) {
    final phone = row.mobile.replaceAll(RegExp(r'\D'), '');
    for (final s in existing) {
      final theirs = (s.contact ?? '').replaceAll(RegExp(r'\D'), '');
      if (phone.isNotEmpty && theirs.isNotEmpty && theirs == phone) return s;
    }
    if (row.matchName != null) {
      final alias = row.matchName!.toLowerCase();
      for (final s in existing) {
        if (s.roomNo == row.roomNo && s.name.toLowerCase() == alias) return s;
      }
    }
    final name = row.name.toLowerCase();
    for (final s in existing) {
      if (s.name.toLowerCase() == name) return s;
    }
    return null;
  }

  Future<String> _nextFreeBed(String roomNo) async {
    var room = await roomsDao.findByRoomNo(roomNo);
    if (room == null) {
      await roomsDao.createRoom(
        RoomsCompanion.insert(
          roomNo: roomNo,
          totalBeds: const Value(4),
        ),
      );
      room = await roomsDao.findByRoomNo(roomNo);
    }
    final occupants = await studentsDao.activeInRoom(roomNo);
    final taken = {
      for (final s in occupants)
        if ((s.bedNo ?? '').trim().isNotEmpty) s.bedNo!.trim(),
    };
    var bed = 1;
    while (taken.contains('$bed')) {
      bed++;
    }
    if (room != null && bed > room.totalBeds) {
      await roomsDao.updateRoom(
        room.copyWith(totalBeds: bed, updatedAt: DateTime.now()),
      );
    }
    return '$bed';
  }
}
