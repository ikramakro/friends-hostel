import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/month_selector.dart';
import '../../rooms/presentation/room_detail_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';
import '../domain/report_result.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  static const _filterColumns = <(String, String)>[
    ('room', 'All rooms'),
    ('section', 'All sections'),
    ('status', 'All statuses'),
    ('promise', 'All promises'),
    ('method', 'All methods'),
    ('category', 'All categories'),
    ('priority', 'All priorities'),
  ];

  ReportType _type = ReportType.monthlyIncome;
  ReportResult? _result;
  bool _loading = false;
  bool _exporting = false;
  Object? _lastKey;
  String _query = '';
  Map<String, String?> _equals = {};
  int _filterEpoch = 0;

  void _ensureLoaded(DateTime month) {
    final key = (_type, _type.isMonthly ? month : null);
    if (key == _lastKey) return;
    _lastKey = key;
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

  ReportResult? get _visible {
    final result = _result;
    if (result == null) return null;
    return result.filtered(query: _query, equals: _equals);
  }

  bool get _hasFilters =>
      _query.trim().isNotEmpty || _equals.values.any((v) => v != null);

  void _clearFilters() {
    setState(() {
      _query = '';
      _equals = {};
      _filterEpoch++;
    });
  }

  Future<void> _export(
    Future<String?> Function(ReportResult report) action,
    String label,
  ) async {
    final report = _visible;
    if (report == null || _exporting) return;
    setState(() => _exporting = true);
    try {
      final path = await action(report);
      if (!mounted) return;
      AppInfo.success(
        context,
        path == null ? '$label export cancelled.' : 'Saved $label to $path',
      );
    } catch (e) {
      if (mounted) AppInfo.error(context, 'Could not export $label: $e');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final month = ref.watch(selectedMonthProvider);
    _ensureLoaded(month);
    final exporter = ref.read(reportExporterProvider);
    final visible = _visible;
    final source = _result;

    return AppPage(
      title: 'Reports',
      subtitle: 'Filter, then export. PDF and Excel include every student, fee, and payment field',
      actions: [
        if (_type.isMonthly) const MonthSelector(),
        fluent.Button(
          onPressed: visible == null || _exporting
              ? null
              : () => _export(exporter.exportPdf, 'PDF'),
          child: _exporting
              ? const SizedBox(
                  width: 16, height: 16, child: fluent.ProgressRing(strokeWidth: 2))
              : const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(fluent.FluentIcons.pdf),
                  SizedBox(width: 6),
                  Text('PDF'),
                ]),
        ),
        fluent.Button(
          onPressed: visible == null || _exporting
              ? null
              : () => _export(exporter.exportExcel, 'Excel'),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(fluent.FluentIcons.excel_document),
            SizedBox(width: 6),
            Text('Excel'),
          ]),
        ),
        fluent.FilledButton(
          onPressed: visible == null || _exporting
              ? null
              : () => _export(exporter.exportImage, 'image'),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(fluent.FluentIcons.photo2),
            SizedBox(width: 6),
            Text('Long image'),
          ]),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppFilterBar(
            key: ValueKey('${_type.name}-$_filterEpoch'),
            searchPlaceholder:
                'Search by student, room, status, method, or any column…',
            onSearchChanged: (v) => setState(() => _query = v),
            filters: [
              for (final (column, allLabel) in _filterColumns)
                if (source?.columnIndex(column) != null)
                  _columnCombo(source!, column, allLabel),
              if (_hasFilters)
                fluent.Button(
                  onPressed: _clearFilters,
                  child: const Text('Clear filters'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: 220, child: _reportList()),
                const SizedBox(width: AppSpacing.lg),
                Expanded(child: _reportBody(visible)),
              ],
            ),
          ),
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
                    _query = '';
                    _equals = {};
                    _filterEpoch++;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _reportBody(ReportResult? r) {
    if (_loading || r == null) {
      return const AppLoading(message: 'Building report…');
    }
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
                  title: 'No matching rows',
                  message: 'Try a different search or clear the filters.',
                )
              : AppDataTable(
                  columns: [
                    for (var i = 0; i < r.columns.length; i++)
                      AppColumn(
                        r.columns[i],
                        flex: _nameColumn(r.columns[i]) ? 3 : 2,
                        alignEnd: _looksNumeric(r, i),
                      ),
                  ],
                  rowCount: r.rows.length,
                  onRowTap: _canOpenRow(r) ? (i) => _openRow(r, r.rows[i]) : null,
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

  static const _all = '__all__';

  Widget _columnCombo(ReportResult source, String column, String allLabel) {
    final values = source.distinctValues(column);
    final selected = _equals[column];
    final value = values.contains(selected) ? selected! : _all;
    return fluent.ComboBox<String>(
      isExpanded: true,
      value: value,
      items: [
        fluent.ComboBoxItem(value: _all, child: Text(allLabel)),
        for (final item in values)
          fluent.ComboBoxItem(value: item, child: Text(item)),
      ],
      onChanged: (v) => setState(() {
        _equals = {
          ..._equals,
          column: (v == null || v == _all) ? null : v,
        };
      }),
    );
  }

  bool _canOpenRow(ReportResult r) =>
      r.columnIndex('Student ID') != null || r.columnIndex('Room') != null;

  Future<void> _openRow(ReportResult r, List<String> row) async {
    final studentCol = r.columnIndex('Student ID');
    if (studentCol != null && studentCol < row.length) {
      final id = row[studentCol].trim();
      if (id.isNotEmpty && id != '-') {
        await showStudentProfileById(context, ref, id);
        return;
      }
    }
    final roomCol = r.columnIndex('Room');
    if (roomCol != null && roomCol < row.length) {
      final roomNo = row[roomCol].trim();
      if (roomNo.isNotEmpty && roomNo != '-') {
        await showRoomDetailByRoomNo(context, ref, roomNo);
      }
    }
  }

  bool _nameColumn(String header) {
    final h = header.trim().toLowerCase();
    return h == 'name' || h == 'student' || h == 'title';
  }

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
