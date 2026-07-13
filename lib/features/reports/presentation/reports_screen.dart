import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/month_selector.dart';
import '../domain/report_result.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  ReportType _type = ReportType.monthlyIncome;
  ReportResult? _result;
  bool _loading = false;
  Object? _lastKey;

  void _ensureLoaded(DateTime month) {
    final key = (_type, _type.isMonthly ? month : null);
    if (key == _lastKey) return;
    _lastKey = key;
    // Defer so we never call setState synchronously during build.
    Future(() async {
      if (!mounted) return;
      setState(() => _loading = true);
      final result =
          await ref.read(reportsRepositoryProvider).build(_type, month);
      if (!mounted) return;
      setState(() {
        _result = result;
        _loading = false;
      });
    });
  }

  Future<void> _exportCsv() async {
    if (_result == null) return;
    final path = await ref.read(reportExporterProvider).exportCsv(_result!);
    if (mounted) {
      AppInfo.success(
          context, path == null ? 'Export cancelled.' : 'Saved to $path');
    }
  }

  @override
  Widget build(BuildContext context) {
    final month = ref.watch(selectedMonthProvider);
    // Recompute whenever the type or (for monthly reports) month changes.
    _ensureLoaded(month);
    final exporter = ref.read(reportExporterProvider);

    return AppPage(
      title: 'Reports',
      subtitle: 'Financial and operational reports',
      actions: [
        if (_type.isMonthly) const MonthSelector(),
        fluent.Button(
          onPressed: _result == null ? null : _exportCsv,
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(fluent.FluentIcons.excel_document),
            SizedBox(width: 6),
            Text('CSV'),
          ]),
        ),
        fluent.Button(
          onPressed:
              _result == null ? null : () => exporter.sharePdf(_result!),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(fluent.FluentIcons.pdf),
            SizedBox(width: 6),
            Text('PDF'),
          ]),
        ),
        fluent.FilledButton(
          onPressed:
              _result == null ? null : () => exporter.printPdf(_result!),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(fluent.FluentIcons.print),
            SizedBox(width: 6),
            Text('Print'),
          ]),
        ),
      ],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: 220, child: _reportList()),
          const SizedBox(width: AppSpacing.lg),
          Expanded(child: _reportBody()),
        ],
      ),
    );
  }

  Widget _reportList() {
    final theme = fluent.FluentTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: SingleChildScrollView(
        child: Column(
          children: [
            for (final t in ReportType.values)
              _ReportTile(
                label: t.label,
                selected: t == _type,
                onTap: () {
                  setState(() {
                    _type = t;
                    _result = null;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _reportBody() {
    if (_loading || _result == null) return const AppLoading();
    final r = _result!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.title,
                        style: fluent.FluentTheme.of(context)
                            .typography
                            .subtitle),
                    Text(r.subtitle,
                        style: const TextStyle(color: AppColors.neutral)),
                  ],
                ),
              ),
              for (final s in r.summary)
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(s.$1,
                          style: fluent.FluentTheme.of(context)
                              .typography
                              .caption
                              ?.copyWith(color: AppColors.neutral)),
                      Text(s.$2,
                          style: fluent.FluentTheme.of(context)
                              .typography
                              .bodyStrong),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: r.isEmpty
              ? const AppEmptyState(
                  icon: fluent.FluentIcons.report_document,
                  title: 'No data',
                  message: 'There is nothing to report for this selection.',
                )
              : AppDataTable(
                  columns: [
                    for (var i = 0; i < r.columns.length; i++)
                      AppColumn(r.columns[i],
                          flex: i == 1 ? 3 : 2,
                          alignEnd: _looksNumeric(r, i)),
                  ],
                  rowCount: r.rows.length,
                  cellsBuilder: (row) => [
                    for (var c = 0; c < r.columns.length; c++)
                      Align(
                        alignment: _looksNumeric(r, c)
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: AppCell(
                          c < r.rows[row].length ? r.rows[row][c] : '',
                          bold: c == 0,
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  /// Right-aligns columns whose header suggests a numeric/amount value.
  bool _looksNumeric(ReportResult r, int col) {
    final h = r.columns[col].toLowerCase();
    return h.contains('amount') ||
        h.contains('total') ||
        h.contains('received') ||
        h.contains('remaining') ||
        h.contains('outstanding') ||
        h.contains('billed') ||
        h.contains('deposit') ||
        h.contains('beds') ||
        h.contains('occupied') ||
        h.contains('available') ||
        h.contains('count');
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return fluent.HoverButton(
      onPressed: onTap,
      builder: (context, states) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 1),
          padding:
              const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.brand.withValues(alpha: 0.12)
                : (states.isHovered
                    ? AppColors.neutral.withValues(alpha: 0.08)
                    : null),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.brand : null,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        );
      },
    );
  }
}
