import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/utils/formatters.dart';
import 'package:friends3_hms/features/dashboard/data/dashboard_repository.dart';

void main() {
  test('SeedService + DashboardRepository.load run without throwing', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    await SeedService(db).seedIfEmpty();

    final stats =
        await DashboardRepository(db).load(DateUtilsX.currentMonth());

    // ignore: avoid_print
    print('students=${stats.totalStudents} active=${stats.activeStudents} '
        'rooms=${stats.totalRooms} beds=${stats.totalBeds} '
        'expected=${stats.monthlyExpectedIncome} received=${stats.totalReceived} '
        'dues=${stats.remainingDues} expenses=${stats.monthlyExpenses} '
        'net=${stats.netProfit}');

    expect(stats.totalStudents, greaterThan(0));
    expect(stats.totalRooms, 23);
  });
}
