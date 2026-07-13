import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Adds or edits a complaint / maintenance ticket.
Future<void> showComplaintFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Complaint? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _ComplaintFormDialog(existing: existing),
  );
}

class _ComplaintFormDialog extends ConsumerStatefulWidget {
  const _ComplaintFormDialog({this.existing});
  final Complaint? existing;

  @override
  ConsumerState<_ComplaintFormDialog> createState() =>
      _ComplaintFormDialogState();
}

class _ComplaintFormDialogState extends ConsumerState<_ComplaintFormDialog> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _assignedTo;
  late final TextEditingController _remarks;
  String? _roomNo;
  late ComplaintPriority _priority;
  late ComplaintStatus _status;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final c = widget.existing;
    _title = TextEditingController(text: c?.title ?? '');
    _description = TextEditingController(text: c?.description ?? '');
    _assignedTo = TextEditingController(text: c?.assignedTo ?? '');
    _remarks = TextEditingController(text: c?.remarks ?? '');
    _roomNo = c?.roomNo;
    _priority = c?.priority ?? ComplaintPriority.medium;
    _status = c?.status ?? ComplaintStatus.open;
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _assignedTo.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(complaintRepositoryProvider);
    try {
      if (_isEdit) {
        await repo.updateComplaint(
          widget.existing!,
          title: _title.text,
          description:
              _description.text.trim().isEmpty ? null : _description.text.trim(),
          roomNo: _roomNo,
          priority: _priority,
          status: _status,
          assignedTo:
              _assignedTo.text.trim().isEmpty ? null : _assignedTo.text.trim(),
          remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        );
      } else {
        await repo.addComplaint(
          title: _title.text,
          description:
              _description.text.trim().isEmpty ? null : _description.text.trim(),
          roomNo: _roomNo,
          priority: _priority,
          assignedTo:
              _assignedTo.text.trim().isEmpty ? null : _assignedTo.text.trim(),
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'Complaint updated.' : 'Complaint logged.');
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
    final rooms = ref.watch(roomsOccupancyStreamProvider).asData?.value ?? [];
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
      title: Text(_isEdit ? 'Edit Complaint' : 'Log Complaint'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Title',
              isRequired: true,
              child: fluent.TextBox(controller: _title),
            ),
            LabeledField(
              label: 'Description',
              child: fluent.TextBox(controller: _description, maxLines: 3),
            ),
            FormRow(
              left: LabeledField(
                label: 'Room',
                child: fluent.ComboBox<String?>(
                  isExpanded: true,
                  value: _roomNo,
                  placeholder: const Text('None'),
                  items: [
                    const fluent.ComboBoxItem(value: null, child: Text('None')),
                    for (final r in rooms)
                      fluent.ComboBoxItem(
                          value: r.room.roomNo,
                          child: Text('Room ${r.room.roomNo}')),
                  ],
                  onChanged: (v) => setState(() => _roomNo = v),
                ),
              ),
              right: LabeledField(
                label: 'Priority',
                child: fluent.ComboBox<ComplaintPriority>(
                  isExpanded: true,
                  value: _priority,
                  items: [
                    for (final p in ComplaintPriority.values)
                      fluent.ComboBoxItem(value: p, child: Text(p.label)),
                  ],
                  onChanged: (v) => setState(() => _priority = v ?? _priority),
                ),
              ),
            ),
            if (_isEdit)
              LabeledField(
                label: 'Status',
                child: fluent.ComboBox<ComplaintStatus>(
                  isExpanded: true,
                  value: _status,
                  items: [
                    for (final s in ComplaintStatus.values)
                      fluent.ComboBoxItem(value: s, child: Text(s.label)),
                  ],
                  onChanged: (v) => setState(() => _status = v ?? _status),
                ),
              ),
            LabeledField(
              label: 'Assigned To',
              child: fluent.TextBox(controller: _assignedTo),
            ),
            if (_isEdit)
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
          child: Text(_isEdit ? 'Save Changes' : 'Log Complaint'),
        ),
      ],
    );
  }
}
