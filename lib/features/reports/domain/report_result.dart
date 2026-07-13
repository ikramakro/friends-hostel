/// A generic, renderable/exportable report: a titled table plus summary rows.
///
/// Keeping every report in this shape lets a single screen render them and a
/// single exporter turn any of them into CSV or PDF.
class ReportResult {
  const ReportResult({
    required this.title,
    required this.subtitle,
    required this.columns,
    required this.rows,
    this.summary = const [],
  });

  final String title;
  final String subtitle;
  final List<String> columns;
  final List<List<String>> rows;

  /// (label, value) pairs shown as a summary strip and appended to exports.
  final List<(String, String)> summary;

  bool get isEmpty => rows.isEmpty;
}

/// The catalog of available reports.
enum ReportType {
  monthlyIncome('Monthly Income'),
  monthlyDues('Monthly Dues'),
  studentLedger('Student Ledger'),
  roomOccupancy('Room Occupancy'),
  expenses('Expense Report'),
  netProfit('Net Profit'),
  securityDeposits('Security Deposits'),
  paymentMethods('Payment Method Summary'),
  leftStudents('Left Students'),
  complaints('Complaints');

  const ReportType(this.label);
  final String label;

  /// Whether the report is scoped to the selected month.
  bool get isMonthly => switch (this) {
        ReportType.monthlyIncome ||
        ReportType.monthlyDues ||
        ReportType.expenses ||
        ReportType.netProfit ||
        ReportType.paymentMethods =>
          true,
        _ => false,
      };
}
