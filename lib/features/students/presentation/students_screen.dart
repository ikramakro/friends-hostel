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
import 'student_form_dialog.dart';
import 'student_profile_dialog.dart';

class StudentsScreen extends ConsumerStatefulWidget {
  const StudentsScreen({super.key});

  @override
  ConsumerState<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends ConsumerState<StudentsScreen> {
  String _query = '';
  StudentStatus? _statusFilter;

  Future<void> _markLeft(Student s) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Mark as Left',
      message:
          'Mark ${s.name} as left? Their history is preserved and the bed is freed.',
      confirmLabel: 'Mark as Left',
    );
    if (!ok) return;
    try {
      await ref.read(studentRepositoryProvider).markAsLeft(s);
      if (mounted) AppInfo.success(context, '${s.name} marked as left.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentsAsync = ref.watch(studentsStreamProvider);
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Students',
      subtitle: 'Manage residents, assignments and fees',
      actions: [
        fluent.FilledButton(
          onPressed: () => showStudentFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add Student'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildFilters(),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: studentsAsync.when(
              loading: () => const AppLoading(),
              error: (e, st) => AppErrorState(error: e),
              data: (students) {
                final filtered = students.where((s) {
                  final matchesStatus =
                      _statusFilter == null || s.status == _statusFilter;
                  final matchesQuery = query.isEmpty ||
                      s.name.toLowerCase().contains(query) ||
                      s.studentId.toLowerCase().contains(query) ||
                      (s.cnic ?? '').toLowerCase().contains(query) ||
                      (s.contact ?? '').toLowerCase().contains(query) ||
                      (s.roomNo ?? '').toLowerCase().contains(query);
                  return matchesStatus && matchesQuery;
                }).toList();

                if (filtered.isEmpty) {
                  return AppEmptyState(
                    title: 'No students found',
                    message: 'Try adjusting your search or filters.',
                    action: fluent.FilledButton(
                      onPressed: () => showStudentFormDialog(context, ref),
                      child: const Text('Add Student'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Student ID', flex: 2),
                    AppColumn('Name', flex: 3),
                    AppColumn('Room / Bed', flex: 2),
                    AppColumn('Contact', flex: 2),
                    AppColumn('Monthly', flex: 2, alignEnd: true),
                    AppColumn('Status', flex: 2),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) => showStudentProfileDialog(context, ref, filtered[i]),
                  cellsBuilder: (i) {
                    final s = filtered[i];
                    return [
                      AppCell(s.studentId, bold: true),
                      AppCell(s.name),
                      AppCell('${s.roomNo ?? '-'} / ${s.bedNo ?? '-'}'),
                      AppCell(s.contact ?? '-'),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                          Formatters.currency(s.monthlyRent + s.foodFee),
                        ),
                      ),
                      AppStatusBadge.student(s.status),
                    ];
                  },
                  rowActions: (i) {
                    final s = filtered[i];
                    return [
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.edit, size: 14),
                        onPressed: () =>
                            showStudentFormDialog(context, ref, existing: s),
                      ),
                      if (s.status != StudentStatus.left)
                        fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.leave, size: 14),
                          onPressed: () => _markLeft(s),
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

  Widget _buildFilters() {
    return Row(
      children: [
        Expanded(
          child: fluent.TextBox(
            placeholder: 'Search by name, ID, CNIC, contact or room…',
            prefix: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(fluent.FluentIcons.search, size: 14),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        fluent.ComboBox<StudentStatus?>(
          value: _statusFilter,
          placeholder: const Text('All statuses'),
          items: [
            const fluent.ComboBoxItem(value: null, child: Text('All statuses')),
            for (final s in StudentStatus.values)
              fluent.ComboBoxItem(value: s, child: Text(s.label)),
          ],
          onChanged: (v) => setState(() => _statusFilter = v),
        ),
      ],
    );
  }
}
