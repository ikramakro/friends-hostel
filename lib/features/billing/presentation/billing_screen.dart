import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../../core/widgets/fee_status_cards.dart';
import '../../../core/widgets/month_selector.dart';
import '../../payments/presentation/payment_form_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';
import '../domain/fee_promise.dart';
import 'bill_extras_dialog.dart';
import 'billing_providers.dart';
import 'promise_date_dialog.dart';

class BillingScreen extends ConsumerStatefulWidget {
  const BillingScreen({super.key});

  @override
  ConsumerState<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends ConsumerState<BillingScreen> {
  PaymentStatus? _statusFilter;
  String? _roomFilter;
  FeePromiseFilter _promiseFilter = FeePromiseFilter.all;
  String _query = '';
  bool _generating = false;

  Future<void> _generate() async {
    setState(() => _generating = true);
    try {
      final month = ref.read(selectedMonthProvider);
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
    final billsAsync = ref.watch(billingStreamProvider);
    final fees = watchMonthFees(ref);
    final openBills = fees.openBills;
    final totals = fees.totals;
    final counts = fees.counts;
    final names = StudentNames.index(
      ref.watch(studentsStreamProvider).asData?.value ?? const [],
    );
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';

    return AppPage(
      title: 'Fee',
      subtitle: 'Generate and manage student fees',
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
          FeeStatusCards(
            paid: counts.paid,
            partial: counts.partial,
            unpaid: counts.unpaid,
            onPaid: () => setState(() => _statusFilter = PaymentStatus.paid),
            onPartial: () =>
                setState(() => _statusFilter = PaymentStatus.partial),
            onUnpaid: () =>
                setState(() => _statusFilter = PaymentStatus.unpaid),
          ),
          const SizedBox(height: AppSpacing.md),
          AppFilterBar(
            searchPlaceholder:
                'Search by student, ID, room, slip or promise note…',
            onSearchChanged: (v) => setState(() => _query = v),
            filters: [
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
              fluent.ComboBox<String>(
                value: _roomFilter ?? '__all__',
                items: [
                  const fluent.ComboBoxItem(
                      value: '__all__', child: Text('All rooms')),
                  for (final r in _roomsFrom(openBills))
                    fluent.ComboBoxItem(value: r, child: Text(r)),
                ],
                onChanged: (v) => setState(
                    () => _roomFilter = v == null || v == '__all__' ? null : v),
              ),
              fluent.ComboBox<FeePromiseFilter>(
                value: _promiseFilter,
                items: [
                  for (final f in FeePromiseFilter.values)
                    fluent.ComboBoxItem(value: f, child: Text(f.label)),
                ],
                onChanged: (v) =>
                    setState(() => _promiseFilter = v ?? FeePromiseFilter.all),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: billsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (_) {
                final query = _query.trim().toLowerCase();
                final filtered = openBills.where((b) {
                  if (_statusFilter != null &&
                      b.paymentStatus != _statusFilter) {
                    return false;
                  }
                  if (_roomFilter != null &&
                      (b.roomNoSnapshot ?? '') != _roomFilter) {
                    return false;
                  }
                  if (!FeePromise.matches(b, _promiseFilter)) return false;
                  if (query.isEmpty) return true;
                  final name = StudentNames.resolve(
                    names,
                    b.studentId,
                    b.studentNameSnapshot,
                  );
                  return name.toLowerCase().contains(query) ||
                      b.studentId.toLowerCase().contains(query) ||
                      (b.roomNoSnapshot ?? '').toLowerCase().contains(query) ||
                      (b.slipNo ?? '').toLowerCase().contains(query) ||
                      b.billingId.toLowerCase().contains(query) ||
                      (b.promisedNote ?? '').toLowerCase().contains(query) ||
                      FeePromise.label(b).toLowerCase().contains(query);
                }).toList()
                  ..sort(FeePromise.compare);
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
                    AppColumn('S. No', flex: 1),
                    AppColumn('Student', flex: 3),
                    AppColumn('Room', flex: 1),
                    AppColumn('Total', flex: 2, alignEnd: true),
                    AppColumn('Received', flex: 2, alignEnd: true),
                    AppColumn('Remaining', flex: 2, alignEnd: true),
                    AppColumn('Promise', flex: 2),
                    AppColumn('Status', flex: 2),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) => showStudentProfileById(
                      context, ref, filtered[i].studentId),
                  cellsBuilder: (i) {
                    final b = filtered[i];
                    final promise = FeePromise.of(b);
                    return [
                      AppCell('${i + 1}', bold: true),
                      AppCell(
                        StudentNames.resolve(
                          names,
                          b.studentId,
                          b.studentNameSnapshot,
                        ),
                        bold: true,
                      ),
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
                      AppCell(
                        FeePromise.label(b),
                        muted: promise == FeePromiseState.none,
                        color: promise == FeePromiseState.none
                            ? null
                            : FeePromise.color(promise),
                      ),
                      AppStatusBadge.payment(b.paymentStatus),
                    ];
                  },
                  rowActions: (i) {
                    final bill = filtered[i];
                    return [
                      fluent.Tooltip(
                        message: 'Record payment',
                        child: fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.money, size: 14),
                          onPressed: () => showPaymentFormDialog(
                            context,
                            ref,
                            studentId: bill.studentId,
                          ),
                        ),
                      ),
                      if (bill.remaining > 0)
                        fluent.Tooltip(
                          message: 'Promise date',
                          child: fluent.IconButton(
                            icon: const Icon(fluent.FluentIcons.calendar,
                                size: 14),
                            onPressed: () =>
                                showPromiseDateDialog(context, ref, bill),
                          ),
                        ),
                      fluent.Tooltip(
                        message: 'Edit extras',
                        child: fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.edit, size: 14),
                          onPressed: () =>
                              showBillExtrasDialog(context, ref, bill),
                        ),
                      ),
                    ];
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<String> _roomsFrom(List bills) {
    final rooms = {
      for (final b in bills)
        if ((b.roomNoSnapshot ?? '').isNotEmpty) b.roomNoSnapshot as String,
    }.toList()
      ..sort();
    return rooms;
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
