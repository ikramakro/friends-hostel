import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../rooms/domain/room_occupancy.dart';

/// Moves [student] from their current room/bed to another.
Future<bool> showShiftRoomDialog(
  BuildContext context,
  WidgetRef ref,
  Student student,
) async {
  final shifted = await fluent.showDialog<bool>(
    context: context,
    builder: (_) => _ShiftRoomDialog(student: student),
  );
  return shifted == true;
}

class _ShiftRoomDialog extends ConsumerStatefulWidget {
  const _ShiftRoomDialog({required this.student});
  final Student student;

  @override
  ConsumerState<_ShiftRoomDialog> createState() => _ShiftRoomDialogState();
}

class _ShiftRoomDialogState extends ConsumerState<_ShiftRoomDialog> {
  static const _none = '__none__';

  late String _roomNo;
  late String _bedNo;
  bool _saving = false;

  Student get _student => widget.student;

  @override
  void initState() {
    super.initState();
    _roomNo = (_student.roomNo ?? '').trim();
    _bedNo = (_student.bedNo ?? '').trim();
    if (_roomNo.isEmpty) _roomNo = _none;
    if (_bedNo.isEmpty) _bedNo = _none;
  }

  List<String> _bedsFor(RoomOccupancy? occupancy) {
    if (occupancy == null) return const [];
    final beds = [...occupancy.emptyBedNos];
    final currentRoom = (_student.roomNo ?? '').trim();
    final currentBed = (_student.bedNo ?? '').trim();
    if (occupancy.room.roomNo == currentRoom &&
        currentBed.isNotEmpty &&
        !beds.contains(currentBed)) {
      beds.insert(0, currentBed);
    }
    return beds;
  }

  RoomOccupancy? _occupancy(List<RoomOccupancy> rooms, String roomNo) {
    for (final room in rooms) {
      if (room.room.roomNo == roomNo) return room;
    }
    return null;
  }

  Future<void> _save() async {
    if (_roomNo == _none || _bedNo == _none) {
      AppInfo.error(context, 'Choose a room and a bed.');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(studentRepositoryProvider)
          .shiftRoom(
            _student,
            roomNo: _roomNo,
            bedNo: _bedNo,
            billMonth: ref.read(selectedMonthProvider),
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
      AppInfo.success(
        context,
        '${_student.name} shifted to room $_roomNo / bed $_bedNo.',
      );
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
    final current = (_student.roomNo ?? '').trim();
    final occupancy = _roomNo == _none ? null : _occupancy(rooms, _roomNo);
    final beds = _bedsFor(occupancy);
    final bedValue = beds.contains(_bedNo) ? _bedNo : _none;

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 460),
      title: const Text('Shift room'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            current.isEmpty
                ? '${_student.name} has no room yet.'
                : '${_student.name} is in room $current'
                      '${(_student.bedNo ?? '').trim().isEmpty ? '' : ' / bed ${_student.bedNo}'}.',
          ),
          const SizedBox(height: AppSpacing.md),
          FormRow(
            left: LabeledField(
              label: 'New room',
              isRequired: true,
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
                    child: Text('Select room'),
                  ),
                  for (final room in rooms)
                    fluent.ComboBoxItem(
                      value: room.room.roomNo,
                      child: Text(
                        'Room ${room.room.roomNo} · ${room.availableBeds} free',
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
              label: 'New bed',
              isRequired: true,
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
            const Text('This room has no free bed.'),
        ],
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving || _roomNo == _none || bedValue == _none
              ? null
              : _save,
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: fluent.ProgressRing(strokeWidth: 2),
                )
              : const Text('Shift'),
        ),
      ],
    );
  }
}
