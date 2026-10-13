import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart' as forui;

import '../../app/theme/app_colors.dart';

/// A polished content card built on Forui's [forui.FCard], with an optional
/// title/subtitle header. Used everywhere content needs a raised surface.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.trailing,
    this.onHeaderTap,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onHeaderTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return forui.FCard.raw(
      child: Padding(
        padding: padding,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final expand = constraints.hasBoundedHeight;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize:
                  expand ? MainAxisSize.max : MainAxisSize.min,
              children: [
                if (title != null) ...[
                  _CardHeader(
                    title: title!,
                    subtitle: subtitle,
                    trailing: trailing,
                    onTap: onHeaderTap,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (expand) Expanded(child: child) else child,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final typography = fluent.FluentTheme.of(context).typography;
    final header = Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: typography.subtitle),
              if (subtitle case final s?)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    s,
                    style: typography.caption?.copyWith(
                      color: AppColors.neutral,
                    ),
                  ),
                ),
            ],
          ),
        ),
        ?trailing,
        if (onTap != null && trailing == null)
          Icon(
            fluent.FluentIcons.chevron_right,
            size: 12,
            color: AppColors.neutral,
          ),
      ],
    );
    if (onTap == null) return header;
    return fluent.HoverButton(
      onPressed: onTap,
      cursor: SystemMouseCursors.click,
      builder: (context, states) => DecoratedBox(
        decoration: BoxDecoration(
          color: states.isHovered
              ? AppColors.neutral.withValues(alpha: 0.08)
              : const Color(0x00000000),
          borderRadius: BorderRadius.circular(6),
        ),
        child: header,
      ),
    );
  }
}
