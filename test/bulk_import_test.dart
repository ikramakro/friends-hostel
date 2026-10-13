import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/bulk_import_service.dart';
import 'package:friends3_hms/core/services/seed_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late BulkImportService service;

  setUp(() async {
    db = AppDatabase.forExecutor(NativeDatabase.memory());
    service = BulkImportService(db);
    await SeedService(db).seedIfEmpty();
  });

  tearDown(() async {
    await db.close();
  });

  test('imports rooms from CSV and skips duplicates', () async {
    const csv = 'room_no,section,beds\nZ1,Ground,4\nZ2,Hall A,6\n';
    final parsed = service.parse(BulkImportKind.rooms, csv);
    expect(parsed.readyCount, 2);

    final first = await service.importParsed(parsed);
    expect(first.created, 2);
    expect(await db.roomsDao.countAll(), 2);

    final second = await service.importParsed(parsed);
    expect(second.created, 0);
    expect(second.skipped, 2);
    expect(await db.roomsDao.countAll(), 2);
  });

  test('imports students and creates missing rooms', () async {
    const csv = '''
name,room_no,bed_no,contact,monthly_rent,food_fee
Ahmed Ali,B1,1,03001112222,11000,4000
Sara Khan,B1,2,,12000,5000
''';
    final parsed = service.parse(BulkImportKind.students, csv);
    expect(parsed.readyCount, 2);
    expect(parsed.issues, isEmpty);

    final result = await service.importParsed(parsed);
    expect(result.created, 2);
    expect(result.roomsCreated, 1);
    expect(await db.roomsDao.findByRoomNo('B1'), isNotNull);
    expect(await db.studentsDao.countAll(), 2);

    final ahmed = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Ahmed Ali');
    expect(ahmed.studentId, startsWith('STU-'));
    expect(ahmed.roomNo, 'B1');
    expect(ahmed.bedNo, '1');
    expect(ahmed.monthlyRent, 11000);
  });

  test('skips a student when the bed is already taken', () async {
    const csv = '''
name,room_no,bed_no
One,C1,1
Two,C1,1
''';
    final parsed = service.parse(BulkImportKind.students, csv);
    final result = await service.importParsed(parsed);
    expect(result.created, 1);
    expect(result.skipped, 1);
  });

  test('imports a payment by student id', () async {
    await service.importParsed(
      service.parse(
        BulkImportKind.students,
        'name,student_id\nPayee,STU-0099\n',
      ),
    );
    final parsed = service.parse(
      BulkImportKind.payments,
      'student_id,amount,month,method\nSTU-0099,5000,2026-09,cash\n',
    );
    final result = await service.importParsed(parsed);
    expect(result.created, 1);
    final payments = await db.paymentsDao.watchAll().first;
    expect(payments.single.amountPaid, 5000);
    expect(payments.single.studentId, 'STU-0099');
  });

  test('imports expenses', () async {
    final parsed = service.parse(
      BulkImportKind.expenses,
      'category,amount,description\nUtilities,2500,Electricity\n',
    );
    final result = await service.importParsed(parsed);
    expect(result.created, 1);
    final expenses = await db.expensesDao.watchAll().first;
    expect(expenses.single.category, 'Utilities');
    expect(expenses.single.amount, 2500);
  });

  test('rejects a file with no name column for students', () {
    expect(
      () => service.parse(BulkImportKind.students, 'room_no\nG1\n'),
      throwsA(isA<Exception>()),
    );
  });

  test('imports Google Form CSV and updates the same mobile on re-import',
      () async {
    const csv = '''
Timestamp,Full Name,Father Name,CNIC,Mobile,Guardian Contact,Permanent Address,Present Address,Room No,Bed No,Date of Admission,Institution,Nationality,Notes
9/6/2026 19:00:00,Ahmed Ali,Ali Khan,,03001112222,03119998888,Peshawar,University Town,C-15,1,2026-09-01,UET Peshawar,Pakistani,First stay
''';
    final parsed = service.parse(BulkImportKind.students, csv);
    expect(parsed.readyCount, 1);
    expect(parsed.issues, isEmpty);

    final first = await service.importParsed(
      parsed,
      options: const BulkImportOptions(matchExistingByContact: true),
    );
    expect(first.created, 1);
    expect(first.updated, 0);

    final student = (await db.studentsDao.getAll()).single;
    expect(student.name, 'Ahmed Ali');
    expect(student.contact, '03001112222');
    expect(student.roomNo, 'C15');
    expect(student.address, 'Peshawar');
    expect(student.presentAddress, 'University Town');
    expect(student.institution, 'UET Peshawar');
    expect(student.nationality, 'Pakistani');

    const updatedCsv = '''
Timestamp,Full Name,Mobile,Permanent Address,Room No,Institution
9/7/2026 10:00:00,Ahmed Ali Khan,0300 111 2222,Swabi,Hall-A Room-2,Islamia College
''';
    final second = await service.importParsed(
      service.parse(BulkImportKind.students, updatedCsv),
      options: const BulkImportOptions(matchExistingByContact: true),
    );
    expect(second.created, 0);
    expect(second.updated, 1);
    expect(await db.studentsDao.countAll(), 1);

    final refreshed = (await db.studentsDao.getAll()).single;
    expect(refreshed.id, student.id);
    expect(refreshed.studentId, student.studentId);
    expect(refreshed.name, 'Ahmed Ali Khan');
    expect(refreshed.roomNo, 'HA2');
    expect(refreshed.address, 'Swabi');
    expect(refreshed.institution, 'Islamia College');
    expect(refreshed.fatherName, 'Ali Khan');
    expect(refreshed.presentAddress, 'University Town');
  });

  test('imports education type and university semester from Google Form CSV',
      () async {
    const uniCsv = '''
Full Name,Mobile,Education Type,Semester,Room No
Bilal Khan,03002223333,University,3rd Sem,G1
''';
    final uni = await service.importParsed(
      service.parse(BulkImportKind.students, uniCsv),
    );
    expect(uni.created, 1);
    final bilal = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Bilal Khan');
    expect(bilal.educationType, 'University');
    expect(bilal.semester, '3rd Sem');

    const mdcatCsv = '''
Full Name,Mobile,Education Type,Semester
Bilal Khan,03002223333,MDCAT,5th Sem
''';
    final mdcat = await service.importParsed(
      service.parse(BulkImportKind.students, mdcatCsv),
      options: const BulkImportOptions(matchExistingByContact: true),
    );
    expect(mdcat.updated, 1);
    final refreshed = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Bilal Khan');
    expect(refreshed.educationType, 'MDCAT');
    expect(refreshed.semester, isNull);
  });

  test('maps numbered Google Form headers and US dates', () async {
    const csv = '''
Timestamp,1. Full Name,2. Father Name,3. CNIC,4. Mobile,5. Guardian Contact,6. Permanent Address,7. Present Address,8. Room No,10. Date of Admission,11. Education Type,12. Semester,13. Institution,14. Nationality,15. Notes
9/8/2026 19:14:08,Abdul wahab,Shaukat khan,1730169187901,03139641658,03259840691,Regi Ruki Zai Peshwar,Regi Peshawar,G1,6/24/2026,FSC 1st,1st Sem,Islmia college Peshawar,Pakistani,Excellent
9/8/2026 20:02:15,Asim Farhan,Abdul khaliq,1420218372837,03179813113,03459802614,Karak,Peshawar,C19,9/1/2026,MDCAT,1st Sem,Oxenford science school,Pakistani,Null
''';
    final parsed = service.parse(BulkImportKind.students, csv);
    expect(parsed.readyCount, 2);
    expect(parsed.issues, isEmpty);

    final result = await service.importParsed(
      parsed,
      options: const BulkImportOptions(matchExistingByContact: true),
    );
    expect(result.created, 2);

    final abdul = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Abdul wahab');
    expect(abdul.fatherName, 'Shaukat khan');
    expect(abdul.contact, '03139641658');
    expect(abdul.roomNo, 'G1');
    expect(abdul.educationType, 'FSC 1st');
    expect(abdul.semester, isNull);
    expect(abdul.joiningDate, DateTime(2026, 6, 24));
    expect(abdul.notes, 'Excellent');

    final asim = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Asim Farhan');
    expect(asim.educationType, 'MDCAT');
    expect(asim.semester, isNull);
    expect(asim.joiningDate, DateTime(2026, 9, 1));
    expect(asim.notes, isNull);
    expect(asim.roomNo, 'C19');
  });
}
