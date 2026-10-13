import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_page.dart';
import 'receipt_preview_dialog.dart';

class ReceiptsScreen extends ConsumerStatefulWidget {
  const ReceiptsScreen({super.key});

  @override
  ConsumerState<ReceiptsScreen> createState() => _ReceiptsScreenState();
}

class _ReceiptsScreenState extends ConsumerState<ReceiptsScreen> {
  String _query = '';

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
      title: 'Receipts',
      subtitle: 'Preview, print and export payment receipts',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          fluent.TextBox(
            placeholder: 'Search receipts by student, S. No, or receipt no…',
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
                      StudentNames.resolve(
                        names,
                        p.studentId,
                        p.studentNameSnapshot,
                      ).toLowerCase().contains(query) ||
                      p.receiptNo.toLowerCase().contains(query) ||
                      (p.sNo ?? '').toLowerCase().contains(query);
                }).toList();
                if (filtered.isEmpty) {
                  return const AppEmptyState(
                    icon: fluent.FluentIcons.receipt_processing,
                    title: 'No receipts yet',
                    message: 'Receipts appear here once payments are recorded.',
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('S. No', flex: 2),
                    AppColumn('Receipt No', flex: 3),
                    AppColumn('Student', flex: 3),
                    AppColumn('Month', flex: 2),
                    AppColumn('Date', flex: 2),
                    AppColumn('Amount', flex: 2, alignEnd: true),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) =>
                      showReceiptPreviewDialog(context, ref, filtered[i]),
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
                      AppCell(Formatters.date(p.date)),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                            Formatters.currency(p.amountPaid, symbol: symbol)),
                      ),
                    ];
                  },
                  rowActions: (i) => [
                    fluent.IconButton(
                      icon: const Icon(fluent.FluentIcons.view, size: 14),
                      onPressed: () =>
                          showReceiptPreviewDialog(context, ref, filtered[i]),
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
