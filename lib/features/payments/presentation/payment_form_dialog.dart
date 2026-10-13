import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/services.dart';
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
import '../../../core/widgets/app_status_badge.dart';
import '../../auth/presentation/auth_controller.dart';

/// Records a payment against a student's monthly bill.
Future<void> showPaymentFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Student? student,
  String? studentId,
}) async {
  var resolved = student;
  if (resolved == null && studentId != null && studentId.trim().isNotEmpty) {
    resolved =
        await ref.read(studentRepositoryProvider).findByStudentId(studentId);
  }
  if (!context.mounted) return;
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _PaymentFormDialog(preselected: resolved),
  );
}

class _PaymentFormDialog extends ConsumerStatefulWidget {
  const _PaymentFormDialog({this.preselected});
  final Student? preselected;

  @override
  ConsumerState<_PaymentFormDialog> createState() => _PaymentFormDialogState();
}

class _PaymentFormDialogState extends ConsumerState<_PaymentFormDialog> {
  late final TextEditingController _search = TextEditingController();
  late final TextEditingController _amount = TextEditingController();
  late final TextEditingController _sNo = TextEditingController();
  late final TextEditingController _receivedBy = TextEditingController();
  late final TextEditingController _remarks = TextEditingController();

  Student? _student;
  late DateTime _month;
  PaymentMethod _method = PaymentMethod.cash;
  MonthlyBill? _bill;
  bool _loadingBill = false;
  bool _saving = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _student = widget.preselected;
    _month = DateUtilsX.firstOfMonth(ref.read(selectedMonthProvider));
    _receivedBy.text = ref.read(authControllerProvider)?.name ?? '';
    if (_student != null) _refreshBill();
    _suggestNextSNo();
  }

  Future<void> _suggestNextSNo() async {
    final next = await ref.read(paymentRepositoryProvider).nextSNo();
    if (!mounted || next == null || _sNo.text.trim().isNotEmpty) return;
    _sNo.text = next;
  }

  @override
  void dispose() {
    _search.dispose();
    _amount.dispose();
    _sNo.dispose();
    _receivedBy.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _refreshBill({bool fillAmount = true}) async {
    if (_student == null) return;
    setState(() => _loadingBill = true);
    final bill = await ref
        .read(billingRepositoryProvider)
        .findForStudentMonth(_student!.studentId, _month);
    if (!mounted) return;
    setState(() {
      _bill = bill;
      _loadingBill = false;
      if (fillAmount) {
        _amount.text =
            bill != null && bill.remaining > 0 ? bill.remaining.toStringAsFixed(0) : '';
      }
    });
  }

  void _selectStudent(Student student) {
    setState(() {
      _student = student;
      _query = '';
      _search.clear();
    });
    _refreshBill();
  }

  void _clearStudent() {
    setState(() {
      _student = null;
      _bill = null;
      _amount.clear();
    });
  }

  void _setAmount(double value) {
    _amount.text = value <= 0 ? '' : value.toStringAsFixed(0);
    setState(() {});
  }

  Future<void> _save({required bool addAnother}) async {
    if (_student == null) {
      AppInfo.error(context, 'Search and tap a student first.');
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
            sNo: _sNo.text.trim().isEmpty ? null : _sNo.text.trim(),
            remarks:
                _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
            allowWithoutBill: allowWithoutBill,
          );
      if (!mounted) return;
      AppInfo.success(context, 'Payment recorded for ${_student!.name}.');
      if (addAnother) {
        _remarks.clear();
        final current = int.tryParse(_sNo.text.trim());
        if (current != null) _sNo.text = '${current + 1}';
        _clearStudent();
      } else {
        Navigator.of(context).pop();
      }
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  List<Student> _matches(List<Student> students, Map<String, MonthlyBill> bills) {
    final q = _query.trim().toLowerCase();
    final active = students.where((s) => !s.status.isClosed).toList();
    Iterable<Student> pool = active;
    if (q.isEmpty) {
      pool = active.where((s) => (bills[s.studentId]?.remaining ?? 0) > 0);
    } else {
      pool = active.where((s) {
        return s.name.toLowerCase().contains(q) ||
            s.studentId.toLowerCase().contains(q) ||
            (s.roomNo ?? '').toLowerCase().contains(q) ||
            (s.bedNo ?? '').toLowerCase().contains(q) ||
            (s.contact ?? '').toLowerCase().contains(q) ||
            (s.fatherName ?? '').toLowerCase().contains(q);
      });
    }
    final list = pool.toList()
      ..sort((a, b) {
        final dueA = bills[a.studentId]?.remaining ?? 0;
        final dueB = bills[b.studentId]?.remaining ?? 0;
        final dueCmp = dueB.compareTo(dueA);
        if (dueCmp != 0) return dueCmp;
        return a.name.compareTo(b.name);
      });
    return list;
  }

  List<double> _quickAmounts(double remaining) {
    const presets = [5000.0, 10000.0, 15000.0, 20000.0];
    return [
      if (remaining > 0) remaining,
      ...presets.where((p) => p < remaining - 0.5),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final students = ref.watch(studentsStreamProvider).asData?.value ?? [];
    final monthKey = DateUtilsX.firstOfMonth(_month);
    final billsByStudent = <String, MonthlyBill>{
      for (final b in ref.watch(billingStreamProvider).asData?.value ?? [])
        if (DateUtilsX.firstOfMonth(b.month) == monthKey) b.studentId: b,
    };
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final matches = _student == null ? _matches(students, billsByStudent) : const <Student>[];

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 560, maxHeight: 720),
      title: const Text('Add Payment'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MonthStepper(
              month: _month,
              onPrevious: () {
                setState(() => _month = DateTime(_month.year, _month.month - 1));
                _refreshBill();
              },
              onNext: () {
                setState(() => _month = DateTime(_month.year, _month.month + 1));
                _refreshBill();
              },
            ),
            const SizedBox(height: AppSpacing.md),
            if (_student == null) ...[
              LabeledField(
                label: 'Student',
                isRequired: true,
                child: fluent.TextBox(
                  controller: _search,
                  autofocus: true,
                  placeholder: 'Type name, room, phone, or student ID…',
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Icon(fluent.FluentIcons.search, size: 14),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Text(
                _query.trim().isEmpty
                    ? 'Students who still owe this month — tap one to continue.'
                    : '${matches.length} match(es)',
                style: fluent.FluentTheme.of(context)
                    .typography
                    .caption
                    ?.copyWith(color: AppColors.neutral),
              ),
              const SizedBox(height: AppSpacing.sm),
              _StudentPickList(
                students: matches,
                bills: billsByStudent,
                symbol: symbol,
                searching: _query.trim().isNotEmpty,
                onSelect: _selectStudent,
              ),
            ] else ...[
              _SelectedStudentCard(
                student: _student!,
                bill: _bill,
                loading: _loadingBill,
                symbol: symbol,
                onChange: _clearStudent,
              ),
              const SizedBox(height: AppSpacing.md),
              FormRow(
                left: LabeledField(
                  label: 'Amount',
                  isRequired: true,
                  child: fluent.TextBox(
                    controller: _amount,
                    autofocus: true,
                    placeholder: '0',
                    prefix: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(symbol),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                  ),
                ),
                right: LabeledField(
                  label: 'S. No',
                  child: fluent.TextBox(
                    controller: _sNo,
                    placeholder: 'Paper book serial',
                  ),
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final value in _quickAmounts(_bill?.remaining ?? 0))
                    _QuickChip(
                      label: value == (_bill?.remaining ?? -1)
                          ? 'Full due'
                          : Formatters.number(value),
                      selected: _amount.text == value.toStringAsFixed(0),
                      onTap: () => _setAmount(value),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              LabeledField(
                label: 'Method',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final m in PaymentMethod.values)
                      _QuickChip(
                        label: m.label,
                        selected: _method == m,
                        onTap: () => setState(() => _method = m),
                      ),
                  ],
                ),
              ),
              fluent.Expander(
                header: const Text('Received by & remarks (optional)'),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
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
            ],
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        if (_student != null)
          fluent.Button(
            onPressed: _saving ? null : () => _save(addAnother: true),
            child: const Text('Record & another'),
          ),
        fluent.FilledButton(
          onPressed: _saving || _student == null
              ? null
              : () => _save(addAnother: false),
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: fluent.ProgressRing(strokeWidth: 2),
                )
              : const Text('Record Payment'),
        ),
      ],
    );
  }
}

class _MonthStepper extends StatelessWidget {
  const _MonthStepper({
    required this.month,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_left),
          onPressed: onPrevious,
        ),
        Expanded(
          child: Text(
            Formatters.monthLong(month),
            textAlign: TextAlign.center,
            style: fluent.FluentTheme.of(context).typography.bodyStrong,
          ),
        ),
        fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.chevron_right),
          onPressed: onNext,
        ),
      ],
    );
  }
}

