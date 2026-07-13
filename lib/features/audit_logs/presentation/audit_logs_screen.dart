import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_page.dart';

class AuditLogsScreen extends ConsumerStatefulWidget {
  const AuditLogsScreen({super.key});

  @override
  ConsumerState<AuditLogsScreen> createState() => _AuditLogsScreenState();
}

class _AuditLogsScreenState extends ConsumerState<AuditLogsScreen> {
  String _query = '';
  String? _entityFilter;

  String _humanAction(String action) =>
      action.replaceAll('_', ' ').replaceFirstMapped(
          RegExp(r'^\w'), (m) => m.group(0)!.toUpperCase());

  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(auditLogStreamProvider);
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Audit Logs',
      subtitle: 'A read-only trail of important actions',
      child: logsAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (logs) {
          final entities = {for (final l in logs) l.entityType}.toList()..sort();
          final filtered = logs.where((l) {
            final matchesEntity =
                _entityFilter == null || l.entityType == _entityFilter;
            final matchesQuery = query.isEmpty ||
                l.action.toLowerCase().contains(query) ||
                l.entityType.toLowerCase().contains(query) ||
                (l.entityId ?? '').toLowerCase().contains(query) ||
                (l.newValue ?? '').toLowerCase().contains(query);
            return matchesEntity && matchesQuery;
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: fluent.TextBox(
                      placeholder: 'Search actions, entities or values…',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(fluent.FluentIcons.search, size: 14),
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  fluent.ComboBox<String?>(
                    value: _entityFilter,
                    placeholder: const Text('All entities'),
                    items: [
                      const fluent.ComboBoxItem(
                          value: null, child: Text('All entities')),
                      for (final e in entities)
                        fluent.ComboBoxItem(value: e, child: Text(e)),
                    ],
                    onChanged: (v) => setState(() => _entityFilter = v),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: filtered.isEmpty
                    ? const AppEmptyState(
                        icon: fluent.FluentIcons.history,
                        title: 'No audit entries',
                        message: 'Actions across the app will be recorded here.',
                      )
                    : AppDataTable(
                        columns: const [
                          AppColumn('When', flex: 3),
                          AppColumn('Action', flex: 3),
                          AppColumn('Entity', flex: 2),
                          AppColumn('Reference', flex: 2),
                          AppColumn('Value', flex: 3),
                        ],
                        rowCount: filtered.length,
                        cellsBuilder: (i) {
                          final l = filtered[i];
                          return [
                            AppCell(Formatters.dateTime(l.createdAt)),
                            AppCell(_humanAction(l.action), bold: true),
                            AppCell(l.entityType),
                            AppCell(l.entityId ?? '-'),
                            AppCell(l.newValue ?? l.oldValue ?? '-', muted: true),
                          ];
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
