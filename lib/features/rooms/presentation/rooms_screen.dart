import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../../core/widgets/fee_status_cards.dart';
import '../../../core/widgets/month_selector.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../../core/utils/student_names.dart';
import '../../billing/presentation/billing_providers.dart';
import '../../dashboard/presentation/dashboard_detail_dialog.dart';
import '../../import/presentation/bulk_import_dialog.dart';
import '../../students/presentation/student_form_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';
import '../domain/room_occupancy.dart';
import 'room_detail_dialog.dart';
import 'room_form_dialog.dart';

class RoomsScreen extends ConsumerStatefulWidget {
  const RoomsScreen({super.key});

  @override
  ConsumerState<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends ConsumerState<RoomsScreen> {
  String _query = '';
  RoomStatus? _statusFilter;
  String? _floorFilter;

  Future<void> _delete(RoomOccupancy o) async {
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
      if (mounted) AppInfo.success(context, 'Room deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final roomsAsync = ref.watch(roomsOccupancyStreamProvider);
    final fees = watchMonthFees(ref);
    final counts = fees.counts;
    final bills = fees.openBills;
    final feeByStudent = fees.statusByStudent;
    final names = StudentNames.index(
      ref.watch(studentsStreamProvider).asData?.value ?? const [],
    );
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final query = _query.trim().toLowerCase();

    return AppPage(
      title: 'Rooms',
      subtitle: 'Occupancy, beds, and this month\'s fee status',
      actions: [
        const MonthSelector(),
        fluent.Button(
          onPressed: () => showBulkImportDialog(
            context,
            ref,
            kind: BulkImportKind.rooms,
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
          final floors = {
            for (final o in rooms)
              if ((o.room.floorSection ?? '').isNotEmpty) o.room.floorSection!,
          }.toList()
            ..sort();
          final filtered = rooms.where((o) {
            if (_statusFilter != null && o.status != _statusFilter) {
              return false;
            }
            if (_floorFilter != null && o.room.floorSection != _floorFilter) {
              return false;
            }
            if (query.isEmpty) return true;
            final inRoom = o.room.roomNo.toLowerCase().contains(query) ||
                (o.room.floorSection ?? '').toLowerCase().contains(query) ||
                (o.room.notes ?? '').toLowerCase().contains(query);
            final inStudents = o.assignedStudents.any((s) =>
                s.name.toLowerCase().contains(query) ||
                (s.contact ?? '').contains(query) ||
                (s.bedNo ?? '').contains(query));
            return inRoom || inStudents;
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FeeStatusCards(
                paid: counts.paid,
                partial: counts.partial,
                unpaid: counts.unpaid,
                onPaid: () => showDashboardDetailDialog(
                  context,
                  kind: DashboardDetailKind.paidFees,
                  rooms: rooms,
                  bills: bills,
                  names: names,
                  symbol: symbol,
                ),
                onPartial: () => showDashboardDetailDialog(
                  context,
                  kind: DashboardDetailKind.partialFees,
                  rooms: rooms,
                  bills: bills,
                  names: names,
                  symbol: symbol,
                ),
                onUnpaid: () => showDashboardDetailDialog(
                  context,
                  kind: DashboardDetailKind.unpaidFees,
                  rooms: rooms,
                  bills: bills,
                  names: names,
                  symbol: symbol,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppFilterBar(
                searchPlaceholder:
                    'Search by room, floor, student, phone, or bed…',
                onSearchChanged: (v) => setState(() => _query = v),
                filters: [
                  fluent.ComboBox<RoomStatus?>(
                    value: _statusFilter,
                    placeholder: const Text('All occupancy'),
                    items: [
                      const fluent.ComboBoxItem(
                          value: null, child: Text('All occupancy')),
                      for (final s in RoomStatus.values)
                        fluent.ComboBoxItem(value: s, child: Text(s.label)),
                    ],
                    onChanged: (v) => setState(() => _statusFilter = v),
                  ),
                  fluent.ComboBox<String?>(
                    value: _floorFilter,
                    placeholder: const Text('All floors'),
                    items: [
                      const fluent.ComboBoxItem(
                          value: null, child: Text('All floors')),
                      for (final f in floors)
                        fluent.ComboBoxItem(value: f, child: Text(f)),
                    ],
                    onChanged: (v) => setState(() => _floorFilter = v),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: filtered.isEmpty
                    ? AppEmptyState(
                        title: rooms.isEmpty ? 'No rooms yet' : 'No rooms found',
                        message: rooms.isEmpty
                            ? 'Add rooms to start assigning students.'
                            : 'Try adjusting your search or filters.',
                        action: fluent.FilledButton(
                          onPressed: () => showRoomFormDialog(context, ref),
                          child: const Text('Add Room'),
                        ),
                      )
                    : SingleChildScrollView(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            const spacing = AppSpacing.md;
                            final columns =
                                (constraints.maxWidth / 240).floor().clamp(1, 5);
                            final width = (constraints.maxWidth -
                                    (columns - 1) * spacing) /
                                columns;
                            return Wrap(
                              spacing: spacing,
                              runSpacing: spacing,
                              children: [
                                for (final room in filtered)
                                  SizedBox(
                                    width: width,
                                    child: _RoomCard(
                                      occupancy: room,
                                      feeByStudent: feeByStudent,
                                      onTap: () => showRoomDetailDialog(
                                          context, ref, room),
                                      onStudentTap: (s) =>
                                          showStudentProfileDialog(
                                              context, ref, s),
                                      onAddStudent: (bedNo) =>
                                          showStudentFormDialog(
                                        context,
                                        ref,
                                        roomNo: room.room.roomNo,
                                        bedNo: bedNo,
                                      ),
                                      onEdit: () => showRoomFormDialog(
                                          context, ref,
                                          existing: room.room),
                                      onDelete: () => _delete(room),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.occupancy,
    required this.feeByStudent,
    this.onTap,
    this.onStudentTap,
    this.onAddStudent,
    this.onEdit,
    this.onDelete,
  });
  final RoomOccupancy occupancy;
  final Map<String, PaymentStatus> feeByStudent;
  final VoidCallback? onTap;
  final ValueChanged<Student>? onStudentTap;
  final ValueChanged<String?>? onAddStudent;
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
                  padding: const EdgeInsets.only(bottom: 6),
                  child: fluent.HoverButton(
                    onPressed: onStudentTap == null
                        ? null
                        : () => onStudentTap!(s),
                    cursor: SystemMouseCursors.click,
                    builder: (context, states) {
                      final status = feeByStudent[s.studentId];
                      final color = switch (status) {
                        PaymentStatus.paid => AppColors.success,
                        PaymentStatus.partial => AppColors.warning,
                        PaymentStatus.unpaid => AppColors.danger,
                        null => AppColors.neutral,
                      };
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: color.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(fluent.FluentIcons.contact, size: 12),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Bed ${s.bedNo ?? '-'} · ${s.name}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.typography.caption?.copyWith(
                                  color: states.isHovered
                                      ? AppColors.brand
                                      : null,
                                  decoration: states.isHovered
                                      ? TextDecoration.underline
                                      : null,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            AppStatusBadge.monthFee(status, compact: true),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              if (onAddStudent != null)
                for (final bed in occupancy.emptyBedNos)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: fluent.HoverButton(
                      onPressed: () => onAddStudent!(bed),
                      cursor: SystemMouseCursors.click,
                      builder: (context, states) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.brand.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.brand.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(fluent.FluentIcons.add_friend, size: 12),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Bed $bed · Empty',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.typography.caption?.copyWith(
                                  color: states.isHovered
                                      ? AppColors.brand
                                      : AppColors.neutral,
                                ),
                              ),
                            ),
                            Text(
                              'Add',
                              style: theme.typography.caption?.copyWith(
                                color: AppColors.brand,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
            if (onAddStudent != null || onEdit != null || onDelete != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (onAddStudent != null)
                    fluent.Tooltip(
                      message: occupancy.emptyBedNos.isEmpty
                          ? 'Room is full'
                          : 'Add student to this room',
                      child: fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.add_friend, size: 14),
                        onPressed: occupancy.emptyBedNos.isEmpty
                            ? null
                            : () => onAddStudent!(occupancy.emptyBedNos.first),
                      ),
                    ),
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
