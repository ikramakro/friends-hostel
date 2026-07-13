import 'package:fluent_ui/fluent_ui.dart' as fluent;

/// Declarative list of the sidebar destinations. The shell renders these and
/// swaps the body based on the selected index — a clean custom navigation
/// structure without an external router package.
enum AppDestination {
  dashboard('Dashboard', fluent.FluentIcons.view_dashboard),
  students('Students', fluent.FluentIcons.people),
  rooms('Rooms & Beds', fluent.FluentIcons.home),
  billing('Billing', fluent.FluentIcons.calculator),
  payments('Payments', fluent.FluentIcons.money),
  expenses('Expenses', fluent.FluentIcons.recurring_task),
  receipts('Receipts', fluent.FluentIcons.receipt_processing),
  reports('Reports', fluent.FluentIcons.report_document),
  complaints('Complaints', fluent.FluentIcons.warning),
  inventory('Inventory', fluent.FluentIcons.stack),
  visitors('Visitors', fluent.FluentIcons.contact_card_settings),
  leave('Leave & Exit', fluent.FluentIcons.leave),
  staff('Staff', fluent.FluentIcons.security_group),
  backup('Backup', fluent.FluentIcons.cloud_download),
  settings('Settings', fluent.FluentIcons.settings),
  auditLogs('Audit Logs', fluent.FluentIcons.history),
  help('Help', fluent.FluentIcons.help);

  const AppDestination(this.label, this.icon);
  final String label;
  final fluent.IconData icon;
}
