import 'package:drift/drift.dart' as drift;
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Adds or edits an expense record.
Future<void> showExpenseFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Expense? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _ExpenseFormDialog(existing: existing),
  );
}

class _ExpenseFormDialog extends ConsumerStatefulWidget {
  const _ExpenseFormDialog({this.existing});
  final Expense? existing;

  @override
  ConsumerState<_ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends ConsumerState<_ExpenseFormDialog> {
  late final TextEditingController _amount;
  late final TextEditingController _description;
  late final TextEditingController _paidBy;
  late final TextEditingController _remarks;
  late String _category;
  late DateTime _date;
  late PaymentMethod _method;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _amount = TextEditingController(
        text: (e?.amount ?? 0) == 0 ? '' : e!.amount.toStringAsFixed(0));
    _description = TextEditingController(text: e?.description ?? '');
    _paidBy = TextEditingController(text: e?.paidBy ?? '');
    _remarks = TextEditingController(text: e?.remarks ?? '');
    _category = e?.category ?? AppConstants.defaultExpenseCategories.first;
    _date = e?.date ?? DateTime.now();
    _method = e?.paymentMethod ?? PaymentMethod.cash;
  }

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    _paidBy.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final amount = double.tryParse(_amount.text.trim()) ?? 0;
    setState(() => _saving = true);
    final repo = ref.read(expenseRepositoryProvider);
    try {
      if (_isEdit) {
        await repo.updateExpense(
          widget.existing!,
          ExpensesCompanion(
            expenseId: drift.Value(widget.existing!.expenseId),
            category: drift.Value(_category),
            amount: drift.Value(amount),
            date: drift.Value(_date),
            description: drift.Value(
                _description.text.trim().isEmpty ? null : _description.text.trim()),
            paidBy: drift.Value(
                _paidBy.text.trim().isEmpty ? null : _paidBy.text.trim()),
            paymentMethod: drift.Value(_method),
            remarks: drift.Value(
                _remarks.text.trim().isEmpty ? null : _remarks.text.trim()),
            updatedAt: drift.Value(DateTime.now()),
          ),
        );
      } else {
        if (amount <= 0) {
          throw const ValidationException('Enter an amount greater than zero.');
        }
        await repo.addExpense(
          category: _category,
          amount: amount,
          date: _date,
          description:
              _description.text.trim().isEmpty ? null : _description.text.trim(),
          paidBy: _paidBy.text.trim().isEmpty ? null : _paidBy.text.trim(),
          method: _method,
          remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'Expense updated.' : 'Expense added.');
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 620),
      title: Text(_isEdit ? 'Edit Expense' : 'Add Expense'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormRow(
              left: LabeledField(
                label: 'Category',
                isRequired: true,
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value: _category,
                  items: [
                    for (final c in AppConstants.defaultExpenseCategories)
                      fluent.ComboBoxItem(value: c, child: Text(c)),
                  ],
                  onChanged: (v) => setState(() => _category = v ?? _category),
                ),
              ),
              right: LabeledField(
                label: 'Amount',
                isRequired: true,
                child: fluent.TextBox(
                    controller: _amount, keyboardType: TextInputType.number),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Date',
                child: fluent.DatePicker(
                  selected: _date,
                  onChanged: (d) => setState(() => _date = d),
                ),
              ),
              right: LabeledField(
                label: 'Method',
                child: fluent.ComboBox<PaymentMethod>(
                  isExpanded: true,
                  value: _method,
                  items: [
                    for (final m in PaymentMethod.values)
                      fluent.ComboBoxItem(value: m, child: Text(m.label)),
                  ],
                  onChanged: (v) => setState(() => _method = v ?? _method),
                ),
              ),
            ),
            LabeledField(
              label: 'Description',
              child: fluent.TextBox(controller: _description),
            ),
            LabeledField(
              label: 'Paid By',
              child: fluent.TextBox(controller: _paidBy),
            ),
            LabeledField(
              label: 'Remarks',
              child: fluent.TextBox(controller: _remarks, maxLines: 2),
            ),
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_isEdit ? 'Save Changes' : 'Add Expense'),
        ),
      ],
    );
  }
}
