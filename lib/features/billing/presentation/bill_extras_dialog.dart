import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Edits a bill's discretionary parts (others, discount, remarks). Totals and
/// status are recomputed in the repository.
Future<void> showBillExtrasDialog(
  BuildContext context,
  WidgetRef ref,
  MonthlyBill bill,
) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _BillExtrasDialog(bill: bill),
  );
}

class _BillExtrasDialog extends ConsumerStatefulWidget {
  const _BillExtrasDialog({required this.bill});
  final MonthlyBill bill;

  @override
  ConsumerState<_BillExtrasDialog> createState() => _BillExtrasDialogState();
}

class _BillExtrasDialogState extends ConsumerState<_BillExtrasDialog> {
  late final TextEditingController _others =
      TextEditingController(text: widget.bill.others.toStringAsFixed(0));
  late final TextEditingController _discount =
      TextEditingController(text: widget.bill.discount.toStringAsFixed(0));
  late final TextEditingController _remarks =
      TextEditingController(text: widget.bill.remarks ?? '');
  bool _saving = false;

  @override
  void dispose() {
    _others.dispose();
    _discount.dispose();
    _remarks.dispose();
    super.dispose();
  }

  double _num(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(billingRepositoryProvider).updateBillExtras(
            widget.bill,
            others: _num(_others),
            discount: _num(_discount),
            remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, 'Bill updated.');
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
    final b = widget.bill;
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 460),
      title: Text(
        'Edit Bill · ${StudentNames.resolve(
          StudentNames.index(
            ref.watch(studentsStreamProvider).asData?.value ?? const [],
          ),
          b.studentId,
          b.studentNameSnapshot,
        )}',
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${Formatters.monthLong(b.month)} · Rent ${Formatters.currency(b.rent)} · Food ${Formatters.currency(b.food)}',
          ),
          const SizedBox(height: AppSpacing.md),
          FormRow(
            left: LabeledField(
              label: 'Others',
              child: fluent.TextBox(
                  controller: _others, keyboardType: TextInputType.number),
            ),
            right: LabeledField(
              label: 'Discount',
              child: fluent.TextBox(
                  controller: _discount, keyboardType: TextInputType.number),
            ),
          ),
          LabeledField(
            label: 'Remarks',
            child: fluent.TextBox(controller: _remarks, maxLines: 2),
          ),
        ],
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
