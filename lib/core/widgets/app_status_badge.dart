import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';
import '../constants/enums.dart';

/// A small colored pill used to convey a status. Colors map to the app's
/// semantic palette so states read consistently everywhere.
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color color;
  final IconData? icon;
  final bool compact;

  factory AppStatusBadge.student(StudentStatus status) => AppStatusBadge(
        label: status.label,
        color: switch (status) {
          StudentStatus.active => AppColors.success,
          StudentStatus.left => AppColors.neutral,
          StudentStatus.pending => AppColors.warning,
          StudentStatus.setCancelled => AppColors.danger,
        },
      );

  factory AppStatusBadge.payment(PaymentStatus status, {bool compact = false}) =>
      AppStatusBadge(
        label: status.label,
        compact: compact,
        color: switch (status) {
          PaymentStatus.paid => AppColors.success,
          PaymentStatus.partial => AppColors.warning,
          PaymentStatus.unpaid => AppColors.danger,
        },
      );

  /// Selected-month fee status. [status] is null when no bill exists yet.
  factory AppStatusBadge.monthFee(PaymentStatus? status, {bool compact = false}) {
    if (status == null) {
      return AppStatusBadge(
        label: 'No bill',
        color: AppColors.neutral,
        compact: compact,
      );
    }
    return AppStatusBadge.payment(status, compact: compact);
  }

  factory AppStatusBadge.room(RoomStatus status) => AppStatusBadge(
        label: status.label,
        color: switch (status) {
          RoomStatus.empty => AppColors.neutral,
          RoomStatus.available => AppColors.info,
          RoomStatus.full => AppColors.success,
          RoomStatus.overCapacity => AppColors.danger,
        },
      );

  factory AppStatusBadge.complaint(ComplaintStatus status) => AppStatusBadge(
        label: status.label,
        color: switch (status) {
          ComplaintStatus.open => AppColors.danger,
          ComplaintStatus.inProgress => AppColors.warning,
          ComplaintStatus.resolved => AppColors.success,
          ComplaintStatus.closed => AppColors.neutral,
        },
      );

  factory AppStatusBadge.leave(LeaveStatus status) => AppStatusBadge(
        label: status.label,
        color: switch (status) {
          LeaveStatus.pending => AppColors.warning,
          LeaveStatus.approved => AppColors.success,
          LeaveStatus.rejected => AppColors.danger,
        },
      );

  factory AppStatusBadge.priority(ComplaintPriority priority) => AppStatusBadge(
        label: priority.label,
        color: switch (priority) {
          ComplaintPriority.low => AppColors.neutral,
          ComplaintPriority.medium => AppColors.info,
          ComplaintPriority.high => AppColors.warning,
          ComplaintPriority.urgent => AppColors.danger,
        },
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: compact
          ? const EdgeInsets.symmetric(horizontal: 7, vertical: 2)
          : const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: fluent.FluentTheme.of(context).typography.caption?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: compact ? 11 : null,
                ),
          ),
        ],
      ),
    );
  }
}
