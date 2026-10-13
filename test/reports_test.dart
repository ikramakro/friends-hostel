import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/features/reports/domain/report_result.dart';

void main() {
  const report = ReportResult(
    title: 'Monthly Income Report',
    subtitle: 'September 2026',
    columns: ['Name', 'Room', 'Status', 'Category'],
    rows: [
      ['Ali', 'G1', 'Unpaid', 'Rent'],
      ['Sara', 'G2', 'Paid', 'Rent'],
      ['Omar', 'G1', 'Partial', 'Food'],
    ],
    summary: [('Bills', '3')],
  );

  test('filtered matches search across every column', () {
    final out = report.filtered(query: 'omar');
    expect(out.rows, [
      ['Omar', 'G1', 'Partial', 'Food'],
    ]);
    expect(out.summary.first, ('Shown', '1 of 3'));
  });

  test('filtered applies room, status, and category together', () {
    final out = report.filtered(
      equals: {'room': 'G1', 'status': 'Unpaid', 'category': 'Rent'},
    );
    expect(out.rows, [
      ['Ali', 'G1', 'Unpaid', 'Rent'],
    ]);
  });

  test('filtered is case-insensitive and matches Room No as room', () {
    const report = ReportResult(
      title: 't',
      subtitle: 's',
      columns: ['Name', 'Room No', 'Status'],
      rows: [
        ['Ali', 'G1', 'Unpaid'],
        ['Sara', 'g2', 'Paid'],
      ],
    );
    final out = report.filtered(equals: {'room': ' g1 '});
    expect(out.rows, [
      ['Ali', 'G1', 'Unpaid'],
    ]);
  });

  test('filtered leaves totals unchanged when nothing is selected', () {
    final out = report.filtered();
    expect(out.rows.length, 3);
    expect(out.summary, [('Bills', '3')]);
  });

  test('distinct room values follow the hostel walk', () {
    const report = ReportResult(
      title: 't',
      subtitle: 's',
      columns: ['Room'],
      rows: [
        ['C2'],
        ['HB1'],
        ['G10'],
        ['G2'],
        ['F1'],
        ['HA1'],
      ],
    );
    expect(report.distinctValues('room'), [
      'G2',
      'G10',
      'F1',
      'HA1',
      'C2',
      'HB1',
    ]);
  });

  test('filtered keeps matching Excel detail rows', () {
    const report = ReportResult(
      title: 't',
      subtitle: 's',
      columns: ['Name', 'Room'],
      rows: [
        ['Ali', 'G1'],
        ['Sara', 'G2'],
      ],
      exportColumns: ['Name', 'Room', 'Mobile'],
      exportRows: [
        ['Ali', 'G1', '0300'],
        ['Sara', 'G2', '0311'],
      ],
    );
    final out = report.filtered(equals: {'room': 'G1'});
    expect(out.spreadsheetRows, [
      ['Ali', 'G1', '0300'],
    ]);
  });
}
