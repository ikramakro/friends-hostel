import 'package:fluent_ui/fluent_ui.dart' as fluent;

/// Sidebar destinations. The shell renders these and swaps the body based on
/// the selected index — no external router package.
enum AppDestination {
  home('Home', fluent.FluentIcons.view_dashboard),
  rooms('Rooms', fluent.FluentIcons.home),
  students('Students', fluent.FluentIcons.people),
  fee('Fee', fluent.FluentIcons.calculator),
  revenue('Revenue', fluent.FluentIcons.money),
  reports('Reports', fluent.FluentIcons.report_document),
  config('Config', fluent.FluentIcons.settings);

  const AppDestination(this.label, this.icon);
  final String label;
  final fluent.IconData icon;
}
