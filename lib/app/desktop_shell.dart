import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/database/app_database.dart';
import '../core/providers/ui_providers.dart';
import '../features/audit_logs/presentation/audit_logs_screen.dart';
import '../features/auth/presentation/auth_controller.dart';
import '../features/auth/presentation/firebase_auth_controller.dart';
import '../features/backup/presentation/backup_screen.dart';
import '../features/billing/presentation/billing_screen.dart';
import '../features/complaints/presentation/complaints_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/expenses/presentation/expenses_screen.dart';
import '../features/help/presentation/help_screen.dart';
import '../features/inventory/presentation/inventory_screen.dart';
import '../features/leave/presentation/leave_screen.dart';
import '../features/payments/presentation/payments_screen.dart';
import '../features/receipts/presentation/receipts_screen.dart';
import '../features/reports/presentation/reports_screen.dart';
import '../features/rooms/presentation/rooms_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/staff/presentation/staff_screen.dart';
import '../features/students/presentation/students_screen.dart';
import '../features/visitors/presentation/visitors_screen.dart';
import 'navigation.dart';
import 'theme/app_colors.dart';

/// The main desktop chrome: a persistent sidebar (Fluent NavigationPane) with a
/// top command bar. The body swaps based on the selected destination.
class DesktopShell extends ConsumerStatefulWidget {
  const DesktopShell({super.key});

  @override
  ConsumerState<DesktopShell> createState() => _DesktopShellState();
}

class _DesktopShellState extends ConsumerState<DesktopShell> {
  int _index = 0;

  Widget _bodyFor(AppDestination destination) {
    return switch (destination) {
      AppDestination.dashboard => const DashboardScreen(),
      AppDestination.students => const StudentsScreen(),
      AppDestination.rooms => const RoomsScreen(),
      AppDestination.billing => const BillingScreen(),
      AppDestination.payments => const PaymentsScreen(),
      AppDestination.expenses => const ExpensesScreen(),
      AppDestination.receipts => const ReceiptsScreen(),
      AppDestination.reports => const ReportsScreen(),
      AppDestination.complaints => const ComplaintsScreen(),
      AppDestination.inventory => const InventoryScreen(),
      AppDestination.visitors => const VisitorsScreen(),
      AppDestination.leave => const LeaveScreen(),
      AppDestination.staff => const StaffScreen(),
      AppDestination.backup => const BackupScreen(),
      AppDestination.settings => const SettingsScreen(),
      AppDestination.auditLogs => const AuditLogsScreen(),
      AppDestination.help => const HelpScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeModeProvider) == fluent.ThemeMode.dark;
    final user = ref.watch(authControllerProvider);
    final permissions = ref.watch(permissionsProvider);

    // Only show destinations the signed-in role may open. Falls back to the
    // full list defensively if permissions somehow resolve to null.
    final visible = permissions == null
        ? AppDestination.values.toList()
        : AppDestination.values.where(permissions.can).toList();
    if (_index >= visible.length) _index = 0;

    return fluent.NavigationView(
      titleBar: fluent.TitleBar(
        icon: const _BrandLogo(),
        title: const Text(AppConstants.appName),
        endHeader: Padding(
          padding: const EdgeInsets.only(right: AppSpacing.md),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              fluent.Tooltip(
                message:
                    isDark ? 'Switch to light mode' : 'Switch to dark mode',
                child: fluent.IconButton(
                  icon: Icon(isDark
                      ? fluent.FluentIcons.sunny
                      : fluent.FluentIcons.clear_night),
                  onPressed: () =>
                      ref.read(themeModeProvider.notifier).toggle(),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (user != null) _UserMenu(user: user),
            ],
          ),
        ),
      ),
      pane: fluent.NavigationPane(
        selected: _index,
        onChanged: (i) => setState(() => _index = i),
        displayMode: fluent.PaneDisplayMode.compact,
        items: [
          for (final destination in visible)
            fluent.PaneItem(
              icon: Icon(destination.icon),
              title: Text(destination.label),
              body: _bodyFor(destination),
            ),
        ],
      ),
    );
  }
}

/// Shows the signed-in user's name and role with a flyout menu to sign out.
class _UserMenu extends ConsumerWidget {
  const _UserMenu({required this.user});
  final StaffUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = fluent.FluentTheme.of(context);
    return fluent.DropDownButton(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(fluent.FluentIcons.contact, size: 14),
          const SizedBox(width: 6),
          Text(
            '${user.name} · ${user.role.label}',
            style: theme.typography.caption,
          ),
        ],
      ),
      items: [
        fluent.MenuFlyoutItem(
          leading: const Icon(fluent.FluentIcons.sign_out),
          text: const Text('Sign Out'),
          onPressed: () async {
            await ref.read(authControllerProvider.notifier).logout();
            await ref.read(firebaseAuthControllerProvider.notifier).signOut();
          },
        ),
      ],
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: AppColors.brand,
        borderRadius: BorderRadius.circular(5),
      ),
      alignment: Alignment.center,
      child: const Text(
        'F3',
        style: TextStyle(
          color: Color(0xFFFFFFFF),
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}
