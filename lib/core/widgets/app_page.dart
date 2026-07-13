import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Standard page layout: a header row (title, subtitle, actions) above scrollable
/// content. Keeps spacing and typography consistent across every module.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
    required this.child,
    this.scrollable = false,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final Widget child;
  final bool scrollable;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final typography = fluent.FluentTheme.of(context).typography;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: typography.title),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        subtitle!,
                        style: typography.body?.copyWith(color: AppColors.neutral),
                      ),
                    ),
                ],
              ),
            ),
            if (actions.isNotEmpty)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final action in actions)
                    Padding(
                      padding: const EdgeInsets.only(left: AppSpacing.sm),
                      child: action,
                    ),
                ],
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        if (scrollable) child else Expanded(child: child),
      ],
    );

    return Padding(
      padding: padding,
      child: scrollable ? SingleChildScrollView(child: content) : content,
    );
  }
}
