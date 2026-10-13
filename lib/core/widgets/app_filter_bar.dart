import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Search box plus optional dropdowns, used on every module screen.
class AppFilterBar extends StatelessWidget {
  const AppFilterBar({
    super.key,
    required this.searchPlaceholder,
    required this.onSearchChanged,
    this.filters = const [],
  });

  final String searchPlaceholder;
  final ValueChanged<String> onSearchChanged;
  final List<Widget> filters;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        fluent.TextBox(
          placeholder: searchPlaceholder,
          prefix: const Padding(
            padding: EdgeInsets.only(left: 8),
            child: Icon(fluent.FluentIcons.search, size: 14),
          ),
          onChanged: onSearchChanged,
        ),
        if (filters.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final filter in filters)
                ConstrainedBox(
                  constraints:
                      const BoxConstraints(minWidth: 160, maxWidth: 240),
                  child: filter,
                ),
            ],
          ),
        ],
      ],
    );
  }
}
