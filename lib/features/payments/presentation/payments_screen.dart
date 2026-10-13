import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../import/presentation/bulk_import_dialog.dart';
import '../../receipts/presentation/receipt_preview_dialog.dart';
import 'payment_form_dialog.dart';

class PaymentsScreen extends ConsumerStatefulWidget {
  const PaymentsScreen({super.key});

  @override
  ConsumerState<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends ConsumerState<PaymentsScreen> {
  String _query = '';
  PaymentMethod? _methodFilter;

  Future<void> _printReceipt(Payment p) async {
    try {
      await showReceiptPreviewDialog(context, ref, p);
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
    final names = StudentNames.index(
      ref.watch(studentsStreamProvider).asData?.value ?? const [],
    );
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Revenue',
      subtitle: 'Record collections and print receipts',
      actions: [
        fluent.Button(
          onPressed: () => showBulkImportDialog(
            context,
            ref,
            kind: BulkImportKind.payments,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.upload),
              SizedBox(width: 6),
              Text('Bulk upload'),
            ],
          ),
        ),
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
          AppFilterBar(
            searchPlaceholder:
                'Search by student, S. No, receipt, ID, method, remarks, or amount…',
            onSearchChanged: (v) => setState(() => _query = v),
            filters: [
              fluent.ComboBox<PaymentMethod?>(
                value: _methodFilter,
                placeholder: const Text('All methods'),
                items: [
                  const fluent.ComboBoxItem(
                      value: null, child: Text('All methods')),
                  for (final m in PaymentMethod.values)
                    fluent.ComboBoxItem(value: m, child: Text(m.label)),
                ],
                onChanged: (v) => setState(() => _methodFilter = v),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: paymentsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (payments) {
                final filtered = payments.where((p) {
                  if (_methodFilter != null && p.paymentMethod != _methodFilter) {
                    return false;
                  }
                  return query.isEmpty ||
                      StudentNames.resolve(
                        names,
                        p.studentId,
                        p.studentNameSnapshot,
                      ).toLowerCase().contains(query) ||
                      p.receiptNo.toLowerCase().contains(query) ||
                      (p.sNo ?? '').toLowerCase().contains(query) ||
                      p.studentId.toLowerCase().contains(query) ||
                      p.paymentMethod.label.toLowerCase().contains(query) ||
                      p.amountPaid.toString().contains(query) ||
                      (p.remarks ?? '').toLowerCase().contains(query) ||
                      (p.receivedBy ?? '').toLowerCase().contains(query);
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
                    AppColumn('S. No', flex: 2),
                    AppColumn('Receipt No', flex: 3),
                    AppColumn('Student', flex: 3),
                    AppColumn('Month', flex: 2),
                    AppColumn('Method', flex: 2),
                    AppColumn('Date', flex: 2),
                    AppColumn('Amount', flex: 2, alignEnd: true),
                    AppColumn('Remarks', flex: 3),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) => _printReceipt(filtered[i]),
                  cellsBuilder: (i) {
                    final p = filtered[i];
                    return [
                      AppCell(
                        (p.sNo ?? '').trim().isEmpty ? '-' : p.sNo!.trim(),
                        bold: true,
                      ),
                      AppCell(p.receiptNo),
                      AppCell(
                        StudentNames.resolve(
                          names,
                          p.studentId,
                          p.studentNameSnapshot,
                        ),
                      ),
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
                      AppCell(
                        (p.remarks ?? '').trim().isEmpty
                            ? '-'
                            : p.remarks!.trim(),
                        muted: (p.remarks ?? '').trim().isEmpty,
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
