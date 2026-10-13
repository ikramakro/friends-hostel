import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/room_order.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../../core/widgets/month_selector.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../billing/presentation/billing_providers.dart';
import '../../import/presentation/bulk_import_dialog.dart';
import '../../import/presentation/google_form_intake_dialog.dart';
import 'student_form_dialog.dart';
import 'student_profile_dialog.dart';
import 'shift_room_dialog.dart';

enum _StudentListSection { current, setCancel, left }

class StudentsScreen extends ConsumerStatefulWidget {
  const StudentsScreen({super.key});

  @override
  ConsumerState<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends ConsumerState<StudentsScreen> {
  static const _allRooms = '__all__';

  String _query = '';
  _StudentListSection _section = _StudentListSection.current;
  String _roomFilter = _allRooms;

  Future<void> _clearRoom(Student s) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Remove from room',
      message:
          'Remove ${s.name} from room ${s.roomNo ?? '-'}? The student stays in the list, without a room.',
      confirmLabel: 'Remove room',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(studentRepositoryProvider).clearRoomAssignment(s);
      if (mounted) AppInfo.success(context, '${s.name} removed from the room.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  Future<void> _cancelSet(Student s) async {
    final room = s.roomNo ?? '-';
    final ok = await showConfirmDialog(
      context,
      title: 'Cancel set',
      message:
          'Cancel ${s.name}\'s set in $room? They leave the room and move to Set Cancel.',
      confirmLabel: 'Cancel set',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(studentRepositoryProvider).cancelSet(s);
      if (!mounted) return;
      setState(() => _section = _StudentListSection.setCancel);
      AppInfo.success(context, '${s.name} moved to Set Cancel.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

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
      if (!mounted) return;
      setState(() => _section = _StudentListSection.left);
      AppInfo.success(context, '${s.name} marked as left.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  bool _inSection(Student s) => switch (_section) {
        _StudentListSection.current => !s.status.isClosed,
        _StudentListSection.setCancel =>
          s.status == StudentStatus.setCancelled,
        _StudentListSection.left => s.status == StudentStatus.left,
      };

  @override
  Widget build(BuildContext context) {
    final studentsAsync = ref.watch(studentsStreamProvider);
    final feeByStudent = watchMonthFees(ref).statusByStudent;
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Students',
      subtitle: 'Manage residents, assignments and this month\'s fees',
      actions: [
        const MonthSelector(),
        fluent.Button(
          onPressed: () => showGoogleFormIntakeDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.questionnaire),
              SizedBox(width: 6),
              Text('Google Form'),
            ],
          ),
        ),
        fluent.Button(
          onPressed: () => showBulkImportDialog(
            context,
            ref,
            kind: BulkImportKind.students,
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
      child: studentsAsync.when(
        loading: () => const AppLoading(),
        error: (e, st) => AppErrorState(error: e),
        data: (students) {
          final rooms = {
            for (final s in students)
              if ((s.roomNo ?? '').isNotEmpty) s.roomNo!,
          }.toList()
            ..sort(RoomOrder.compareRooms);
          final currentCount =
              students.where((s) => !s.status.isClosed).length;
          final cancelCount = students
              .where((s) => s.status == StudentStatus.setCancelled)
              .length;
          final leftCount =
              students.where((s) => s.status == StudentStatus.left).length;
          final filtered = students.where((s) {
            final matchesRoom =
                _roomFilter == _allRooms || s.roomNo == _roomFilter;
            final matchesQuery = query.isEmpty ||
                s.name.toLowerCase().contains(query) ||
                s.studentId.toLowerCase().contains(query) ||
                (s.cnic ?? '').toLowerCase().contains(query) ||
                (s.contact ?? '').toLowerCase().contains(query) ||
                (s.fatherName ?? '').toLowerCase().contains(query) ||
                (s.roomNo ?? '').toLowerCase().contains(query) ||
                (s.bedNo ?? '').toLowerCase().contains(query) ||
                (s.address ?? '').toLowerCase().contains(query) ||
                (s.presentAddress ?? '').toLowerCase().contains(query) ||
                (s.institution ?? '').toLowerCase().contains(query) ||
                (s.educationType ?? '').toLowerCase().contains(query) ||
                (s.semester ?? '').toLowerCase().contains(query) ||
                (s.notes ?? '').toLowerCase().contains(query);
            return _inSection(s) && matchesRoom && matchesQuery;
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  fluent.ToggleButton(
                    checked: _section == _StudentListSection.current,
                    onChanged: (_) => setState(
                        () => _section = _StudentListSection.current),
                    child: Text('Current ($currentCount)'),
                  ),
                  fluent.ToggleButton(
                    checked: _section == _StudentListSection.setCancel,
                    onChanged: (_) => setState(
                        () => _section = _StudentListSection.setCancel),
                    child: Text('Set Cancel ($cancelCount)'),
                  ),
                  fluent.ToggleButton(
                    checked: _section == _StudentListSection.left,
                    onChanged: (_) =>
                        setState(() => _section = _StudentListSection.left),
                    child: Text('Left ($leftCount)'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFilterBar(
                searchPlaceholder:
                    'Search by name, ID, CNIC, father, contact, room, bed or remarks…',
                onSearchChanged: (v) => setState(() => _query = v),
                filters: [
                  fluent.ComboBox<String>(
                    value: rooms.contains(_roomFilter) || _roomFilter == _allRooms
                        ? _roomFilter
                        : _allRooms,
                    items: [
                      const fluent.ComboBoxItem(
                          value: _allRooms, child: Text('All rooms')),
                      for (final r in rooms)
                        fluent.ComboBoxItem(value: r, child: Text(r)),
                    ],
                    onChanged: (v) =>
                        setState(() => _roomFilter = v ?? _allRooms),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: filtered.isEmpty
                    ? AppEmptyState(
                        title: switch (_section) {
                          _StudentListSection.setCancel =>
                            'No cancelled sets',
                          _StudentListSection.left => 'No left students',
                          _StudentListSection.current => 'No students found',
                        },
                        message: switch (_section) {
                          _StudentListSection.setCancel =>
                            'Cancel a set from the room or Current list to move the student here.',
                          _StudentListSection.left =>
                            'Students marked as left appear in this section.',
                          _StudentListSection.current =>
                            'Try adjusting your search or filters.',
                        },
                        action: _section == _StudentListSection.current
                            ? fluent.FilledButton(
                                onPressed: () =>
                                    showStudentFormDialog(context, ref),
                                child: const Text('Add Student'),
                              )
                            : null,
                      )
                    : AppDataTable(
                        columns: const [
                          AppColumn('Student ID', flex: 2),
                          AppColumn('Name', flex: 3),
                          AppColumn('Room / Bed', flex: 2),
                          AppColumn('Contact', flex: 2),
                          AppColumn('Monthly', flex: 2, alignEnd: true),
                          AppColumn('This month', flex: 2),
                          AppColumn('Status', flex: 2),
                          AppColumn('Remarks', flex: 3),
                        ],
                        rowCount: filtered.length,
                        onRowTap: (i) => showStudentProfileDialog(
                            context, ref, filtered[i]),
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
                            AppStatusBadge.monthFee(
                              feeByStudent[s.studentId],
                              compact: true,
                            ),
                            AppStatusBadge.student(s.status),
                            AppCell(
                              (s.notes ?? '').trim().isEmpty
                                  ? '-'
                                  : s.notes!.trim(),
                              muted: (s.notes ?? '').trim().isEmpty,
                            ),
                          ];
                        },
                        rowActions: (i) {
                          final s = filtered[i];
                          return [
                            fluent.Tooltip(
                              message: 'Edit',
                              child: fluent.IconButton(
                                icon: const Icon(fluent.FluentIcons.edit,
                                    size: 14),
                                onPressed: () => showStudentFormDialog(
                                    context, ref,
                                    existing: s),
                              ),
                            ),
                            if (!s.status.isClosed)
                              fluent.Tooltip(
                                message: 'Shift room',
                                child: fluent.IconButton(
                                  icon: const Icon(
                                      fluent.FluentIcons.navigate_forward,
                                      size: 14),
                                  onPressed: () =>
                                      showShiftRoomDialog(context, ref, s),
                                ),
                              ),
                            if (!s.status.isClosed &&
                                (s.roomNo ?? '').isNotEmpty)
                              fluent.Tooltip(
                                message: 'Remove room',
                                child: fluent.IconButton(
                                  icon: const Icon(fluent.FluentIcons.clear,
                                      size: 14),
                                  onPressed: () => _clearRoom(s),
                                ),
                              ),
                            if (!s.status.isClosed)
                              fluent.Tooltip(
                                message: 'Cancel set',
                                child: fluent.IconButton(
                                  icon: const Icon(
                                      fluent.FluentIcons.circle_stop,
                                      size: 14),
                                  onPressed: () => _cancelSet(s),
                                ),
                              ),
                            if (!s.status.isClosed)
                              fluent.Tooltip(
                                message: 'Mark as left',
                                child: fluent.IconButton(
                                  icon: const Icon(fluent.FluentIcons.leave,
                                      size: 14),
                                  onPressed: () => _markLeft(s),
                                ),
                              ),
                          ];
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
