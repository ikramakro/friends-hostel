import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_page.dart';
import '../domain/dashboard_stats.dart';
import 'dashboard_providers.dart';
import 'widgets/dashboard_charts.dart';
import 'widgets/kpi_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final month = ref.watch(selectedMonthProvider);
    final settings = ref.watch(settingsStreamProvider).asData?.value;
    final symbol = settings?.currencySymbol ?? 'PKR';

    return AppPage(
      title: 'Dashboard',
      subtitle: settings?.hostelName ?? 'Friends 3 Hostel',
      actions: [_MonthSelector(month: month)],
      child: statsAsync.when(
        loading: () => const AppLoading(message: 'Crunching numbers…'),
        error: (e, _) => AppErrorState(
          error: e,
          onRetry: () => ref.invalidate(dashboardStatsProvider),
        ),
        data: (stats) => _DashboardBody(stats: stats, currencySymbol: symbol),
      ),
    );
  }
}

class _MonthSelector extends ConsumerWidget {
  const _MonthSelector({required this.month});
  final DateTime month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(selectedMonthProvider.notifier);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_left),
          onPressed: notifier.previous,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(
            Formatters.monthLong(month),
            style: fluent.FluentTheme.of(context).typography.bodyStrong,
          ),
        ),
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_right),
          onPressed: notifier.next,
        ),
      ],
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.stats, required this.currencySymbol});
  final DashboardStats stats;
  final String currencySymbol;

  String _money(num v) => Formatters.currency(v, symbol: currencySymbol);

  @override
  Widget build(BuildContext context) {
    final warnings = <Widget>[
      if (stats.overCapacityRooms > 0)
        _WarningBar(
          message:
              '${stats.overCapacityRooms} room(s) are over capacity. Review bed assignments.',
        ),
      if (stats.remainingDues > 0)
        _WarningBar(
          message:
              'Outstanding dues of ${_money(stats.remainingDues)} for ${Formatters.monthLong(stats.month)}.',
          severity: fluent.InfoBarSeverity.warning,
        ),
      if (stats.backupStale)
        _WarningBar(
          message: stats.hasBackup
              ? 'Your last backup was on ${Formatters.date(stats.lastBackupAt)}. Consider creating a fresh backup.'
              : 'No backup has been created yet. Create one from the Backup module.',
          severity: fluent.InfoBarSeverity.warning,
        ),
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final w in warnings) ...[w, const SizedBox(height: AppSpacing.md)],
          _KpiGrid(stats: stats, money: _money),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            title: 'Income vs Expenses',
            subtitle: 'Last 6 months',
            child: IncomeTrendChart(points: stats.incomeTrend),
          ),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumns = constraints.maxWidth > 900;
              final left = _ExpenseByCategoryCard(stats: stats, money: _money);
              final right = _RoomOccupancyCard(stats: stats);
              if (!twoColumns) {
                return Column(children: [
                  left,
                  const SizedBox(height: AppSpacing.lg),
                  right,
                ]);
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: left),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: right),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          _TopUnpaidCard(stats: stats, money: _money),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumns = constraints.maxWidth > 900;
              final left = _RecentPaymentsCard(stats: stats, money: _money);
              final right = _RecentExpensesCard(stats: stats, money: _money);
              if (!twoColumns) {
                return Column(children: [
                  left,
                  const SizedBox(height: AppSpacing.lg),
                  right,
                ]);
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: left),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: right),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WarningBar extends StatelessWidget {
  const _WarningBar({
    required this.message,
    this.severity = fluent.InfoBarSeverity.error,
  });
  final String message;
  final fluent.InfoBarSeverity severity;

  @override
  Widget build(BuildContext context) {
    return fluent.InfoBar(
      title: const Text('Attention'),
      content: Text(message),
      severity: severity,
    );
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.stats, required this.money});
  final DashboardStats stats;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      KpiCard(
        label: 'Total Students',
        value: '${stats.totalStudents}',
        icon: fluent.FluentIcons.people,
      ),
      KpiCard(
        label: 'Active Students',
        value: '${stats.activeStudents}',
        icon: fluent.FluentIcons.contact,
        color: AppColors.success,
      ),
      KpiCard(
        label: 'Left Students',
        value: '${stats.leftStudents}',
        icon: fluent.FluentIcons.leave,
        color: AppColors.neutral,
      ),
      KpiCard(
        label: 'Pending Students',
        value: '${stats.pendingStudents}',
        icon: fluent.FluentIcons.warning,
        color: AppColors.warning,
        warning: stats.pendingStudents > 0,
      ),
      KpiCard(
        label: 'Total Rooms',
        value: '${stats.totalRooms}',
        icon: fluent.FluentIcons.home,
      ),
      KpiCard(
        label: 'Total Beds',
        value: '${stats.totalBeds}',
        icon: fluent.FluentIcons.stack,
      ),
      KpiCard(
        label: 'Occupied Beds',
        value: '${stats.occupiedBeds}',
        icon: fluent.FluentIcons.people,
        color: AppColors.info,
      ),
      KpiCard(
        label: 'Available Beds',
        value: '${stats.availableBeds}',
        icon: fluent.FluentIcons.add_friend,
        color: AppColors.success,
      ),
      KpiCard(
        label: 'Expected Income',
        value: money(stats.monthlyExpectedIncome),
        icon: fluent.FluentIcons.money,
      ),
      KpiCard(
        label: 'Total Received',
        value: money(stats.totalReceived),
        icon: fluent.FluentIcons.payment_card,
        color: AppColors.success,
      ),
      KpiCard(
        label: 'Remaining Dues',
        value: money(stats.remainingDues),
        icon: fluent.FluentIcons.warning,
        color: AppColors.danger,
        warning: stats.remainingDues > 0,
      ),
      KpiCard(
        label: 'Monthly Expenses',
        value: money(stats.monthlyExpenses),
        icon: fluent.FluentIcons.recurring_task,
        color: AppColors.warning,
      ),
      KpiCard(
        label: 'Net Profit',
        value: money(stats.netProfit),
        icon: fluent.FluentIcons.chart_series,
        color: stats.netProfit >= 0 ? AppColors.success : AppColors.danger,
      ),
      KpiCard(
        label: 'Security Deposits',
        value: money(stats.securityDepositsCollected),
        icon: fluent.FluentIcons.shield,
        color: AppColors.info,
      ),
      KpiCard(
        label: 'Open Complaints',
        value: '${stats.openComplaints}',
        icon: fluent.FluentIcons.warning,
        color: AppColors.warning,
        warning: stats.openComplaints > 0,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.md;
        final columns = (constraints.maxWidth / 260).floor().clamp(1, 5);
        final width =
            (constraints.maxWidth - (columns - 1) * spacing) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final card in cards)
              SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}

