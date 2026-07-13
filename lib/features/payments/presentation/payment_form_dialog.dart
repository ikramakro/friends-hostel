import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Records a payment against a student's monthly bill.
Future<void> showPaymentFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Student? student,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _PaymentFormDialog(preselected: student),
  );
}

class _PaymentFormDialog extends ConsumerStatefulWidget {
  const _PaymentFormDialog({this.preselected});
  final Student? preselected;

  @override
  ConsumerState<_PaymentFormDialog> createState() => _PaymentFormDialogState();
}

class _PaymentFormDialogState extends ConsumerState<_PaymentFormDialog> {
  late final TextEditingController _amount = TextEditingController();
  late final TextEditingController _receivedBy = TextEditingController();
  late final TextEditingController _remarks = TextEditingController();

  Student? _student;
  late DateTime _month;
  PaymentMethod _method = PaymentMethod.cash;
  MonthlyBill? _bill;
  bool _loadingBill = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _student = widget.preselected;
    _month = ref.read(selectedMonthProvider);
    if (_student != null) _refreshBill();
  }

  @override
  void dispose() {
    _amount.dispose();
    _receivedBy.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _refreshBill() async {
    if (_student == null) return;
    setState(() => _loadingBill = true);
    final bill = await ref
        .read(billingRepositoryProvider)
        .findForStudentMonth(_student!.studentId, _month);
    if (!mounted) return;
    setState(() {
      _bill = bill;
      _loadingBill = false;
      if (bill != null && _amount.text.isEmpty) {
        _amount.text = bill.remaining.toStringAsFixed(0);
      }
    });
  }

  Future<void> _save() async {
    if (_student == null) {
      AppInfo.error(context, 'Please select a student.');
      return;
    }
    final amount = double.tryParse(_amount.text.trim()) ?? 0;
    if (amount <= 0) {
      AppInfo.error(context, 'Enter an amount greater than zero.');
      return;
    }
    var allowWithoutBill = false;
    if (_bill == null) {
      allowWithoutBill = await showConfirmDialog(
        context,
        title: 'No bill for this month',
        message:
            'There is no bill for ${_student!.name} in ${Formatters.monthLong(_month)}. Record the payment anyway?',
        confirmLabel: 'Record Payment',
      );
      if (!allowWithoutBill) return;
    }

    setState(() => _saving = true);
    try {
      await ref.read(paymentRepositoryProvider).addPayment(
            student: _student!,
            month: _month,
            amount: amount,
            paymentMethod: _method,
            receivedBy: _receivedBy.text.trim().isEmpty
                ? null
                : _receivedBy.text.trim(),
            remarks:
                _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
            allowWithoutBill: allowWithoutBill,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, 'Payment recorded for ${_student!.name}.');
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
    final students = ref.watch(studentsStreamProvider).asData?.value ?? [];
    final active = students
        .where((s) => s.status != StudentStatus.left)
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
      title: const Text('Add Payment'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Student',
              isRequired: true,
              child: fluent.ComboBox<Student>(
                isExpanded: true,
                value: _student,
                placeholder: const Text('Select student'),
                items: [
                  for (final s in active)
                    fluent.ComboBoxItem(
                      value: s,
                      child: Text('${s.name} · ${s.studentId}'),
                    ),
                ],
                onChanged: (v) {
                  setState(() => _student = v);
                  _refreshBill();
                },
              ),
            ),
            LabeledField(
              label: 'Billing Month',
              child: fluent.DatePicker(
                selected: _month,
                onChanged: (d) {
                  setState(() => _month = d);
                  _refreshBill();
                },
              ),
            ),
            _BillSummary(bill: _bill, loading: _loadingBill, symbol: symbol),
            const SizedBox(height: AppSpacing.md),
            FormRow(
              left: LabeledField(
                label: 'Amount',
                isRequired: true,
                child: fluent.TextBox(
                    controller: _amount, keyboardType: TextInputType.number),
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
              label: 'Received By',
              child: fluent.TextBox(controller: _receivedBy),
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
          child: _saving
              ? const SizedBox(
                  width: 16, height: 16, child: fluent.ProgressRing(strokeWidth: 2))
              : const Text('Record Payment'),
        ),
      ],
    );
  }
}

class _BillSummary extends StatelessWidget {
  const _BillSummary({
    required this.bill,
    required this.loading,
    required this.symbol,
  });
  final MonthlyBill? bill;
  final bool loading;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: fluent.ProgressBar(),
      );
    }
    final theme = fluent.FluentTheme.of(context);
    if (bill == null) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.warning.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppSpacing.radius),
        ),
        child: Text('No bill found for this month.',
            style: theme.typography.caption),
      );
    }
    Widget cell(String label, double value, Color color) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: theme.typography.caption
                      ?.copyWith(color: AppColors.neutral)),
              Text(Formatters.currency(value, symbol: symbol),
                  style: theme.typography.bodyStrong?.copyWith(color: color)),
            ],
          ),
        );
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      child: Row(
        children: [
          cell('Total', bill!.totalBill, AppColors.brand),
          cell('Received', bill!.received, AppColors.success),
          cell('Remaining', bill!.remaining, AppColors.danger),
        ],
      ),
    );
  }
}
