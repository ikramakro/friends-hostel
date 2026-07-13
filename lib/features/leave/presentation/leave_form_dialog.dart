import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Common leave / exit categories offered in the form.
const List<String> _leaveTypes = [
  'Short Leave',
  'Home Visit',
  'Medical',
  'Exit / Vacate',
  'Other',
];

/// Adds or edits a student leave / exit request.
Future<void> showLeaveFormDialog(
  BuildContext context,
  WidgetRef ref, {
  LeaveLog? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _LeaveFormDialog(existing: existing),
  );
}

class _LeaveFormDialog extends ConsumerStatefulWidget {
  const _LeaveFormDialog({this.existing});
  final LeaveLog? existing;

  @override
  ConsumerState<_LeaveFormDialog> createState() => _LeaveFormDialogState();
}

class _LeaveFormDialogState extends ConsumerState<_LeaveFormDialog> {
  late final TextEditingController _reason;
  late final TextEditingController _approvedBy;
  late final TextEditingController _remarks;
  String? _studentId;
  String? _leaveType;
  late DateTime _fromDate;
  late DateTime _toDate;
  late LeaveStatus _status;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final l = widget.existing;
    _reason = TextEditingController(text: l?.reason ?? '');
    _approvedBy = TextEditingController(text: l?.approvedBy ?? '');
    _remarks = TextEditingController(text: l?.remarks ?? '');
    _studentId = l?.studentId;
    _leaveType = l?.leaveType ?? _leaveTypes.first;
    _fromDate = l?.fromDate ?? DateTime.now();
    _toDate = l?.toDate ?? DateTime.now();
    _status = l?.status ?? LeaveStatus.pending;
  }

  @override
  void dispose() {
    _reason.dispose();
    _approvedBy.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(leaveRepositoryProvider);
    try {
      final reason = _reason.text.trim().isEmpty ? null : _reason.text.trim();
      final approvedBy =
          _approvedBy.text.trim().isEmpty ? null : _approvedBy.text.trim();
      final remarks =
          _remarks.text.trim().isEmpty ? null : _remarks.text.trim();
      if (_isEdit) {
        await repo.updateLeave(
          widget.existing!,
          studentId: _studentId ?? widget.existing!.studentId,
          leaveType: _leaveType,
          fromDate: _fromDate,
          toDate: _toDate,
          reason: reason,
          status: _status,
          approvedBy: approvedBy,
          remarks: remarks,
        );
      } else {
        await repo.addLeave(
          studentId: _studentId ?? '',
          leaveType: _leaveType,
          fromDate: _fromDate,
          toDate: _toDate,
          reason: reason,
          status: _status,
          approvedBy: approvedBy,
          remarks: remarks,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'Request updated.' : 'Request logged.');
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
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 540, maxHeight: 700),
      title: Text(_isEdit ? 'Edit Leave / Exit' : 'Log Leave / Exit'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Student',
              isRequired: true,
              child: fluent.ComboBox<String?>(
                isExpanded: true,
                value: _studentId,
                placeholder: const Text('Select a student'),
                items: [
                  for (final s in students)
                    fluent.ComboBoxItem(
                      value: s.studentId,
                      child: Text('${s.name} (${s.studentId})'),
                    ),
                ],
                onChanged: (v) => setState(() => _studentId = v),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Type',
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value: _leaveType,
                  items: [
                    for (final t in _leaveTypes)
                      fluent.ComboBoxItem(value: t, child: Text(t)),
                  ],
                  onChanged: (v) => setState(() => _leaveType = v),
                ),
              ),
              right: LabeledField(
                label: 'Status',
                child: fluent.ComboBox<LeaveStatus>(
                  isExpanded: true,
                  value: _status,
                  items: [
                    for (final s in LeaveStatus.values)
                      fluent.ComboBoxItem(value: s, child: Text(s.label)),
                  ],
                  onChanged: (v) => setState(() => _status = v ?? _status),
                ),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'From',
                child: fluent.DatePicker(
                  selected: _fromDate,
                  onChanged: (d) => setState(() => _fromDate = d),
                ),
              ),
              right: LabeledField(
                label: 'To',
                child: fluent.DatePicker(
                  selected: _toDate,
                  onChanged: (d) => setState(() => _toDate = d),
                ),
              ),
            ),
            LabeledField(
              label: 'Reason',
              child: fluent.TextBox(controller: _reason, maxLines: 2),
            ),
            FormRow(
              left: LabeledField(
                label: 'Approved By',
                child: fluent.TextBox(controller: _approvedBy),
              ),
              right: LabeledField(
                label: 'Remarks',
                child: fluent.TextBox(controller: _remarks),
              ),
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
          child: Text(_isEdit ? 'Save Changes' : 'Log Request'),
        ),
      ],
    );
  }
}