class _ExpenseByCategoryCard extends StatelessWidget {
  const _ExpenseByCategoryCard({required this.stats, required this.money});
  final DashboardStats stats;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Expenses by Category',
      subtitle: Formatters.monthLong(stats.month),
      child: ExpenseCategoryPie(
        byCategory: stats.expensesByCategory,
        money: money,
      ),
    );
  }
}

class _RoomOccupancyCard extends StatelessWidget {
  const _RoomOccupancyCard({required this.stats});
  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Room Occupancy',
      subtitle: '${stats.totalRooms} rooms · ${stats.totalBeds} beds',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OccupancyDonut(
            occupied: stats.occupiedBeds,
            available: stats.availableBeds,
          ),
          if (stats.overCapacityRooms > 0) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              '${stats.overCapacityRooms} over-capacity room(s)',
              style: const TextStyle(color: AppColors.danger),
            ),
          ],
        ],
      ),
    );
  }
}

class _TopUnpaidCard extends StatelessWidget {
  const _TopUnpaidCard({required this.stats, required this.money});
  final DashboardStats stats;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Top Unpaid Students',
      child: stats.topUnpaid.isEmpty
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: AppEmptyState(
                title: 'All settled',
                message: 'No outstanding bills.',
              ),
            )
          : Column(
              children: [
                for (final b in stats.topUnpaid)
                  fluent.ListTile(
                    leading: const Icon(fluent.FluentIcons.contact),
                    title: Text(b.studentNameSnapshot),
                    subtitle: Text(
                        '${b.studentId} · ${Formatters.monthShort(b.month)}'),
                    trailing: Text(
                      money(b.remaining),
                      style: const TextStyle(
                        color: AppColors.danger,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _RecentPaymentsCard extends StatelessWidget {
  const _RecentPaymentsCard({required this.stats, required this.money});
  final DashboardStats stats;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Recent Payments',
      child: stats.recentPayments.isEmpty
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: AppEmptyState(title: 'No payments yet'),
            )
          : Column(
              children: [
                for (final p in stats.recentPayments)
                  fluent.ListTile(
                    leading: const Icon(fluent.FluentIcons.payment_card),
                    title: Text(p.studentNameSnapshot),
                    subtitle: Text('${p.receiptNo} · ${Formatters.date(p.date)}'),
                    trailing: Text(
                      money(p.amountPaid),
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _RecentExpensesCard extends StatelessWidget {
  const _RecentExpensesCard({required this.stats, required this.money});
  final DashboardStats stats;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Recent Expenses',
      child: stats.recentExpenses.isEmpty
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: AppEmptyState(title: 'No expenses yet'),
            )
          : Column(
              children: [
                for (final e in stats.recentExpenses)
                  fluent.ListTile(
                    leading: const Icon(fluent.FluentIcons.recurring_task),
                    title: Text(e.category),
                    subtitle: Text(
                        '${e.description ?? ''} · ${Formatters.date(e.date)}'),
                    trailing: Text(
                      money(e.amount),
                      style: const TextStyle(
                        color: AppColors.warning,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
