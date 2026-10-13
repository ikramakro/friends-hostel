import 'package:drift/drift.dart' as drift;
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/billing_calculator.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../rooms/domain/room_occupancy.dart';

/// Opens the add/edit student form. Pass [existing] to edit.
/// [roomNo] / [bedNo] pre-fill assignment when adding from a room.
Future<void> showStudentFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Student? existing,
  String? roomNo,
  String? bedNo,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _StudentFormDialog(
      existing: existing,
      initialRoomNo: roomNo,
      initialBedNo: bedNo,
    ),
  );
}

class _StudentFormDialog extends ConsumerStatefulWidget {
  const _StudentFormDialog({
    this.existing,
    this.initialRoomNo,
    this.initialBedNo,
  });
  final Student? existing;
  final String? initialRoomNo;
  final String? initialBedNo;

  @override
  ConsumerState<_StudentFormDialog> createState() => _StudentFormDialogState();
}

class _StudentFormDialogState extends ConsumerState<_StudentFormDialog> {
  static const _none = '__none__';

  late final TextEditingController _name;
  late final TextEditingController _fatherName;
  late final TextEditingController _cnic;
  late final TextEditingController _contact;
  late final TextEditingController _guardianContact;
  late final TextEditingController _address;
  late final TextEditingController _presentAddress;
  late final TextEditingController _institution;
  late final TextEditingController _nationality;
  late final TextEditingController _rent;
  late final TextEditingController _food;
  late final TextEditingController _deposit;
  late final TextEditingController _others;
  late final TextEditingController _discount;
  late final TextEditingController _received;
  late final TextEditingController _notes;

