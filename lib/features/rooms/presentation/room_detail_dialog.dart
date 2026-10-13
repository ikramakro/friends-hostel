import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../billing/presentation/billing_providers.dart';
import '../../students/presentation/shift_room_dialog.dart';
import '../../students/presentation/student_form_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';
import '../domain/room_occupancy.dart';

/// Read-only detail view for a single room: assigned students, related
/// complaints and inventory assigned to the room.
Future<void> showRoomDetailDialog(
  BuildContext context,
  WidgetRef ref,
  RoomOccupancy occupancy,
) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _RoomDetailDialog(occupancy: occupancy),
  );
}

/// Looks up a room by number and opens [showRoomDetailDialog].
Future<void> showRoomDetailByRoomNo(
  BuildContext context,
  WidgetRef ref,
  String roomNo,
) async {
  final occupancy =
      await ref.read(roomRepositoryProvider).occupancyForRoomNo(roomNo);
  if (!context.mounted) return;
  if (occupancy == null) {
    AppInfo.error(context, 'Room $roomNo was not found.');
    return;
  }
  await showRoomDetailDialog(context, ref, occupancy);
}

class _RoomDetail {
  const _RoomDetail(this.complaints, this.inventory);
  final List<Complaint> complaints;
  final List<InventoryItem> inventory;
}

class _RoomDetailDialog extends ConsumerStatefulWidget {
  const _RoomDetailDialog({required this.occupancy});
  final RoomOccupancy occupancy;

  @override
  ConsumerState<_RoomDetailDialog> createState() => _RoomDetailDialogState();
}

class _RoomDetailDialogState extends ConsumerState<_RoomDetailDialog> {
  late final Future<_RoomDetail> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_RoomDetail> _load() async {
    final db = ref.read(databaseProvider);
    final roomNo = widget.occupancy.room.roomNo;
    final complaints = await db.complaintsDao.forRoom(roomNo);
    final inventory = await db.inventoryDao.forRoom(roomNo);
    return _RoomDetail(complaints, inventory);
  }

  Future<void> _unassign(Student student) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Remove from room',
      message:
          'Remove ${student.name} from room ${widget.occupancy.room.roomNo}? '
          'The student stays in the list, without a room.',
      confirmLabel: 'Remove room',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(studentRepositoryProvider).clearRoomAssignment(student);
      if (!mounted) return;
      AppInfo.success(context, '${student.name} removed from the room.');
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  Future<void> _cancelSet(Student student) async {
    final roomNo = widget.occupancy.room.roomNo;
    final ok = await showConfirmDialog(
      context,
      title: 'Cancel set',
      message:
          'Cancel ${student.name}\'s set in $roomNo? They leave this room and move to Set Cancel.',
      confirmLabel: 'Cancel set',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(studentRepositoryProvider).cancelSet(student);
      if (!mounted) return;
      AppInfo.success(context, '${student.name} moved to Set Cancel.');
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  Future<void> _shiftRoom(Student student) async {
    final shifted = await showShiftRoomDialog(context, ref, student);
    if (shifted && mounted) Navigator.of(context).pop();
  }

  Future<void> _addStudent({String? bedNo}) async {
    final beds = widget.occupancy.emptyBedNos;
    await showStudentFormDialog(
      context,
      ref,
      roomNo: widget.occupancy.room.roomNo,
      bedNo: bedNo ?? (beds.isEmpty ? null : beds.first),
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.occupancy;
    final theme = fluent.FluentTheme.of(context);
    final feeByStudent = watchMonthFees(ref).statusByStudent;

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 680, maxHeight: 760),
      title: Row(
        children: [
          Expanded(child: Text('Room ${o.room.roomNo}')),
          AppStatusBadge.room(o.status),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: AppSpacing.lg,
              runSpacing: AppSpacing.sm,
              children: [
                _fact('Floor / Section', o.room.floorSection ?? '-'),
                _fact('Total Beds', '${o.totalBeds}'),
                _fact('Occupied', '${o.occupiedBeds}'),
                _fact('Available', '${o.availableBeds}'),
              ],
            ),
            if (o.room.notes != null && o.room.notes!.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(o.room.notes!,
                  style: theme.typography.caption
                      ?.copyWith(color: AppColors.neutral)),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text('Assigned Students', style: theme.typography.subtitle),
            const SizedBox(height: AppSpacing.sm),
            if (o.assignedStudents.isEmpty)
              const _Muted('No active students in this room.')
            else
              for (final s in o.assignedStudents)
                fluent.ListTile(
                  leading: const Icon(fluent.FluentIcons.contact),
                  title: Text(s.name),
                  subtitle: Text('${s.studentId} · Bed ${s.bedNo ?? '-'}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppStatusBadge.monthFee(
                        feeByStudent[s.studentId],
                        compact: true,
                      ),
                      const SizedBox(width: 6),
                      AppStatusBadge.student(s.status),
                      fluent.Tooltip(
                        message: 'Shift room',
                        child: fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.navigate_forward, size: 14),
                          onPressed: () => _shiftRoom(s),
                        ),
                      ),
                      fluent.Tooltip(
                        message: 'Cancel set',
                        child: fluent.IconButton(
                          icon: const Icon(
                              fluent.FluentIcons.circle_stop, size: 14),
                          onPressed: () => _cancelSet(s),
                        ),
                      ),
                      fluent.Tooltip(
                        message: 'Remove room',
                        child: fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.clear, size: 14),
                          onPressed: () => _unassign(s),
                        ),
                      ),
                    ],
                  ),
                  onPressed: () => showStudentProfileDialog(context, ref, s),
                ),
            if (o.emptyBedNos.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              for (final bed in o.emptyBedNos)
                fluent.ListTile(
                  leading: const Icon(fluent.FluentIcons.add_friend),
                  title: Text('Bed $bed'),
                  subtitle: const Text('Empty'),
                  trailing: fluent.Button(
                    onPressed: () => _addStudent(bedNo: bed),
                    child: const Text('Add student'),
                  ),
                ),
            ],
            const SizedBox(height: AppSpacing.lg),
            FutureBuilder<_RoomDetail>(
              future: _future,
              builder: (context, snap) {
                if (!snap.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: AppLoading(),
                  );
                }
                final data = snap.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Complaints', style: theme.typography.subtitle),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.complaints.isEmpty)
                      const _Muted('No complaints logged for this room.')
                    else
                      for (final c in data.complaints)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.warning),
                          title: Text(c.title),
                          subtitle: Text(
                              '${c.complaintId} · ${Formatters.date(c.createdAt)}'),
                          trailing: AppStatusBadge.complaint(c.status),
                        ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Inventory', style: theme.typography.subtitle),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.inventory.isEmpty)
                      const _Muted('No inventory assigned to this room.')
                    else
                      for (final item in data.inventory)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.stack),
                          title: Text(item.itemName),
                          subtitle: Text(
                              '${item.category} · Qty ${item.quantity}'),
                          trailing: AppStatusBadge(
                            label: item.condition.label,
                            color: AppColors.info,
                          ),
                        ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        fluent.FilledButton(
          onPressed: () => _addStudent(),
          child: const Text('Add student'),
        ),
      ],
    );
  }

  Widget _fact(String label, String value) => SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: fluent.FluentTheme.of(context)
                    .typography
                    .caption
                    ?.copyWith(color: AppColors.neutral)),
            Text(value),
          ],
        ),
      );
}

class _Muted extends StatelessWidget {
  const _Muted(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Text(text, style: const TextStyle(color: AppColors.neutral)),
      );
}
