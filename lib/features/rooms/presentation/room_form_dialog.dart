import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Adds or edits a room.
Future<void> showRoomFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Room? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _RoomFormDialog(existing: existing),
  );
}

class _RoomFormDialog extends ConsumerStatefulWidget {
  const _RoomFormDialog({this.existing});
  final Room? existing;

  @override
  ConsumerState<_RoomFormDialog> createState() => _RoomFormDialogState();
}

class _RoomFormDialogState extends ConsumerState<_RoomFormDialog> {
  late final TextEditingController _roomNo;
  late final TextEditingController _floorSection;
  late final TextEditingController _totalBeds;
  late final TextEditingController _notes;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final r = widget.existing;
    final settings = ref.read(settingsStreamProvider).asData?.value;
    _roomNo = TextEditingController(text: r?.roomNo ?? '');
    _floorSection = TextEditingController(text: r?.floorSection ?? '');
    _totalBeds = TextEditingController(
        text:
            '${r?.totalBeds ?? settings?.defaultBedsPerRoom ?? 4}');
    _notes = TextEditingController(text: r?.notes ?? '');
  }

  @override
  void dispose() {
    _roomNo.dispose();
    _floorSection.dispose();
    _totalBeds.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(roomRepositoryProvider);
    final beds = int.tryParse(_totalBeds.text.trim()) ?? 0;
    final section =
        _floorSection.text.trim().isEmpty ? null : _floorSection.text.trim();
    final notes = _notes.text.trim().isEmpty ? null : _notes.text.trim();
    try {
      if (_isEdit) {
        await repo.updateRoom(
          widget.existing!,
          roomNo: _roomNo.text,
          floorSection: section,
          totalBeds: beds,
          notes: notes,
        );
      } else {
        await repo.addRoom(
          roomNo: _roomNo.text,
          floorSection: section,
          totalBeds: beds,
          notes: notes,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'Room updated.' : 'Room added.');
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
      constraints: const BoxConstraints(maxWidth: 480, maxHeight: 520),
      title: Text(_isEdit ? 'Edit Room' : 'Add Room'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormRow(
              left: LabeledField(
                label: 'Room No',
                isRequired: true,
                child: fluent.TextBox(controller: _roomNo),
              ),
              right: LabeledField(
                label: 'Total Beds',
                isRequired: true,
                child: fluent.TextBox(
                  controller: _totalBeds,
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            LabeledField(
              label: 'Floor / Section',
              child: fluent.TextBox(controller: _floorSection),
            ),
            LabeledField(
              label: 'Notes',
              child: fluent.TextBox(controller: _notes, maxLines: 3),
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
          child: Text(_isEdit ? 'Save Changes' : 'Add Room'),
        ),
      ],
    );
  }
}
