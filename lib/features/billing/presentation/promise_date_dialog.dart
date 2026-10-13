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
import '../domain/fee_promise.dart';

/// Records or clears the date a student said they will pay.
Future<bool> showPromiseDateDialog(
  BuildContext context,
  WidgetRef ref,
  MonthlyBill bill,
) async {
  final saved = await fluent.showDialog<bool>(
    context: context,
    builder: (_) => _PromiseDateDialog(bill: bill),
  );
  return saved == true;
}

class _PromiseDateDialog extends ConsumerStatefulWidget {
  const _PromiseDateDialog({required this.bill});
  final MonthlyBill bill;

  @override
  ConsumerState<_PromiseDateDialog> createState() => _PromiseDateDialogState();
}

class _PromiseDateDialogState extends ConsumerState<_PromiseDateDialog> {
  late DateTime _date;
  late final TextEditingController _note;
  bool _saving = false;

  MonthlyBill get _bill => widget.bill;

  @override
  void initState() {
    super.initState();
    _date = FeePromise.dateOnly(_bill.promisedPayDate ?? DateTime.now());
    _note = TextEditingController(text: _bill.promisedNote ?? '');
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(billingRepositoryProvider).setPaymentPromise(
            _bill,
            date: _date,
            note: _note.text,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
      AppInfo.success(
        context,
        'Promise date set for ${Formatters.date(_date)}.',
      );
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _clear() async {
    setState(() => _saving = true);
    try {
      await ref.read(billingRepositoryProvider).clearPaymentPromise(_bill);
      if (!mounted) return;
      Navigator.of(context).pop(true);
      AppInfo.success(context, 'Promise date cleared.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final names = StudentNames.index(
      ref.watch(studentsStreamProvider).asData?.value ?? const [],
    );
    final name = StudentNames.resolve(
      names,
      _bill.studentId,
      _bill.studentNameSnapshot,
    );
    final hasPromise = _bill.promisedPayDate != null;
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 460),
      title: const Text('Promise date'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '$name still owes ${Formatters.currency(_bill.remaining)} '
            'for ${Formatters.monthLong(_bill.month)}.',
          ),
          const SizedBox(height: AppSpacing.md),
          LabeledField(
            label: 'Expected pay date',
            isRequired: true,
            child: fluent.DatePicker(
              selected: _date,
              onChanged: (d) => setState(() => _date = FeePromise.dateOnly(d)),
            ),
          ),
          LabeledField(
            label: 'Note (optional)',
            child: fluent.TextBox(
              controller: _note,
              maxLines: 2,
              placeholder: 'e.g. father sending after 10th',
            ),
          ),
        ],
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        if (hasPromise)
          fluent.Button(
            onPressed: _saving ? null : _clear,
            child: const Text('Clear date'),
          ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
