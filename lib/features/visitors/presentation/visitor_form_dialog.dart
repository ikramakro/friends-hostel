import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Records a new visitor check-in.
Future<void> showVisitorFormDialog(BuildContext context, WidgetRef ref) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => const _VisitorFormDialog(),
  );
}

class _VisitorFormDialog extends ConsumerStatefulWidget {
  const _VisitorFormDialog();

  @override
  ConsumerState<_VisitorFormDialog> createState() => _VisitorFormDialogState();
}

class _VisitorFormDialogState extends ConsumerState<_VisitorFormDialog> {
  final _name = TextEditingController();
  final _contact = TextEditingController();
  final _purpose = TextEditingController();
  final _notes = TextEditingController();
  String? _studentId;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _contact.dispose();
    _purpose.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(visitorRepositoryProvider).addVisitor(
            visitorName: _name.text,
            visitorContact: _contact.text.trim().isEmpty ? null : _contact.text.trim(),
            studentId: _studentId,
            purpose: _purpose.text.trim().isEmpty ? null : _purpose.text.trim(),
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, 'Visitor checked in.');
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
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 620),
      title: const Text('Check In Visitor'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Visitor Name',
              isRequired: true,
              child: fluent.TextBox(controller: _name),
            ),
            FormRow(
              left: LabeledField(
                label: 'Contact',
                child: fluent.TextBox(controller: _contact),
              ),
              right: LabeledField(
                label: 'Visiting Student',
                child: fluent.ComboBox<String?>(
                  isExpanded: true,
                  value: _studentId,
                  placeholder: const Text('None'),
                  items: [
                    const fluent.ComboBoxItem(value: null, child: Text('None')),
                    for (final s in students)
                      fluent.ComboBoxItem(
                        value: s.studentId,
                        child: Text('${s.name} (${s.studentId})'),
                      ),
                  ],
                  onChanged: (v) => setState(() => _studentId = v),
                ),
              ),
            ),
            LabeledField(
              label: 'Purpose',
              child: fluent.TextBox(controller: _purpose),
            ),
            LabeledField(
              label: 'Notes',
              child: fluent.TextBox(controller: _notes, maxLines: 2),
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
          child: const Text('Check In'),
        ),
      ],
    );
  }
}
