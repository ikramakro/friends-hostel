import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import 'payment_form_dialog.dart';

class PaymentsScreen extends ConsumerStatefulWidget {
  const PaymentsScreen({super.key});

  @override
  ConsumerState<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends ConsumerState<PaymentsScreen> {
  String _query = '';

  Future<void> _printReceipt(Payment p) async {
    try {
      final service = ref.read(receiptServiceProvider);
      final data = await service.gather(p);
      await service.printReceipt(data);
    } catch (e) {
      if (mounted) AppInfo.error(context, 'Could not open receipt: $e');
    }
  }

  Future<void> _delete(Payment p) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Payment',
      message:
          'Delete payment ${p.receiptNo} of ${Formatters.currency(p.amountPaid)}? '
          'The linked bill will be recalculated.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(paymentRepositoryProvider).deletePayment(p);
      if (mounted) AppInfo.success(context, 'Payment deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final paymentsAsync = ref.watch(paymentsStreamProvider);
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Payments',
      subtitle: 'Record payments and print receipts',
      actions: [
        fluent.FilledButton(
          onPressed: () => showPaymentFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add Payment'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          fluent.TextBox(
            placeholder: 'Search by student, receipt no or method…',
            prefix: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(fluent.FluentIcons.search, size: 14),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: paymentsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (payments) {
                final filtered = payments.where((p) {
                  return query.isEmpty ||
                      p.studentNameSnapshot.toLowerCase().contains(query) ||
                      p.receiptNo.toLowerCase().contains(query) ||
                      p.studentId.toLowerCase().contains(query) ||
                      p.paymentMethod.label.toLowerCase().contains(query);
                }).toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.money,
                    title: 'No payments yet',
                    message: 'Record a payment to generate a receipt.',
                    action: fluent.FilledButton(
                      onPressed: () => showPaymentFormDialog(context, ref),
                      child: const Text('Add Payment'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Receipt No', flex: 3),
                    AppColumn('Student', flex: 3),
                    AppColumn('Month', flex: 2),
                    AppColumn('Method', flex: 2),
                    AppColumn('Date', flex: 2),
                    AppColumn('Amount', flex: 2, alignEnd: true),
                  ],
                  rowCount: filtered.length,
                  cellsBuilder: (i) {
                    final p = filtered[i];
                    return [
                      AppCell(p.receiptNo, bold: true),
                      AppCell(p.studentNameSnapshot),
                      AppCell(Formatters.monthShort(p.month)),
                      AppCell(p.paymentMethod.label),
                      AppCell(Formatters.date(p.date)),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          Formatters.currency(p.amountPaid, symbol: symbol),
                          style: const TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ];
                  },
                  rowActions: (i) {
                    final p = filtered[i];
                    return [
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.print, size: 14),
                        onPressed: () => _printReceipt(p),
                      ),
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.delete, size: 14),
                        onPressed: () => _delete(p),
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
}
