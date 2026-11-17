import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Definition of a single column in an [AppDataTable].
class AppColumn {
  const AppColumn(this.label, {this.flex = 2, this.alignEnd = false});
  final String label;
  final int flex;

  /// Right-aligns the header + cells (used for numeric / amount columns).
  final bool alignEnd;
}

/// A reusable header + scrollable-body table used by every list module.
///
/// The widget expects a bounded height (place it inside an [Expanded]); the
/// body scrolls independently of the sticky header. Cell widgets are supplied
/// per row via [cellsBuilder] and are matched to [columns] by index.
class AppDataTable extends StatelessWidget {
  const AppDataTable({
    super.key,
    required this.columns,
    required this.rowCount,
    required this.cellsBuilder,
    this.onRowTap,
    this.rowActions,
    this.rowActionsWidth = 200,
  });

  final List<AppColumn> columns;
  final int rowCount;

  /// Returns the cell widgets for [index], one per column (same order).
  final List<Widget> Function(int index) cellsBuilder;

  final void Function(int index)? onRowTap;

  /// Optional trailing action buttons rendered in a fixed-width column.
  final List<Widget> Function(int index)? rowActions;
  final double rowActionsWidth;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(
              children: [
                for (final c in columns)
                  Expanded(
                    flex: c.flex,
                    child: Align(
                      alignment:
                          c.alignEnd ? Alignment.centerRight : Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: c.alignEnd
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Text(
                          c.label,
                          maxLines: 1,
                          softWrap: false,
                          style: theme.typography.bodyStrong,
                        ),
                      ),
                    ),
                  ),
                if (rowActions != null) SizedBox(width: rowActionsWidth),
              ],
            ),
          ),
          const _Line(),
          Expanded(
            child: ListView.separated(
              itemCount: rowCount,
              separatorBuilder: (context, index) => const _Line(),
              itemBuilder: (context, index) {
                final cells = cellsBuilder(index);
                final row = Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  child: Row(
                    children: [
                      for (var i = 0; i < columns.length; i++)
                        Expanded(
                          flex: columns[i].flex,
                          child: Align(
                            alignment: columns[i].alignEnd
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: i < cells.length
                                ? cells[i]
                                : const SizedBox.shrink(),
                          ),
                        ),
                      if (rowActions != null)
                        SizedBox(
                          width: rowActionsWidth,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: rowActions!(index),
                          ),
                        ),
                    ],
                  ),
                );
                if (onRowTap == null) return row;
                return fluent.HoverButton(
                  onPressed: () => onRowTap!(index),
                  cursor: SystemMouseCursors.click,
                  builder: (context, states) => DecoratedBox(
                    decoration: BoxDecoration(
                      color: states.isHovered
                          ? AppColors.neutral.withValues(alpha: 0.08)
                          : const Color(0x00000000),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: row,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Convenience text cell that truncates cleanly.
class AppCell extends StatelessWidget {
  const AppCell(
    this.text, {
    super.key,
    this.muted = false,
    this.bold = false,
    this.color,
  });
  final String text;
  final bool muted;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final typography = fluent.FluentTheme.of(context).typography;
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        style: (bold ? typography.bodyStrong : typography.body)?.copyWith(
          color: color ?? (muted ? AppColors.neutral : null),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();
  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: AppColors.neutral.withValues(alpha: 0.12));
}
