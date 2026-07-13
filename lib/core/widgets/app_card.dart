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
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final typography = fluent.FluentTheme.of(context).typography;
    return forui.FCard.raw(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title!, style: typography.subtitle),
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
                ],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
