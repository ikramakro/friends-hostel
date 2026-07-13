import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../../core/widgets/month_selector.dart';
import 'bill_extras_dialog.dart';
import 'billing_providers.dart';

class BillingScreen extends ConsumerStatefulWidget {
  const BillingScreen({super.key});

  @override
  ConsumerState<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends ConsumerState<BillingScreen> {
  PaymentStatus? _statusFilter;
  bool _generating = false;

  /// Nudges the admin to back up before a bulk billing run when reminders are on
  /// and the last backup is missing or stale. Returns true to proceed.
  Future<bool> _confirmBackup() async {
    final settings = await ref.read(settingsRepositoryProvider).get();
    if (settings == null || !settings.backupReminderEnabled) return true;
    final last = settings.lastBackupAt;
    final stale =
        last == null || DateTime.now().difference(last).inDays >= 7;
    if (!stale) return true;
    if (!mounted) return true;

    final choice = await fluent.showDialog<String>(
      context: context,
      builder: (context) => fluent.ContentDialog(
        title: const Text('Back up before generating?'),
        content: Text(
          last == null
              ? 'No backup exists yet. Generating bills changes your data — '
                  'creating a backup first is recommended.'
              : 'Your last backup was on ${Formatters.date(last)}. '
                  'Create a fresh backup before generating bills?',
        ),
        actions: [
          fluent.Button(
            onPressed: () => Navigator.of(context).pop('cancel'),
            child: const Text('Cancel'),
          ),
          fluent.Button(
            onPressed: () => Navigator.of(context).pop('continue'),
            child: const Text('Continue Without Backup'),
          ),
          fluent.FilledButton(
            onPressed: () => Navigator.of(context).pop('backup'),
            child: const Text('Back Up Now'),
          ),
        ],
      ),
    );
    if (choice == null || choice == 'cancel') return false;
    if (choice == 'backup') {
      try {
        await ref.read(backupServiceProvider).createBackup();
        if (mounted) AppInfo.success(context, 'Backup created.');
      } catch (e) {
        if (mounted) AppInfo.error(context, 'Backup failed: $e');
        return false;
      }
    }
    return true;
  }

  Future<void> _generate() async {
    final proceed = await _confirmBackup();
    if (!proceed) return;
    final month = ref.read(selectedMonthProvider);
    setState(() => _generating = true);
    try {
      final result =
          await ref.read(billingRepositoryProvider).generateForMonth(month);
      if (mounted) {
        AppInfo.success(
          context,
          '${result.created} bill(s) generated, ${result.skipped} skipped for ${Formatters.monthLong(month)}.',
        );
      }
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final billsAsync = ref.watch(billsForSelectedMonthProvider);
    final totals = ref.watch(billingTotalsProvider);
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';

    return AppPage(
      title: 'Monthly Billing',
      subtitle: 'Generate and manage monthly bills',
      actions: [
        const MonthSelector(),
        fluent.FilledButton(
          onPressed: _generating ? null : _generate,
          child: _generating
              ? const SizedBox(
                  width: 16, height: 16, child: fluent.ProgressRing(strokeWidth: 2))
              : const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(fluent.FluentIcons.add),
                    SizedBox(width: 6),
                    Text('Generate Bills'),
                  ],
                ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SummaryStrip(totals: totals, symbol: symbol),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              fluent.ComboBox<PaymentStatus?>(
                value: _statusFilter,
                placeholder: const Text('All statuses'),
                items: [
                  const fluent.ComboBoxItem(
                      value: null, child: Text('All statuses')),
                  for (final s in PaymentStatus.values)
                    fluent.ComboBoxItem(value: s, child: Text(s.label)),
                ],
                onChanged: (v) => setState(() => _statusFilter = v),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: billsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (bills) {
                final filtered = _statusFilter == null
                    ? bills
                    : bills
                        .where((b) => b.paymentStatus == _statusFilter)
                        .toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.calculator,
                    title: 'No bills for this month',
                    message:
                        'Use "Generate Bills" to create bills for all active students.',
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Student', flex: 3),
                    AppColumn('Room', flex: 1),
                    AppColumn('Total', flex: 2, alignEnd: true),
                    AppColumn('Received', flex: 2, alignEnd: true),
                    AppColumn('Remaining', flex: 2, alignEnd: true),
                    AppColumn('Status', flex: 2),
                  ],
                  rowCount: filtered.length,
                  cellsBuilder: (i) {
                    final b = filtered[i];
                    return [
                      AppCell(b.studentNameSnapshot, bold: true),
                      AppCell(b.roomNoSnapshot ?? '-'),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                            Formatters.currency(b.totalBill, symbol: symbol)),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                            Formatters.currency(b.received, symbol: symbol)),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                          Formatters.currency(b.remaining, symbol: symbol),
                        ),
                      ),
                      AppStatusBadge.payment(b.paymentStatus),
                    ];
                  },
                  rowActions: (i) => [
                    fluent.IconButton(
                      icon: const Icon(fluent.FluentIcons.edit, size: 14),
                      onPressed: () =>
                          showBillExtrasDialog(context, ref, filtered[i]),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({required this.totals, required this.symbol});
  final BillingTotals totals;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, String value, Color color) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            margin: const EdgeInsets.only(right: AppSpacing.md),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              border: Border.all(color: color.withValues(alpha: 0.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: fluent.FluentTheme.of(context)
                        .typography
                        .caption
                        ?.copyWith(color: AppColors.neutral)),
                const SizedBox(height: 2),
                Text(value,
                    style: fluent.FluentTheme.of(context).typography.subtitle),
              ],
            ),
          ),
        );

    return Row(
      children: [
        chip('Bills', '${totals.count}', AppColors.info),
        chip('Total', Formatters.currency(totals.total, symbol: symbol),
            AppColors.brand),
        chip('Received', Formatters.currency(totals.received, symbol: symbol),
            AppColors.success),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              border: Border.all(color: AppColors.danger.withValues(alpha: 0.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Remaining',
                    style: fluent.FluentTheme.of(context)
                        .typography
                        .caption
                        ?.copyWith(color: AppColors.neutral)),
                const SizedBox(height: 2),
                Text(Formatters.currency(totals.remaining, symbol: symbol),
                    style: fluent.FluentTheme.of(context).typography.subtitle),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