class _StudentPickList extends StatelessWidget {
  const _StudentPickList({
    required this.students,
    required this.bills,
    required this.symbol,
    required this.searching,
    required this.onSelect,
  });

  final List<Student> students;
  final Map<String, MonthlyBill> bills;
  final String symbol;
  final bool searching;
  final ValueChanged<Student> onSelect;

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Text(
          searching
              ? 'No student matches that search.'
              : 'Nobody still owes this month. Type a name to pick anyone.',
          style: const TextStyle(color: AppColors.neutral),
        ),
      );
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 360),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: students.length,
        separatorBuilder: (_, _) => const SizedBox(height: 4),
        itemBuilder: (context, i) {
          final s = students[i];
          final bill = bills[s.studentId];
          final remaining = bill?.remaining ?? 0;
          return fluent.ListTile(
            leading: const Icon(fluent.FluentIcons.contact),
            title: Text(s.name),
            subtitle: Text(
              [
                if ((s.roomNo ?? '').isNotEmpty) 'Room ${s.roomNo}',
                if ((s.bedNo ?? '').isNotEmpty) 'Bed ${s.bedNo}',
                s.studentId,
              ].join(' · '),
            ),
            trailing: remaining > 0
                ? Text(
                    Formatters.currency(remaining, symbol: symbol),
                    style: const TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                : (bill == null
                    ? const Text('No bill', style: TextStyle(color: AppColors.neutral))
                    : AppStatusBadge.payment(bill.paymentStatus)),
            onPressed: () => onSelect(s),
          );
        },
      ),
    );
  }
}

