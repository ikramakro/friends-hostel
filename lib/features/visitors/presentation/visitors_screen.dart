import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import 'visitor_form_dialog.dart';

class VisitorsScreen extends ConsumerStatefulWidget {
  const VisitorsScreen({super.key});

  @override
  ConsumerState<VisitorsScreen> createState() => _VisitorsScreenState();
}

class _VisitorsScreenState extends ConsumerState<VisitorsScreen> {
  String _query = '';

  Future<void> _checkOut(VisitorLog v) async {
    try {
      await ref.read(visitorRepositoryProvider).checkOut(v);
      if (mounted) AppInfo.success(context, '${v.visitorName} checked out.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  Future<void> _delete(VisitorLog v) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Visitor Entry',
      message: 'Delete the visitor entry for "${v.visitorName}"?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(visitorRepositoryProvider).deleteVisitor(v);
      if (mounted) AppInfo.success(context, 'Visitor entry deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final visitorsAsync = ref.watch(visitorsStreamProvider);

    return AppPage(
      title: 'Visitor Log',
      subtitle: 'Track who visits the hostel and when',
      actions: [
        fluent.FilledButton(
          onPressed: () => showVisitorFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Check In Visitor'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 320,
            child: fluent.TextBox(
              placeholder: 'Search by name, contact or purpose',
              prefix: const Padding(
                padding: EdgeInsets.only(left: AppSpacing.sm),
                child: Icon(fluent.FluentIcons.search, size: 14),
              ),
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: visitorsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (visitors) {
                final filtered = _query.isEmpty
                    ? visitors
                    : visitors.where((v) {
                        final hay = [
                          v.visitorName,
                          v.visitorContact ?? '',
                          v.purpose ?? '',
                          v.studentId ?? '',
                        ].join(' ').toLowerCase();
                        return hay.contains(_query);
                      }).toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.contact_card_settings,
                    title: 'No visitors logged',
                    message: 'Check in a visitor to start the log.',
                    action: fluent.FilledButton(
                      onPressed: () => showVisitorFormDialog(context, ref),
                      child: const Text('Check In Visitor'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Visitor', flex: 3),
                    AppColumn('Contact', flex: 2),
                    AppColumn('Student', flex: 2),
                    AppColumn('Purpose', flex: 3),
                    AppColumn('Check-in', flex: 3),
                    AppColumn('Status', flex: 2),
                  ],
                  rowCount: filtered.length,
                  cellsBuilder: (i) {
                    final v = filtered[i];
                    final checkedOut = v.checkOutTime != null;
                    return [
                      AppCell(v.visitorName, bold: true),
                      AppCell(v.visitorContact ?? '-'),
                      AppCell(v.studentId ?? '-'),
                      AppCell(v.purpose ?? '-'),
                      AppCell(Formatters.dateTime(v.checkInTime)),
                      AppStatusBadge(
                        label: checkedOut ? 'Checked Out' : 'In Hostel',
                        color:
                            checkedOut ? AppColors.neutral : AppColors.success,
                      ),
                    ];
                  },
                  rowActions: (i) {
                    final v = filtered[i];
                    return [
                      if (v.checkOutTime == null)
                        fluent.IconButton(
                          icon: const Icon(fluent.FluentIcons.sign_out,
                              size: 14),
                          onPressed: () => _checkOut(v),
                        ),
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.delete, size: 14),
                        onPressed: () => _delete(v),
                      ),
                    ];
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
