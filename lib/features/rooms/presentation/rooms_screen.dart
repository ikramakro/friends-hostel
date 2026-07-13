import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../domain/room_occupancy.dart';
import 'room_detail_dialog.dart';
import 'room_form_dialog.dart';

class RoomsScreen extends ConsumerWidget {
  const RoomsScreen({super.key});

  Future<void> _delete(
      BuildContext context, WidgetRef ref, RoomOccupancy o) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Room',
      message: 'Delete room "${o.room.roomNo}"? This cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(roomRepositoryProvider).deleteRoom(o.room);
      if (context.mounted) AppInfo.success(context, 'Room deleted.');
    } catch (e) {
      if (context.mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomsAsync = ref.watch(roomsOccupancyStreamProvider);
    return AppPage(
      title: 'Rooms & Beds',
      subtitle: 'Occupancy and bed availability',
      actions: [
        fluent.FilledButton(
          onPressed: () => showRoomFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add Room'),
            ],
          ),
        ),
      ],
      child: roomsAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (rooms) {
          if (rooms.isEmpty) {
            return AppEmptyState(
              title: 'No rooms yet',
              message: 'Add rooms to start assigning students.',
              action: fluent.FilledButton(
                onPressed: () => showRoomFormDialog(context, ref),
                child: const Text('Add Room'),
              ),
            );
          }
          return SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const spacing = AppSpacing.md;
                final columns = (constraints.maxWidth / 240).floor().clamp(1, 5);
                final width =
                    (constraints.maxWidth - (columns - 1) * spacing) / columns;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final room in rooms)
                      SizedBox(
                        width: width,
                        child: _RoomCard(
                          occupancy: room,
                          onTap: () => showRoomDetailDialog(context, ref, room),
                          onEdit: () => showRoomFormDialog(context, ref,
                              existing: room.room),
                          onDelete: () => _delete(context, ref, room),
                        ),
                      ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.occupancy,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });
  final RoomOccupancy occupancy;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    final pct = occupancy.totalBeds == 0
        ? 0.0
        : occupancy.occupiedBeds / occupancy.totalBeds;
    return fluent.HoverButton(
      onPressed: onTap,
      builder: (context, states) => AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Room ${occupancy.room.roomNo}',
                    style: theme.typography.subtitle),
              ),
              AppStatusBadge.room(occupancy.status),
            ],
          ),
          if (occupancy.room.floorSection != null)
            Text(occupancy.room.floorSection!,
                style: theme.typography.caption
                    ?.copyWith(color: AppColors.neutral)),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${occupancy.occupiedBeds}/${occupancy.totalBeds} beds'),
              Text('${occupancy.availableBeds} free',
                  style: const TextStyle(color: AppColors.success)),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              height: 6,
              color: AppColors.neutral.withValues(alpha: 0.15),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: pct.clamp(0.0, 1.0),
                child: Container(
                  color: occupancy.isOverCapacity
                      ? AppColors.danger
                      : AppColors.brand,
                ),
              ),
            ),
          ),
          if (occupancy.assignedStudents.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            for (final s in occupancy.assignedStudents)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  children: [
                    const Icon(fluent.FluentIcons.contact, size: 12),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text('Bed ${s.bedNo ?? '-'} · ${s.name}',
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: theme.typography.caption),
                    ),
                  ],
                ),
              ),
          ],
          if (onEdit != null || onDelete != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onEdit != null)
                  fluent.IconButton(
                    icon: const Icon(fluent.FluentIcons.edit, size: 14),
                    onPressed: onEdit,
                  ),
                if (onDelete != null)
                  fluent.IconButton(
                    icon: const Icon(fluent.FluentIcons.delete, size: 14),
                    onPressed: onDelete,
                  ),
              ],
            ),
          ],
        ],
      ),
      ),
    );
  }
}
