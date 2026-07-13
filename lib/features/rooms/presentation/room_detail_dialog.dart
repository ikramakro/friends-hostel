import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_status_badge.dart';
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

  @override
  Widget build(BuildContext context) {
    final o = widget.occupancy;
    final theme = fluent.FluentTheme.of(context);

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
                  trailing: AppStatusBadge.student(s.status),
                ),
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
        fluent.FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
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
