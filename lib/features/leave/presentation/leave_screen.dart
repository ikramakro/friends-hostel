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
import 'leave_form_dialog.dart';

class LeaveScreen extends ConsumerStatefulWidget {
  const LeaveScreen({super.key});

  @override
  ConsumerState<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends ConsumerState<LeaveScreen> {
  LeaveStatus? _statusFilter;

  Future<void> _delete(LeaveLog l) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Request',
      message: 'Delete this leave / exit request?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(leaveRepositoryProvider).deleteLeave(l);
      if (mounted) AppInfo.success(context, 'Request deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final leavesAsync = ref.watch(leaveLogsStreamProvider);
    final students = ref.watch(studentsStreamProvider).asData?.value ?? [];
    final nameById = {for (final s in students) s.studentId: s.name};

    return AppPage(
      title: 'Leave & Exit Log',
      subtitle: 'Approvals for student leave and vacate requests',
      actions: [
        fluent.FilledButton(
          onPressed: () => showLeaveFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Log Request'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              fluent.ComboBox<LeaveStatus?>(
                value: _statusFilter,
                placeholder: const Text('All statuses'),
                items: [
                  const fluent.ComboBoxItem(
                      value: null, child: Text('All statuses')),
                  for (final s in LeaveStatus.values)
                    fluent.ComboBoxItem(value: s, child: Text(s.label)),
                ],
                onChanged: (v) => setState(() => _statusFilter = v),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: leavesAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (leaves) {
                final filtered = _statusFilter == null
                    ? leaves
                    : leaves.where((l) => l.status == _statusFilter).toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.leave,
                    title: 'No leave requests',
                    message: 'Log a leave or exit request to track approvals.',
                    action: fluent.FilledButton(
                      onPressed: () => showLeaveFormDialog(context, ref),
                      child: const Text('Log Request'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Student', flex: 3),
                    AppColumn('Type', flex: 2),
                    AppColumn('From', flex: 2),
                    AppColumn('To', flex: 2),
                    AppColumn('Approved By', flex: 2),
                    AppColumn('Status', flex: 2),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) =>
                      showLeaveFormDialog(context, ref, existing: filtered[i]),
                  cellsBuilder: (i) {
                    final l = filtered[i];
                    return [
                      AppCell(nameById[l.studentId] ?? l.studentId, bold: true),
                      AppCell(l.leaveType ?? '-'),
                      AppCell(Formatters.date(l.fromDate)),
                      AppCell(Formatters.date(l.toDate)),
                      AppCell(l.approvedBy ?? '-'),
                      AppStatusBadge.leave(l.status),
                    ];
                  },
                  rowActions: (i) {
                    final l = filtered[i];
                    return [
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.edit, size: 14),
                        onPressed: () =>
                            showLeaveFormDialog(context, ref, existing: l),
                      ),
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.delete, size: 14),
                        onPressed: () => _delete(l),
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
