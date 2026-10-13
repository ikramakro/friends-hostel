import '../../../core/utils/room_order.dart';

/// A generic, renderable/exportable report: a titled table plus summary rows.
///
/// Keeping every report in this shape lets a single screen render them and a
/// single exporter turn any of them into PDF, Excel, or a long image.
class ReportResult {
  const ReportResult({
    required this.title,
    required this.subtitle,
    required this.columns,
    required this.rows,
    this.summary = const [],
    this.exportColumns,
    this.exportRows,
  });

  final String title;
  final String subtitle;
  final List<String> columns;
  final List<List<String>> rows;

  /// Wider columns used by Excel. Falls back to [columns] when omitted.
  final List<String>? exportColumns;

  /// Wider rows used by Excel. Falls back to [rows] when omitted.
  final List<List<String>>? exportRows;

  /// (label, value) pairs shown as a summary strip and appended to exports.
  final List<(String, String)> summary;

  List<String> get spreadsheetColumns => exportColumns ?? columns;

  List<List<String>> get spreadsheetRows => exportRows ?? rows;

  bool get isEmpty => rows.isEmpty;

  int? columnIndex(String name) {
    final needle = name.trim().toLowerCase();
    if (needle.isEmpty) return null;
    for (var i = 0; i < columns.length; i++) {
      final header = columns[i].trim().toLowerCase();
      if (header == needle) return i;
    }
    for (var i = 0; i < columns.length; i++) {
      final header = columns[i].trim().toLowerCase();
      if (header.startsWith('$needle ') || header.endsWith(' $needle')) {
        return i;
      }
    }
    return null;
  }

  List<String> distinctValues(String columnName) {
    final index = columnIndex(columnName);
    if (index == null) return const [];
    final values = <String>{};
    for (final row in rows) {
      if (index < row.length && row[index].trim().isNotEmpty) {
        values.add(row[index].trim());
      }
    }
    final list = values.toList();
    final key = columnName.trim().toLowerCase();
    if (key == 'room' || key.startsWith('room ')) {
      list.sort(RoomOrder.compareRooms);
    } else {
      list.sort();
    }
    return list;
  }

  ReportResult filtered({
    String query = '',
    Map<String, String?> equals = const {},
  }) {
    final constraints = <(int, String)>[];
    for (final entry in equals.entries) {
      final value = entry.value?.trim();
      if (value == null || value.isEmpty) continue;
      final index = columnIndex(entry.key);
      if (index != null) constraints.add((index, value.toLowerCase()));
    }
    final q = query.trim().toLowerCase();
    final indexes = <int>[];
    for (var i = 0; i < rows.length; i++) {
      if (_rowKept(rows[i], q, constraints)) indexes.add(i);
    }
    final isFiltered = q.isNotEmpty || constraints.isNotEmpty;
    final filteredRows = [for (final i in indexes) rows[i]];
    List<List<String>>? filteredExport;
    if (exportRows != null && exportRows!.length == rows.length) {
      filteredExport = [for (final i in indexes) exportRows![i]];
    } else if (exportRows != null && exportColumns != null) {
      filteredExport = _filterRows(
        exportRows!,
        query: query,
        equals: equals,
        columns: exportColumns!,
      );
    }
    return ReportResult(
      title: title,
      subtitle: subtitle,
      columns: columns,
      rows: filteredRows,
      exportColumns: exportColumns,
      exportRows: filteredExport,
      summary: [
        if (isFiltered) ('Shown', '${filteredRows.length} of ${rows.length}'),
        ...summary,
      ],
    );
  }

  bool _rowKept(List<String> row, String q, List<(int, String)> constraints) {
    for (final (index, value) in constraints) {
      if (index >= row.length || row[index].trim().toLowerCase() != value) {
        return false;
      }
    }
    if (q.isEmpty) return true;
    return row.any((cell) => cell.toLowerCase().contains(q));
  }

  static List<List<String>> _filterRows(
    List<List<String>> source, {
    required String query,
    required Map<String, String?> equals,
    required List<String> columns,
  }) {
    final result = ReportResult(
      title: '',
      subtitle: '',
      columns: columns,
      rows: source,
    );
    return result.filtered(query: query, equals: equals).rows;
  }
}

/// The catalog of available reports.
enum ReportType {
  monthlyIncome('Monthly Income'),
  monthlyDues('Monthly Dues'),
  promisedFees('Promised Fees'),
  studentLedger('Student Ledger'),
  roomOccupancy('Room Occupancy'),
  expenses('Expense Report'),
  netProfit('Net Profit'),
  securityDeposits('Security Deposits'),
  paymentMethods('Payment Method Summary'),
  leftStudents('Left Students'),
  setCancelled('Set Cancel'),
  complaints('Complaints');

  const ReportType(this.label);
  final String label;

  /// Whether the report is scoped to the selected month.
  bool get isMonthly => switch (this) {
        ReportType.monthlyIncome ||
        ReportType.monthlyDues ||
        ReportType.promisedFees ||
        ReportType.studentLedger ||
        ReportType.expenses ||
        ReportType.netProfit ||
        ReportType.paymentMethods =>
          true,
        _ => false,
      };
}