  String _roomNo = _none;
  String _bedNo = _none;
  String? _educationType;
  String? _semester;
  DateTime? _joiningDate;
  StudentStatus _status = StudentStatus.active;
  DepositStatus _depositStatus = DepositStatus.pending;
  PaymentMethod _payMethod = PaymentMethod.cash;
  bool _generateBill = true;
  bool _hasBill = false;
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
    _presentAddress = TextEditingController(text: s?.presentAddress ?? '');
    _institution = TextEditingController(text: s?.institution ?? '');
    _nationality = TextEditingController(text: s?.nationality ?? '');
    _rent = TextEditingController(
      text: (s?.monthlyRent ?? settings?.defaultRent ?? 0).toStringAsFixed(0),
    );
    _food = TextEditingController(
      text: (s?.foodFee ?? settings?.defaultFoodFee ?? 0).toStringAsFixed(0),
    );
    _deposit = TextEditingController(
      text: (s?.securityDeposit ?? 0).toStringAsFixed(0),
    );
    _others = TextEditingController(text: '0');
    _discount = TextEditingController(text: '0');
    _received = TextEditingController(text: '0');
    _notes = TextEditingController(text: s?.notes ?? '');
    final room = (s?.roomNo ?? widget.initialRoomNo ?? '').trim();
    final bed = (s?.bedNo ?? widget.initialBedNo ?? '').trim();
    _roomNo = room.isEmpty ? _none : room;
    _bedNo = bed.isEmpty ? _none : bed;
    _educationType =
        EducationCatalog.parseType(s?.educationType) ?? s?.educationType;
    _semester = EducationCatalog.isUniversity(_educationType)
        ? EducationCatalog.parseSemester(s?.semester) ?? s?.semester
        : null;
    _joiningDate = s?.joiningDate ?? DateTime.now();
    _status = s?.status ?? StudentStatus.active;
    _depositStatus = s?.securityDepositStatus ?? DepositStatus.pending;
    _generateBill = !_isEdit;
    if (_isEdit) _loadExistingBill();
  }

  Future<void> _loadExistingBill() async {
    final student = widget.existing;
    if (student == null) return;
    final bill = await ref
        .read(billingRepositoryProvider)
        .findForStudentMonth(
          student.studentId,
          ref.read(selectedMonthProvider),
        );
    if (!mounted) return;
    setState(() {
      _hasBill = bill != null;
      _generateBill = bill == null && !student.status.isClosed;
    });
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
      _presentAddress,
      _institution,
      _nationality,
      _rent,
      _food,
      _deposit,
      _others,
      _discount,
      _received,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  double _num(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  RoomOccupancy? _occupancy(List<RoomOccupancy> rooms, String roomNo) {
    for (final room in rooms) {
      if (room.room.roomNo == roomNo) return room;
    }
    return null;
  }

  List<String> _bedsFor(RoomOccupancy? occupancy) {
    if (occupancy == null) return const [];
    final beds = [...occupancy.emptyBedNos];
    final currentRoom = (widget.existing?.roomNo ?? '').trim();
    final currentBed = (widget.existing?.bedNo ?? '').trim();
    if (occupancy.room.roomNo == currentRoom &&
        currentBed.isNotEmpty &&
        !beds.contains(currentBed)) {
      beds.insert(0, currentBed);
    }
    final presetBed = (widget.initialBedNo ?? '').trim();
    if (!_isEdit &&
        occupancy.room.roomNo == (widget.initialRoomNo ?? '').trim() &&
        presetBed.isNotEmpty &&
        !beds.contains(presetBed)) {
      beds.insert(0, presetBed);
    }
    return beds;
  }

  void _resetForAnother(List<RoomOccupancy> rooms) {
    _name.clear();
    _fatherName.clear();
    _cnic.clear();
    _contact.clear();
    _guardianContact.clear();
    _address.clear();
    _presentAddress.clear();
    _institution.clear();
    _notes.clear();
    _others.text = '0';
    _discount.text = '0';
    _received.text = '0';
    _joiningDate = DateTime.now();
    _hasBill = false;
    _generateBill = true;
    final occupancy = _roomNo == _none ? null : _occupancy(rooms, _roomNo);
    final beds = _bedsFor(occupancy);
    if (beds.isEmpty) {
      _roomNo = _none;
      _bedNo = _none;
    } else {
      _bedNo = beds.first;
    }
  }

  Future<void> _save({required bool addAnother}) async {
    if (_name.text.trim().isEmpty) {
      AppInfo.error(context, 'Student name is required.');
      return;
    }
    if (_num(_received) < 0 || _num(_others) < 0 || _num(_discount) < 0) {
      AppInfo.error(context, 'Bill amounts cannot be negative.');
      return;
    }
    setState(() => _saving = true);
    final repo = ref.read(studentRepositoryProvider);
    final month = DateUtilsX.firstOfMonth(ref.read(selectedMonthProvider));
    try {
      final studentId =
          widget.existing?.studentId ?? await repo.nextStudentId();
      final room = _roomNo == _none ? null : _roomNo;
      final bed = room == null || _bedNo == _none ? null : _bedNo;
      final companion = StudentsCompanion(
        studentId: drift.Value(studentId),
        name: drift.Value(_name.text.trim()),
        fatherName: drift.Value(_fatherName.text.trim().nullIfEmpty),
        cnic: drift.Value(_cnic.text.trim().nullIfEmpty),
        contact: drift.Value(_contact.text.trim().nullIfEmpty),
        guardianContact: drift.Value(_guardianContact.text.trim().nullIfEmpty),
        address: drift.Value(_address.text.trim().nullIfEmpty),
        presentAddress: drift.Value(_presentAddress.text.trim().nullIfEmpty),
        institution: drift.Value(_institution.text.trim().nullIfEmpty),
        nationality: drift.Value(_nationality.text.trim().nullIfEmpty),
        educationType: drift.Value(_educationType),
        semester: drift.Value(
          EducationCatalog.isUniversity(_educationType) ? _semester : null,
        ),
        roomNo: drift.Value(room),
        bedNo: drift.Value(bed),
        joiningDate: drift.Value(_joiningDate),
        status: drift.Value(_status),
        monthlyRent: drift.Value(_num(_rent)),
        foodFee: drift.Value(_num(_food)),
        securityDeposit: drift.Value(_num(_deposit)),
        securityDepositStatus: drift.Value(_depositStatus),
        notes: drift.Value(_notes.text.trim().nullIfEmpty),
        updatedAt: drift.Value(DateTime.now()),
      );
      late final Student student;
      if (_isEdit) {
        await repo.updateStudent(widget.existing!, companion);
        student = (await repo.findById(widget.existing!.id))!;
      } else {
        student = await repo.createStudent(companion);
      }
      var billed = false;
      if (_generateBill && !_hasBill && !student.status.isClosed) {
        await ref
            .read(billingRepositoryProvider)
            .generateForStudent(
              student,
              month,
              others: _num(_others),
              discount: _num(_discount),
            );
        billed = true;
        final received = _num(_received);
        if (received > 0) {
          await ref
              .read(paymentRepositoryProvider)
              .addPayment(
                student: student,
                month: month,
                amount: received,
                paymentMethod: _payMethod,
                receivedBy: ref.read(authControllerProvider)?.name,
                remarks: 'Admission',
              );
        }
      }
      if (!mounted) return;
      final billNote = billed
          ? ' Bill created for ${Formatters.monthLong(month)}.'
          : '';
      AppInfo.success(
        context,
        _isEdit
            ? 'Student updated.$billNote'
            : 'Student "$studentId" added.$billNote',
      );
      if (addAnother && !_isEdit) {
        final rooms =
            ref.read(roomsOccupancyStreamProvider).asData?.value ?? [];
        setState(() {
          _saving = false;
          _resetForAnother(rooms);
        });
        return;
      }
      Navigator.of(context).pop();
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
    final month = ref.watch(selectedMonthProvider);
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ??
        'PKR';
    final occupancy = _roomNo == _none ? null : _occupancy(rooms, _roomNo);
    final beds = _bedsFor(occupancy);
    final bedValue = beds.contains(_bedNo) ? _bedNo : _none;
    final total = BillingCalculator.totalBill(
      rent: _num(_rent),
      food: _num(_food),
      others: _num(_others),
      previousBalance: 0,
      discount: _num(_discount),
    );
    final received = _num(_received);
    final remaining = BillingCalculator.remaining(total, received);
    final canCreateBill = !_hasBill && !_status.isClosed;

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 720, maxHeight: 780),
      title: Text(_isEdit ? 'Edit Student' : 'Add Student'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const FormSectionLabel('Student'),
            LabeledField(
              label: 'Full Name',
              isRequired: true,
              child: fluent.TextBox(
                controller: _name,
                placeholder: 'e.g. Muhammad Ali',
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Father Name',
                child: fluent.TextBox(controller: _fatherName),
              ),
              right: LabeledField(
                label: 'Contact',
                child: fluent.TextBox(controller: _contact),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'CNIC',
                child: fluent.TextBox(controller: _cnic),
              ),
              right: LabeledField(
                label: 'Guardian Contact',
                child: fluent.TextBox(controller: _guardianContact),
              ),
            ),
            const FormSectionLabel('Room'),
            FormRow(
              left: LabeledField(
                label: 'Room',
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value:
                      rooms.any((r) => r.room.roomNo == _roomNo) ||
                          _roomNo == _none
                      ? _roomNo
                      : _none,
                  items: [
                    const fluent.ComboBoxItem(
                      value: _none,
                      child: Text('No room yet'),
                    ),
                    if (_roomNo != _none &&
                        !rooms.any((r) => r.room.roomNo == _roomNo))
                      fluent.ComboBoxItem(
                        value: _roomNo,
                        child: Text('Room $_roomNo'),
                      ),
                    for (final r in rooms)
                      fluent.ComboBoxItem(
                        value: r.room.roomNo,
                        child: Text(
                          'Room ${r.room.roomNo} · ${r.availableBeds} free',
                        ),
                      ),
                  ],
                  onChanged: (v) => setState(() {
                    _roomNo = v ?? _none;
                    final next = _occupancy(rooms, _roomNo);
                    final options = _bedsFor(next);
                    _bedNo = options.isEmpty ? _none : options.first;
                  }),
                ),
              ),
              right: LabeledField(
                label: 'Bed',
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value: bedValue,
                  items: [
                    const fluent.ComboBoxItem(
                      value: _none,
                      child: Text('Select bed'),
                    ),
                    for (final bed in beds)
                      fluent.ComboBoxItem(value: bed, child: Text('Bed $bed')),
                  ],
                  onChanged: (v) => setState(() => _bedNo = v ?? _none),
                ),
              ),
            ),
            if (_roomNo != _none && beds.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.md),
                child: Text('This room has no free bed.'),
              ),
            LabeledField(
              label: 'Joining Date',
              child: fluent.DatePicker(
                selected: _joiningDate,
                onChanged: (d) => setState(() => _joiningDate = d),
              ),
            ),
            const FormSectionLabel('This month\'s bill'),
            if (_hasBill)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Text(
                  'A bill already exists for ${Formatters.monthLong(month)}.',
                  style: const TextStyle(color: AppColors.neutral),
                ),
              )
            else if (!_status.isClosed)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: fluent.Checkbox(
                  checked: _generateBill,
                  onChanged: (v) => setState(() => _generateBill = v ?? true),
                  content: Text(
                    'Create bill for ${Formatters.monthLong(month)}',
                  ),
                ),
              ),
            FormRow(
              left: LabeledField(
                label: 'Monthly Rent',
                child: fluent.TextBox(
                  controller: _rent,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              right: LabeledField(
                label: 'Food Fee',
                child: fluent.TextBox(
                  controller: _food,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
            if (_generateBill && canCreateBill) ...[
              FormRow(
                left: LabeledField(
                  label: 'Others',
                  child: fluent.TextBox(
                    controller: _others,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                right: LabeledField(
                  label: 'Discount',
                  child: fluent.TextBox(
                    controller: _discount,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
              FormRow(
                left: LabeledField(
                  label: 'Received now',
                  child: fluent.TextBox(
                    controller: _received,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                right: LabeledField(
                  label: 'Method',
                  child: fluent.ComboBox<PaymentMethod>(
                    isExpanded: true,
                    value: _payMethod,
                    items: [
                      for (final m in PaymentMethod.values)
                        fluent.ComboBoxItem(value: m, child: Text(m.label)),
                    ],
                    onChanged: (v) =>
                        setState(() => _payMethod = v ?? _payMethod),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Text(
                  'Total ${Formatters.currency(total, symbol: symbol)}'
                  '${received > 0 ? ' · Received ${Formatters.currency(received, symbol: symbol)}' : ''}'
                  ' · Remaining ${Formatters.currency(remaining, symbol: symbol)}',
                  style: fluent.FluentTheme.of(context).typography.bodyStrong,
                ),
              ),
            ],
            FormRow(
              left: LabeledField(
                label: 'Security Deposit',
                child: fluent.TextBox(
                  controller: _deposit,
                  keyboardType: TextInputType.number,
                ),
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
            fluent.Expander(
              header: const Text('More details (optional)'),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabeledField(
                    label: 'Permanent Address',
                    child: fluent.TextBox(controller: _address, maxLines: 2),
                  ),
                  LabeledField(
                    label: 'Present Address',
                    child: fluent.TextBox(
                      controller: _presentAddress,
                      maxLines: 2,
                    ),
                  ),
                  FormRow(
                    left: LabeledField(
                      label: 'Education Type',
                      child: fluent.ComboBox<String>(
                        isExpanded: true,
                        value: _educationType ?? _none,
                        items: [
                          const fluent.ComboBoxItem(
                            value: _none,
                            child: Text('Select'),
                          ),
                          for (final type in EducationCatalog.types)
                            fluent.ComboBoxItem(value: type, child: Text(type)),
                        ],
                        onChanged: (v) => setState(() {
                          _educationType = v == null || v == _none ? null : v;
                          if (!EducationCatalog.isUniversity(_educationType)) {
                            _semester = null;
                          }
                        }),
                      ),
                    ),
                    right: EducationCatalog.isUniversity(_educationType)
                        ? LabeledField(
                            label: 'Semester',
                            child: fluent.ComboBox<String>(
                              isExpanded: true,
                              value: _semester ?? _none,
                              items: [
                                const fluent.ComboBoxItem(
                                  value: _none,
                                  child: Text('Select'),
                                ),
                                for (final sem in EducationCatalog.semesters)
                                  fluent.ComboBoxItem(
                                    value: sem,
                                    child: Text(sem),
                                  ),
                              ],
                              onChanged: (v) => setState(() {
                                _semester = v == null || v == _none ? null : v;
                              }),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  FormRow(
                    left: LabeledField(
                      label: 'Institution',
                      child: fluent.TextBox(controller: _institution),
                    ),
                    right: LabeledField(
                      label: 'Nationality',
                      child: fluent.TextBox(controller: _nationality),
                    ),
                  ),
                  if (_isEdit)
                    LabeledField(
                      label: 'Status',
                      child: fluent.ComboBox<StudentStatus>(
                        isExpanded: true,
                        value: _status,
                        items: [
                          for (final s in StudentStatus.values)
                            fluent.ComboBoxItem(value: s, child: Text(s.label)),
                        ],
                        onChanged: (v) =>
                            setState(() => _status = v ?? _status),
                      ),
                    ),
                  LabeledField(
                    label: 'Remarks',
                    child: fluent.TextBox(controller: _notes, maxLines: 3),
                  ),
                ],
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
        if (!_isEdit)
          fluent.Button(
            onPressed: _saving ? null : () => _save(addAnother: true),
            child: const Text('Add & another'),
          ),
        fluent.FilledButton(
          onPressed: _saving ? null : () => _save(addAnother: false),
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: fluent.ProgressRing(strokeWidth: 2),
                )
              : Text(_isEdit ? 'Save Changes' : 'Add Student'),
        ),
      ],
    );
  }
}

extension _NullIfEmpty on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}
