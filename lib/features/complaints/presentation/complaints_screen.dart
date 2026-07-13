import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import 'complaint_form_dialog.dart';

class ComplaintsScreen extends ConsumerStatefulWidget {
  const ComplaintsScreen({super.key});

  @override
  ConsumerState<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends ConsumerState<ComplaintsScreen> {
  ComplaintStatus? _statusFilter;

  Future<void> _delete(Complaint c) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Complaint',
      message: 'Delete complaint "${c.title}"?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(complaintRepositoryProvider).deleteComplaint(c);
      if (mounted) AppInfo.success(context, 'Complaint deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final complaintsAsync = ref.watch(complaintsStreamProvider);

    return AppPage(
      title: 'Complaints & Maintenance',
      subtitle: 'Track issues and their resolution',
      actions: [
        fluent.FilledButton(
          onPressed: () => showComplaintFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Log Complaint'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              fluent.ComboBox<ComplaintStatus?>(
                value: _statusFilter,
                placeholder: const Text('All statuses'),
                items: [
                  const fluent.ComboBoxItem(
                      value: null, child: Text('All statuses')),
                  for (final s in ComplaintStatus.values)
                    fluent.ComboBoxItem(value: s, child: Text(s.label)),
                ],
                onChanged: (v) => setState(() => _statusFilter = v),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: complaintsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (complaints) {
                final filtered = _statusFilter == null
                    ? complaints
                    : complaints
                        .where((c) => c.status == _statusFilter)
                        .toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.warning,
                    title: 'No complaints',
                    message: 'Log a complaint to start tracking maintenance.',
                    action: fluent.FilledButton(
                      onPressed: () => showComplaintFormDialog(context, ref),
                      child: const Text('Log Complaint'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('ID', flex: 2),
                    AppColumn('Title', flex: 3),
                    AppColumn('Room', flex: 1),
                    AppColumn('Priority', flex: 2),
                    AppColumn('Status', flex: 2),
                    AppColumn('Created', flex: 2),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) => showComplaintFormDialog(context, ref,
                      existing: filtered[i]),
                  cellsBuilder: (i) {
                    final c = filtered[i];
                    return [
                      AppCell(c.complaintId, bold: true),
                      AppCell(c.title),
                      AppCell(c.roomNo ?? '-'),
                      AppStatusBadge.priority(c.priority),
                      AppStatusBadge.complaint(c.status),
                      AppCell(Formatters.date(c.createdAt)),
                    ];
                  },
                  rowActions: (i) {
                    final c = filtered[i];
                    return [
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.edit, size: 14),
                        onPressed: () => showComplaintFormDialog(context, ref,
                            existing: c),
                      ),
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.delete, size: 14),
                        onPressed: () => _delete(c),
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
