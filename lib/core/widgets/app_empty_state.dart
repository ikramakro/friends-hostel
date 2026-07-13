import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Friendly placeholder shown when a list or query returns no rows.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon = fluent.FluentIcons.info,
    this.action,
  });

  final String title;
  final String? message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final typography = fluent.FluentTheme.of(context).typography;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: AppColors.neutral.withValues(alpha: 0.6)),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: typography.subtitle),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: typography.body?.copyWith(color: AppColors.neutral),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: AppSpacing.lg),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Centered progress indicator for loading states.
class AppLoading extends StatelessWidget {
  const AppLoading({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const fluent.ProgressRing(),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(message!),
          ],
        ],
      ),
    );
  }
}

/// Centered error display for failed async states.
class AppErrorState extends StatelessWidget {
  const AppErrorState({super.key, required this.error, this.onRetry});
  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: fluent.FluentIcons.error,
      title: 'Something went wrong',
      message: '$error',
      action: onRetry == null
          ? null
          : fluent.Button(onPressed: onRetry, child: const Text('Retry')),
    );
  }
}
