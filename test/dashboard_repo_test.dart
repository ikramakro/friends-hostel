import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/sep_2026_ledger.dart';
import 'package:friends3_hms/features/dashboard/data/dashboard_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('September 2026 ledger seeds rooms, students, fees and payments', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    await SeedService(db).seedIfEmpty();
    await SeedService(db).seedHostelLedgerIfEmpty();

    final stats = await DashboardRepository(db).load(Sep2026Ledger.month);

    expect(stats.totalStudents, Sep2026Ledger.students.length);
    expect(stats.activeStudents, Sep2026Ledger.students.length);
    expect(stats.totalRooms, Sep2026Ledger.rooms.length);
    expect(stats.occupiedBeds, Sep2026Ledger.occupiedBeds);
    expect(
      stats.availableBeds,
      Sep2026Ledger.totalBeds - Sep2026Ledger.occupiedBeds,
    );
    expect(stats.totalReceived, Sep2026Ledger.receivedTotal);
    expect(
      stats.remainingDues,
      Sep2026Ledger.billedTotal - Sep2026Ledger.receivedTotal,
    );
    expect(stats.monthlyExpectedIncome, Sep2026Ledger.billedTotal);
  });
}
