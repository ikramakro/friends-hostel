import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/ui_providers.dart';
import '../utils/formatters.dart';

/// A compact previous/next month stepper bound to [selectedMonthProvider].
/// Shared by the dashboard, billing, payments and reports headers.
class MonthSelector extends ConsumerWidget {
  const MonthSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final notifier = ref.read(selectedMonthProvider.notifier);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_left),
          onPressed: notifier.previous,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(
            Formatters.monthLong(month),
            style: fluent.FluentTheme.of(context).typography.bodyStrong,
          ),
        ),
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_right),
          onPressed: notifier.next,
        ),
      ],
    );
  }
}
