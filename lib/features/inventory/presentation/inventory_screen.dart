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
import 'inventory_form_dialog.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  String _query = '';

  Future<void> _delete(InventoryItem it) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Item',
      message: 'Delete "${it.itemName}" from inventory?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(inventoryRepositoryProvider).deleteItem(it);
      if (mounted) AppInfo.success(context, 'Item deleted.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(inventoryStreamProvider);
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Inventory & Assets',
      subtitle: 'Track hostel furniture, electronics and supplies',
      actions: [
        fluent.FilledButton(
          onPressed: () => showInventoryFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add Item'),
            ],
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          fluent.TextBox(
            placeholder: 'Search by name, category or room…',
            prefix: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(fluent.FluentIcons.search, size: 14),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: itemsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (items) {
                final filtered = items.where((it) {
                  return query.isEmpty ||
                      it.itemName.toLowerCase().contains(query) ||
                      it.category.toLowerCase().contains(query) ||
                      (it.assignedRoomNo ?? '').toLowerCase().contains(query);
                }).toList();
                if (filtered.isEmpty) {
                  return AppEmptyState(
                    icon: fluent.FluentIcons.stack,
                    title: 'No inventory items',
                    message: 'Add furniture, electronics or supplies to track.',
                    action: fluent.FilledButton(
                      onPressed: () => showInventoryFormDialog(context, ref),
                      child: const Text('Add Item'),
                    ),
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('Item ID', flex: 2),
                    AppColumn('Name', flex: 3),
                    AppColumn('Category', flex: 2),
                    AppColumn('Qty', flex: 1, alignEnd: true),
                    AppColumn('Condition', flex: 2),
                    AppColumn('Room', flex: 1),
                    AppColumn('Value', flex: 2, alignEnd: true),
                  ],
                  rowCount: filtered.length,
                  onRowTap: (i) =>
                      showInventoryFormDialog(context, ref, existing: filtered[i]),
                  cellsBuilder: (i) {
                    final it = filtered[i];
                    return [
                      AppCell(it.itemId, bold: true),
                      AppCell(it.itemName),
                      AppCell(it.category),
                      Align(
                          alignment: Alignment.centerRight,
                          child: AppCell('${it.quantity}')),
                      AppCell(it.condition.label),
                      AppCell(it.assignedRoomNo ?? '-'),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(it.purchasePrice == null
                            ? '-'
                            : Formatters.currency(it.purchasePrice,
                                symbol: symbol)),
                      ),
                    ];
                  },
                  rowActions: (i) {
                    final it = filtered[i];
                    return [
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.edit, size: 14),
                        onPressed: () => showInventoryFormDialog(context, ref,
                            existing: it),
                      ),
                      fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.delete, size: 14),
                        onPressed: () => _delete(it),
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
