import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/hostel2_admissions.dart';
import 'package:friends3_hms/core/services/seed_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Hostel-II admissions update hostel details and upsert 14 students',
      () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();
    final before = await db.studentsDao.countAll();

    await db.roomsDao.createRoom(
      RoomsCompanion.insert(
        roomNo: 'HBA',
        floorSection: const Value('Hall B'),
        totalBeds: const Value(4),
      ),
    );

    await seed.seedHostel2Admissions();
    await seed.seedHostel2Admissions();

    final settings = await db.settingsDao.getSettings();
    expect(settings?.hostelName, Hostel2Admissions.hostelName);
    expect(settings?.hostelContact, Hostel2Admissions.hostelContact);

    final names = {
      for (final s in await db.studentsDao.getAll()) s.name,
    };
    for (final row in Hostel2Admissions.students) {
      expect(names, contains(row.name));
    }

    final after = await db.studentsDao.countAll();
    expect(after, before + 9);

    final idrees = (await db.studentsDao.getAll())
        .firstWhere((s) => s.name == 'Muhammad Idrees');
    expect(idrees.roomNo, 'HA2');
    expect(idrees.contact, '03479617116');
    expect(idrees.address, 'Swabi');

    final idreesBills = await db.billingDao.historyForStudent(idrees.studentId);
    expect(idreesBills, isNotEmpty);
    expect(
      idreesBills.every((b) => b.studentNameSnapshot == 'Muhammad Idrees'),
      isTrue,
    );

    final c15 = (await db.studentsDao.getAll())
        .where((s) => s.roomNo == 'C15' && s.status.name == 'active')
        .map((s) => s.name)
        .toSet();
    expect(c15, containsAll(['Hazrat Bilal', 'Aziz Ullah', 'Akhtar Ali']));

    expect(await db.roomsDao.findByRoomNo('HBA'), isNull);
    final hb5 = (await db.studentsDao.getAll())
        .where((s) => s.roomNo == 'HB5' && s.status.name == 'active')
        .map((s) => s.name)
        .toSet();
    expect(hb5, containsAll(['Yasin Khan Musaki', 'Hamid Ullah Musaki']));
  });
}
