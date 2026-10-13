import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Three summary cards for this month’s student fee status.
class FeeStatusCards extends StatelessWidget {
  const FeeStatusCards({
    super.key,
    required this.paid,
    required this.partial,
    required this.unpaid,
    this.onPaid,
    this.onPartial,
    this.onUnpaid,
  });

  final int paid;
  final int partial;
  final int unpaid;
  final VoidCallback? onPaid;
  final VoidCallback? onPartial;
  final VoidCallback? onUnpaid;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.md;
        final columns = (constraints.maxWidth / 220).floor().clamp(1, 3);
        final width =
            (constraints.maxWidth - (columns - 1) * spacing) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            SizedBox(
              width: width,
              child: _StatusCard(
                label: 'Paid',
                count: paid,
                color: AppColors.success,
                icon: fluent.FluentIcons.completed,
                onTap: onPaid,
              ),
            ),
            SizedBox(
              width: width,
              child: _StatusCard(
                label: 'Partial paid',
                count: partial,
                color: AppColors.warning,
                icon: fluent.FluentIcons.clock,
                onTap: onPartial,
              ),
            ),
            SizedBox(
              width: width,
              child: _StatusCard(
                label: 'Unpaid',
                count: unpaid,
                color: AppColors.danger,
                icon: fluent.FluentIcons.error,
                onTap: onUnpaid,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.label,
    required this.count,
    required this.color,
    required this.icon,
    this.onTap,
  });

  final String label;
  final int count;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    final card = Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppSpacing.sm),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typography.subtitle?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typography.caption?.copyWith(
                    color: AppColors.neutral,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              fluent.FluentIcons.chevron_right,
              size: 12,
              color: AppColors.neutral,
            ),
        ],
      ),
    );
    if (onTap == null) return card;
    return fluent.HoverButton(
      onPressed: onTap,
      cursor: SystemMouseCursors.click,
      builder: (context, states) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          color: states.isHovered
              ? color.withValues(alpha: 0.06)
              : const Color(0x00000000),
        ),
        child: card,
      ),
    );
  }
}