class _SelectedStudentCard extends StatelessWidget {
  const _SelectedStudentCard({
    required this.student,
    required this.bill,
    required this.loading,
    required this.symbol,
    required this.onChange,
  });

  final Student student;
  final MonthlyBill? bill;
  final bool loading;
  final String symbol;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(fluent.FluentIcons.contact),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student.name, style: theme.typography.bodyStrong),
                    Text(
                      [
                        if ((student.roomNo ?? '').isNotEmpty)
                          'Room ${student.roomNo}',
                        if ((student.bedNo ?? '').isNotEmpty)
                          'Bed ${student.bedNo}',
                        student.studentId,
                      ].join(' · '),
                      style: theme.typography.caption
                          ?.copyWith(color: AppColors.neutral),
                    ),
                  ],
                ),
              ),
              fluent.Button(
                onPressed: onChange,
                child: const Text('Change'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (loading)
            const fluent.ProgressBar()
          else if (bill == null)
            const Text(
              'No bill for this month.',
              style: TextStyle(color: AppColors.warning),
            )
          else
            Row(
              children: [
                _amountCell(context, 'Total', bill!.totalBill, AppColors.brand),
                _amountCell(
                    context, 'Received', bill!.received, AppColors.success),
                _amountCell(
                    context, 'Remaining', bill!.remaining, AppColors.danger),
              ],
            ),
        ],
      ),
    );
  }

  Widget _amountCell(
    BuildContext context,
    String label,
    double value,
    Color color,
  ) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: fluent.FluentTheme.of(context)
                .typography
                .caption
                ?.copyWith(color: AppColors.neutral),
          ),
          Text(
            Formatters.currency(value, symbol: symbol),
            style: fluent.FluentTheme.of(context)
                .typography
                .bodyStrong
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({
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
      cursor: SystemMouseCursors.click,
      builder: (context, states) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brand.withValues(alpha: 0.14)
              : (states.isHovered
                  ? AppColors.neutral.withValues(alpha: 0.08)
                  : fluent.FluentTheme.of(context).cardColor),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppColors.brand
                : fluent.FluentTheme.of(context)
                    .resources
                    .dividerStrokeColorDefault,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.brand : null,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
