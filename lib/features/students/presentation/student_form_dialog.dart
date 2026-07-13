import 'package:drift/drift.dart' as drift;
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Opens the add/edit student form. Pass [existing] to edit.
Future<void> showStudentFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Student? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _StudentFormDialog(existing: existing),
  );
}

class _StudentFormDialog extends ConsumerStatefulWidget {
  const _StudentFormDialog({this.existing});
  final Student? existing;

  @override
  ConsumerState<_StudentFormDialog> createState() => _StudentFormDialogState();
}

class _StudentFormDialogState extends ConsumerState<_StudentFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _fatherName;
  late final TextEditingController _cnic;
  late final TextEditingController _contact;
  late final TextEditingController _guardianContact;
  late final TextEditingController _address;
  late final TextEditingController _bedNo;
  late final TextEditingController _rent;
  late final TextEditingController _food;
  late final TextEditingController _deposit;
  late final TextEditingController _notes;

  String? _roomNo;
  DateTime? _joiningDate;
  StudentStatus _status = StudentStatus.active;
  DepositStatus _depositStatus = DepositStatus.pending;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final s = widget.existing;
    final settings = ref.read(settingsStreamProvider).asData?.value;
    _name = TextEditingController(text: s?.name ?? '');
    _fatherName = TextEditingController(text: s?.fatherName ?? '');
    _cnic = TextEditingController(text: s?.cnic ?? '');
    _contact = TextEditingController(text: s?.contact ?? '');
    _guardianContact = TextEditingController(text: s?.guardianContact ?? '');
    _address = TextEditingController(text: s?.address ?? '');
    _bedNo = TextEditingController(text: s?.bedNo ?? '');
    _rent = TextEditingController(
        text: (s?.monthlyRent ?? settings?.defaultRent ?? 0).toStringAsFixed(0));
    _food = TextEditingController(
        text: (s?.foodFee ?? settings?.defaultFoodFee ?? 0).toStringAsFixed(0));
    _deposit = TextEditingController(
        text: (s?.securityDeposit ?? 0).toStringAsFixed(0));
    _notes = TextEditingController(text: s?.notes ?? '');
    _roomNo = s?.roomNo;
    _joiningDate = s?.joiningDate;
    _status = s?.status ?? StudentStatus.active;
    _depositStatus = s?.securityDepositStatus ?? DepositStatus.pending;
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _fatherName,
      _cnic,
      _contact,
      _guardianContact,
      _address,
      _bedNo,
      _rent,
      _food,
      _deposit,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  double _num(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(studentRepositoryProvider);
    try {
      final studentId =
          widget.existing?.studentId ?? await repo.nextStudentId();
      final companion = StudentsCompanion(
        studentId: drift.Value(studentId),
        name: drift.Value(_name.text.trim()),
        fatherName: drift.Value(_fatherName.text.trim().nullIfEmpty),
        cnic: drift.Value(_cnic.text.trim().nullIfEmpty),
        contact: drift.Value(_contact.text.trim().nullIfEmpty),
        guardianContact:
            drift.Value(_guardianContact.text.trim().nullIfEmpty),
        address: drift.Value(_address.text.trim().nullIfEmpty),
        roomNo: drift.Value(_roomNo),
        bedNo: drift.Value(_bedNo.text.trim().nullIfEmpty),
        joiningDate: drift.Value(_joiningDate),
        status: drift.Value(_status),
        monthlyRent: drift.Value(_num(_rent)),
        foodFee: drift.Value(_num(_food)),
        securityDeposit: drift.Value(_num(_deposit)),
        securityDepositStatus: drift.Value(_depositStatus),
        notes: drift.Value(_notes.text.trim().nullIfEmpty),
        updatedAt: drift.Value(DateTime.now()),
      );
      if (_isEdit) {
        await repo.updateStudent(widget.existing!, companion);
      } else {
        await repo.createStudent(companion);
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context,
          _isEdit ? 'Student updated.' : 'Student "$studentId" added.');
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
      constraints: const BoxConstraints(maxWidth: 680, maxHeight: 720),
      title: Text(_isEdit ? 'Edit Student' : 'Add Student'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const FormSectionLabel('Personal Information'),
            LabeledField(
              label: 'Full Name',
              isRequired: true,
              child: fluent.TextBox(controller: _name),
            ),
            FormRow(
              left: LabeledField(
                label: 'Father Name',
                child: fluent.TextBox(controller: _fatherName),
              ),
              right: LabeledField(
                label: 'CNIC',
                child: fluent.TextBox(controller: _cnic),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Contact',
                child: fluent.TextBox(controller: _contact),
              ),
              right: LabeledField(
                label: 'Guardian Contact',
                child: fluent.TextBox(controller: _guardianContact),
              ),
            ),
            LabeledField(
              label: 'Address',
              child: fluent.TextBox(controller: _address),
            ),
            const FormSectionLabel('Room & Bed Assignment'),
            FormRow(
              left: LabeledField(
                label: 'Room',
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value: _roomNo,
                  placeholder: const Text('Select room'),
                  items: [
                    for (final r in rooms)
                      fluent.ComboBoxItem(
                        value: r.room.roomNo,
                        child: Text(
                            'Room ${r.room.roomNo} · ${r.availableBeds} free'),
                      ),
                  ],
                  onChanged: (v) => setState(() => _roomNo = v),
                ),
              ),
              right: LabeledField(
                label: 'Bed No',
                child: fluent.TextBox(controller: _bedNo),
              ),
            ),
            LabeledField(
              label: 'Joining Date',
              child: fluent.DatePicker(
                selected: _joiningDate,
                onChanged: (d) => setState(() => _joiningDate = d),
              ),
            ),
            const FormSectionLabel('Fees & Deposit'),
            FormRow(
              left: LabeledField(
                label: 'Monthly Rent',
                child: fluent.TextBox(
                    controller: _rent,
                    keyboardType: TextInputType.number),
              ),
              right: LabeledField(
                label: 'Food Fee',
                child: fluent.TextBox(
                    controller: _food,
                    keyboardType: TextInputType.number),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Security Deposit',
                child: fluent.TextBox(
                    controller: _deposit,
                    keyboardType: TextInputType.number),
              ),
              right: LabeledField(
                label: 'Deposit Status',
                child: fluent.ComboBox<DepositStatus>(
                  isExpanded: true,
                  value: _depositStatus,
                  items: [
                    for (final d in DepositStatus.values)
                      fluent.ComboBoxItem(value: d, child: Text(d.label)),
                  ],
                  onChanged: (v) =>
                      setState(() => _depositStatus = v ?? _depositStatus),
                ),
              ),
            ),
            const FormSectionLabel('Status & Notes'),
            LabeledField(
              label: 'Status',
              child: fluent.ComboBox<StudentStatus>(
                isExpanded: true,
                value: _status,
                items: [
                  for (final s in StudentStatus.values)
                    fluent.ComboBoxItem(value: s, child: Text(s.label)),
                ],
                onChanged: (v) => setState(() => _status = v ?? _status),
              ),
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
          child: _saving
              ? const SizedBox(
                  width: 16, height: 16, child: fluent.ProgressRing(strokeWidth: 2))
              : Text(_isEdit ? 'Save Changes' : 'Add Student'),
        ),
      ],
    );
  }
}

extension _NullIfEmpty on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}
