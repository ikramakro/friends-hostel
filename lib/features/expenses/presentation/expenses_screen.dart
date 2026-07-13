import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/month_selector.dart';
import 'expense_form_dialog.dart';

class ExpensesScreen extends ConsumerStatefulWidget {
  const ExpensesScreen({super.key});

  @override
  ConsumerState<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends ConsumerState<ExpensesScreen> {
  String _query = '';
  String? _category;
  bool _allMonths = false;

  Future<void> _delete(Expense e) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Expense',
      message: 'Delete "${e.category}" expense of ${Formatters.currency(e.amount)}?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(expenseRepositoryProvider).deleteExpense(e);
      if (mounted) AppInfo.success(context, 'Expense deleted.');
    } catch (err) {
      if (mounted) AppInfo.error(context, '$err');
    }
  }

  @override
  Widget build(BuildContext context) {
    final expensesAsync = ref.watch(expensesStreamProvider);
    final month = DateUtilsX.firstOfMonth(ref.watch(selectedMonthProvider));
    final next = DateUtilsX.firstOfNextMonth(month);
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final query = _query.toLowerCase();

    return AppPage(
      title: 'Expenses',
      subtitle: 'Track and categorize hostel expenses',
      actions: [
        if (!_allMonths) const MonthSelector(),
        fluent.FilledButton(
          onPressed: () => showExpenseFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add Expense'),
            ],
          ),
        ),
      ],
      child: expensesAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (all) {
          final categories = {for (final e in all) e.category}.toList()..sort();
          final filtered = all.where((e) {
            final inMonth = _allMonths ||
                (!e.date.isBefore(month) && e.date.isBefore(next));
            final matchesCategory = _category == null || e.category == _category;
            final matchesQuery = query.isEmpty ||
                e.category.toLowerCase().contains(query) ||
                (e.description ?? '').toLowerCase().contains(query) ||
                (e.paidBy ?? '').toLowerCase().contains(query);
            return inMonth && matchesCategory && matchesQuery;
          }).toList();
          final total = filtered.fold<double>(0, (s, e) => s + e.amount);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: fluent.TextBox(
                      placeholder: 'Search expenses…',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(fluent.FluentIcons.search, size: 14),
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  fluent.ComboBox<String?>(
                    value: _category,
                    placeholder: const Text('All categories'),
                    items: [
                      const fluent.ComboBoxItem(
                          value: null, child: Text('All categories')),
                      for (final c in categories)
                        fluent.ComboBoxItem(value: c, child: Text(c)),
                    ],
                    onChanged: (v) => setState(() => _category = v),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  fluent.ToggleButton(
                    checked: _allMonths,
                    onChanged: (v) => setState(() => _allMonths = v),
                    child: const Text('All months'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  border:
                      Border.all(color: AppColors.warning.withValues(alpha: 0.25)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_allMonths
                        ? 'Total (all months)'
                        : 'Total for ${Formatters.monthLong(month)}'),
                    Text(
                      Formatters.currency(total, symbol: symbol),
                      style: fluent.FluentTheme.of(context).typography.subtitle,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: filtered.isEmpty
                    ? AppEmptyState(
                        icon: fluent.FluentIcons.recurring_task,
                        title: 'No expenses found',
                        message: 'Add an expense or adjust the filters.',
                        action: fluent.FilledButton(
                          onPressed: () => showExpenseFormDialog(context, ref),
                          child: const Text('Add Expense'),
                        ),
                      )
                    : AppDataTable(
                        columns: const [
                          AppColumn('Date', flex: 2),
                          AppColumn('Category', flex: 2),
                          AppColumn('Description', flex: 3),
                          AppColumn('Method', flex: 2),
                          AppColumn('Amount', flex: 2, alignEnd: true),
                        ],
                        rowCount: filtered.length,
                        cellsBuilder: (i) {
                          final e = filtered[i];
                          return [
                            AppCell(Formatters.date(e.date)),
                            AppCell(e.category, bold: true),
                            AppCell(e.description ?? '-'),
                            AppCell(e.paymentMethod.label),
                            Align(
                              alignment: Alignment.centerRight,
                              child: AppCell(
                                  Formatters.currency(e.amount, symbol: symbol)),
                            ),
                          ];
                        },
                        rowActions: (i) {
                          final e = filtered[i];
                          return [
                            fluent.IconButton(
                              icon: const Icon(fluent.FluentIcons.edit, size: 14),
                              onPressed: () => showExpenseFormDialog(context, ref,
                                  existing: e),
                            ),
                            fluent.IconButton(
                              icon:
                                  const Icon(fluent.FluentIcons.delete, size: 14),
                              onPressed: () => _delete(e),
                            ),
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
