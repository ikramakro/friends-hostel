import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/utils/room_order.dart';
import 'package:friends3_hms/features/reports/data/reports_repository.dart';
import 'package:friends3_hms/features/reports/domain/report_result.dart';

void main() {
  test('rooms walk G then F then HA then C then HB, numbered in order', () {
    final rooms = [
      'HB2',
      'C10',
      'G2',
      'HA1',
      'F1',
      'C2',
      'G10',
      'HBA',
      'HB1',
      '',
    ];
    rooms.sort(RoomOrder.compareRooms);
    expect(rooms, [
      'G2',
      'G10',
      'F1',
      'HA1',
      'C2',
      'C10',
      'HB1',
      'HB2',
      'HBA',
      '',
    ]);
  });

  test('student ledger export follows the hostel walk', () async {
    final db = AppDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);

    final seed = SeedService(db);
    await seed.seedIfEmpty();
    await seed.seedHostelLedgerIfEmpty();
    await seed.seedHostel2Admissions();

    final reports = ReportsRepository(db);
    final month = DateTime(2026, 9);

    for (final type in [
      ReportType.monthlyIncome,
      ReportType.monthlyDues,
      ReportType.studentLedger,
      ReportType.roomOccupancy,
      ReportType.securityDeposits,
    ]) {
      final report = await reports.build(type, month);
      final index = report.columnIndex('room');
      expect(index, isNotNull, reason: type.label);
      final rooms = [
        for (final row in report.rows)
          if (index! < row.length &&
              row[index].trim().isNotEmpty &&
              row[index] != '-')
            row[index],
      ];
      if (rooms.isEmpty) continue;
      expect(
        rooms,
        [...rooms]..sort(RoomOrder.compareRooms),
        reason: type.label,
      );
      expect(rooms.first.toUpperCase(), startsWith('G'), reason: type.label);
    }

    final ledger = await reports.build(ReportType.studentLedger, month);
    expect(ledger.columns, [
      'S. No',
      'Name',
      'Room',
      'Fee status',
      'Billed',
      'Received',
      'Remaining',
      'Lifetime outstanding',
    ]);
    expect(ledger.rows.first[0], '1');
    expect(
      ledger.summary.map((s) => s.$1),
      containsAll(['Paid', 'Partial paid', 'Unpaid']),
    );
    expect(
      ledger.spreadsheetColumns,
      containsAll([
        'S. No',
        'Student ID',
        'Father Name',
        'CNIC',
        'Mobile',
        'Bed',
        'Section',
        'Permanent Address',
        'Institution',
        'Monthly Rent',
        'Billing ID',
        'Bill month',
        'Bill date',
        'Bill Rent',
        'Payment IDs',
        'Receipt Nos',
        'Paper S. Nos',
        'Payment dates',
        'Payment amounts',
        'Payment remarks',
      ]),
    );
    expect(
      ledger.spreadsheetRows.first.length,
      ledger.spreadsheetColumns.length,
    );
    expect(ledger.spreadsheetRows.first[0], '1');

    final october = await reports.build(ReportType.monthlyIncome, DateTime(2026, 10));
    expect(october.columns.first, 'S. No');
    if (october.rows.isNotEmpty) {
      expect(october.rows.first[0], '1');
      expect(october.spreadsheetRows.first[0], '1');
    }
  });
}
