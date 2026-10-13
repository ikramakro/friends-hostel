import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/room_order.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../billing/domain/fee_promise.dart';
import '../../rooms/domain/room_occupancy.dart';
import '../../rooms/presentation/room_detail_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';

enum DashboardDetailKind {
  emptyBeds,
  pendingFees,
  paidFees,
  partialFees,
  unpaidFees,
  overduePromises,
  dueTodayPromises,
  expected,
  collected,
  remaining,
}

Future<void> showDashboardDetailDialog(
  BuildContext context, {
  required DashboardDetailKind kind,
  required List<RoomOccupancy> rooms,
  required List<MonthlyBill> bills,
  required String symbol,
  Map<String, String> names = const {},
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (context) => _DashboardDetailDialog(
      kind: kind,
      rooms: rooms,
      bills: bills,
      names: names,
      symbol: symbol,
    ),
  );
}

class _DashboardDetailDialog extends ConsumerStatefulWidget {
  const _DashboardDetailDialog({
    required this.kind,
    required this.rooms,
    required this.bills,
    required this.names,
    required this.symbol,
  });

  final DashboardDetailKind kind;
  final List<RoomOccupancy> rooms;
  final List<MonthlyBill> bills;
  final Map<String, String> names;
  final String symbol;

  @override
  ConsumerState<_DashboardDetailDialog> createState() =>
      _DashboardDetailDialogState();
}

class _DashboardDetailDialogState extends ConsumerState<_DashboardDetailDialog> {
  static const _all = '__all__';

  String _query = '';
  String? _room;
  String? _section;
  RoomStatus? _occupancy;
  PaymentStatus? _status;
  int _filterEpoch = 0;

  bool get _isRooms => widget.kind == DashboardDetailKind.emptyBeds;

  Map<String, String> get _sectionByRoom => {
        for (final occupancy in widget.rooms)
          occupancy.room.roomNo: (occupancy.room.floorSection ?? '').trim().isEmpty
              ? '-'
              : occupancy.room.floorSection!,
      };

  List<RoomOccupancy> get _baseRooms {
    final empty = widget.rooms.where((o) => o.availableBeds > 0).toList()
      ..sort((a, b) => RoomOrder.compareRooms(a.room.roomNo, b.room.roomNo));
    return empty;
  }

  List<MonthlyBill> get _baseBills {
    final rows = switch (widget.kind) {
      DashboardDetailKind.pendingFees => widget.bills
          .where((b) => b.paymentStatus != PaymentStatus.paid)
          .toList(),
      DashboardDetailKind.paidFees => widget.bills
          .where((b) => b.paymentStatus == PaymentStatus.paid)
          .toList(),
      DashboardDetailKind.partialFees => widget.bills
          .where((b) => b.paymentStatus == PaymentStatus.partial)
          .toList(),
      DashboardDetailKind.unpaidFees => widget.bills
          .where((b) => b.paymentStatus == PaymentStatus.unpaid)
          .toList(),
      DashboardDetailKind.overduePromises => widget.bills
          .where((b) => FeePromise.of(b) == FeePromiseState.overdue)
          .toList(),
      DashboardDetailKind.dueTodayPromises => widget.bills
          .where((b) => FeePromise.of(b) == FeePromiseState.dueToday)
          .toList(),
      DashboardDetailKind.collected =>
        widget.bills.where((b) => b.received > 0).toList(),
      DashboardDetailKind.remaining =>
        widget.bills.where((b) => b.remaining > 0).toList(),
      _ => [...widget.bills],
    };
    rows.sort((a, b) => switch (widget.kind) {
          DashboardDetailKind.collected => b.received.compareTo(a.received),
          DashboardDetailKind.expected => StudentNames.resolve(
              widget.names,
              a.studentId,
              a.studentNameSnapshot,
            ).compareTo(
              StudentNames.resolve(
                widget.names,
                b.studentId,
                b.studentNameSnapshot,
              ),
            ),
          DashboardDetailKind.overduePromises ||
          DashboardDetailKind.dueTodayPromises =>
            FeePromise.compare(a, b),
          _ => b.remaining.compareTo(a.remaining),
        });
    return rows;
  }

  List<RoomOccupancy> get _visibleRooms {
    final q = _query.trim().toLowerCase();
    return _baseRooms.where((o) {
      if (_room != null && o.room.roomNo != _room) return false;
      if (_section != null && (o.room.floorSection ?? '-') != _section) {
        return false;
      }
      if (_occupancy != null && o.status != _occupancy) return false;
      if (q.isEmpty) return true;
      final free = o.emptyBedNos.join(', ');
      return o.room.roomNo.toLowerCase().contains(q) ||
          (o.room.floorSection ?? '').toLowerCase().contains(q) ||
          o.status.label.toLowerCase().contains(q) ||
          free.contains(q) ||
          o.assignedStudents.any((s) =>
              s.name.toLowerCase().contains(q) ||
              s.studentId.toLowerCase().contains(q) ||
              (s.contact ?? '').toLowerCase().contains(q) ||
              (s.bedNo ?? '').toLowerCase().contains(q));
    }).toList();
  }

  List<MonthlyBill> get _visibleBills {
    final q = _query.trim().toLowerCase();
    final sections = _sectionByRoom;
    return _baseBills.where((b) {
      if (_room != null && (b.roomNoSnapshot ?? '') != _room) return false;
      if (_section != null && (sections[b.roomNoSnapshot] ?? '-') != _section) {
        return false;
      }
      if (_status != null && b.paymentStatus != _status) return false;
      if (q.isEmpty) return true;
      final name = StudentNames.resolve(
        widget.names,
        b.studentId,
        b.studentNameSnapshot,
      );
      return name.toLowerCase().contains(q) ||
          b.studentId.toLowerCase().contains(q) ||
          (b.roomNoSnapshot ?? '').toLowerCase().contains(q) ||
          b.paymentStatus.label.toLowerCase().contains(q);
    }).toList();
  }

  bool get _hasFilters =>
      _query.trim().isNotEmpty ||
      _room != null ||
      _section != null ||
      _occupancy != null ||
      _status != null;

  void _clearFilters() {
    setState(() {
      _query = '';
      _room = null;
      _section = null;
      _occupancy = null;
      _status = null;
      _filterEpoch++;
    });
  }

  List<String> _roomsForFilter() {
    if (_isRooms) {
      return {for (final o in _baseRooms) o.room.roomNo}.toList()..sort();
    }
    return {
      for (final b in _baseBills)
        if ((b.roomNoSnapshot ?? '').isNotEmpty) b.roomNoSnapshot!,
    }.toList()
      ..sort();
  }

  List<String> _sectionsForFilter() {
    if (_isRooms) {
      return {
        for (final o in _baseRooms)
          if ((o.room.floorSection ?? '').isNotEmpty) o.room.floorSection!,
      }.toList()
        ..sort();
    }
    final sections = _sectionByRoom;
    return {
      for (final b in _baseBills) sections[b.roomNoSnapshot] ?? '-',
    }.where((s) => s.isNotEmpty).toSet().toList()
      ..sort();
  }

  Widget _combo<T extends Object>({
    required String allLabel,
    required T? value,
    required List<T> items,
    required String Function(T item) label,
    required ValueChanged<T?> onChanged,
  }) {
    return fluent.ComboBox<String>(
      isExpanded: true,
      value: value == null ? _all : label(value),
      items: [
        fluent.ComboBoxItem(value: _all, child: Text(allLabel)),
        for (final item in items)
          fluent.ComboBoxItem(value: label(item), child: Text(label(item))),
      ],
      onChanged: (v) {
        if (v == null || v == _all) {
          onChanged(null);
          return;
        }
        for (final item in items) {
          if (label(item) == v) {
            onChanged(item);
            return;
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (widget.kind) {
      DashboardDetailKind.emptyBeds => 'Empty beds',
      DashboardDetailKind.pendingFees => 'Pending fee students',
      DashboardDetailKind.paidFees => 'Paid students',
      DashboardDetailKind.partialFees => 'Partial paid students',
      DashboardDetailKind.unpaidFees => 'Unpaid students',
      DashboardDetailKind.overduePromises => 'Overdue promises',
      DashboardDetailKind.dueTodayPromises => 'Due today',
      DashboardDetailKind.expected => 'Expected revenue',
      DashboardDetailKind.collected => 'Collected',
      DashboardDetailKind.remaining => 'Remaining dues',
    };
    final rooms = _visibleRooms;
    final bills = _visibleBills;
    final subtitle = _isRooms
        ? (rooms.isEmpty
            ? 'No vacant beds match the filters.'
            : '${rooms.fold<int>(0, (s, o) => s + o.availableBeds)} empty bed(s) across ${rooms.length} room(s).')
        : _billSubtitle(bills);

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 920, maxHeight: 760),
      title: Text(title),
      content: SizedBox(
        width: 880,
        height: 560,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              subtitle,
              style: fluent.FluentTheme.of(context)
                  .typography
                  .body
                  ?.copyWith(color: AppColors.neutral),
            ),
            const SizedBox(height: AppSpacing.md),
            AppFilterBar(
              key: ValueKey(_filterEpoch),
              searchPlaceholder: _isRooms
                  ? 'Search by room, section, bed, or student…'
                  : 'Search by student, room, ID, or status…',
              onSearchChanged: (v) => setState(() => _query = v),
              filters: [
                _combo<String>(
                  allLabel: 'All rooms',
                  value: _room,
                  items: _roomsForFilter(),
                  label: (r) => r,
                  onChanged: (v) => setState(() => _room = v),
                ),
                _combo<String>(
                  allLabel: 'All sections',
                  value: _section,
                  items: _sectionsForFilter(),
                  label: (s) => s,
                  onChanged: (v) => setState(() => _section = v),
                ),
                if (_isRooms)
                  _combo<RoomStatus>(
                    allLabel: 'All occupancy',
                    value: _occupancy,
                    items: RoomStatus.values,
                    label: (s) => s.label,
                    onChanged: (v) => setState(() => _occupancy = v),
                  )
                else
                  _combo<PaymentStatus>(
                    allLabel: 'All statuses',
                    value: _status,
                    items: PaymentStatus.values,
                    label: (s) => s.label,
                    onChanged: (v) => setState(() => _status = v),
                  ),
                if (_hasFilters)
                  fluent.Button(
                    onPressed: _clearFilters,
                    child: const Text('Clear filters'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(child: _isRooms ? _roomsTable(rooms) : _billsTable(bills)),
          ],
        ),
      ),
      actions: [
        fluent.FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  String _billSubtitle(List<MonthlyBill> rows) {
    if (rows.isEmpty) return 'No rows match the filters.';
    final amount = switch (widget.kind) {
      DashboardDetailKind.collected || DashboardDetailKind.paidFees =>
        rows.fold<double>(0, (s, b) => s + b.received),
      DashboardDetailKind.expected =>
        rows.fold<double>(0, (s, b) => s + b.totalBill),
      _ => rows.fold<double>(0, (s, b) => s + b.remaining),
    };
    final amountLabel = switch (widget.kind) {
      DashboardDetailKind.collected || DashboardDetailKind.paidFees =>
        'collected',
      DashboardDetailKind.expected => 'expected',
      _ => 'due',
    };
    return '${rows.length} student(s) · ${Formatters.currency(amount, symbol: widget.symbol)} $amountLabel.';
  }

  Widget _roomsTable(List<RoomOccupancy> rooms) {
    if (rooms.isEmpty) {
      return const AppEmptyState(
        icon: fluent.FluentIcons.home,
        title: 'No matching rooms',
        message: 'Try a different search or clear the filters.',
      );
    }
    return AppDataTable(
      columns: const [
        AppColumn('Room', flex: 2),
        AppColumn('Section', flex: 2),
        AppColumn('Occupied', flex: 2),
        AppColumn('Empty beds', flex: 3),
        AppColumn('Status', flex: 2),
      ],
      rowCount: rooms.length,
      onRowTap: (i) => showRoomDetailDialog(context, ref, rooms[i]),
      cellsBuilder: (i) {
        final o = rooms[i];
        final free = o.emptyBedNos;
        return [
          AppCell(o.room.roomNo, bold: true),
          AppCell(o.room.floorSection ?? '-'),
          AppCell('${o.occupiedBeds} / ${o.totalBeds}'),
          AppCell(free.isEmpty ? '-' : free.join(', ')),
          AppStatusBadge.room(o.status),
        ];
      },
    );
  }

  Widget _billsTable(List<MonthlyBill> bills) {
    if (bills.isEmpty) {
      return const AppEmptyState(
        icon: fluent.FluentIcons.money,
        title: 'No matching students',
        message: 'Try a different search or clear the filters.',
      );
    }
    final amountLabel = switch (widget.kind) {
      DashboardDetailKind.collected || DashboardDetailKind.paidFees =>
        'Received',
      DashboardDetailKind.expected => 'Total bill',
      _ => 'Remaining',
    };
    double amount(MonthlyBill b) => switch (widget.kind) {
          DashboardDetailKind.collected || DashboardDetailKind.paidFees =>
            b.received,
          DashboardDetailKind.expected => b.totalBill,
          _ => b.remaining,
        };
    return AppDataTable(
      columns: [
        const AppColumn('Student', flex: 3),
        const AppColumn('Room', flex: 2),
        AppColumn(amountLabel, flex: 2, alignEnd: true),
        const AppColumn('Promise', flex: 2),
        const AppColumn('Status', flex: 2),
      ],
      rowCount: bills.length,
      onRowTap: (i) =>
          showStudentProfileById(context, ref, bills[i].studentId),
      cellsBuilder: (i) {
        final bill = bills[i];
        final promise = FeePromise.of(bill);
        return [
          AppCell(
            StudentNames.resolve(
              widget.names,
              bill.studentId,
              bill.studentNameSnapshot,
            ),
            bold: true,
          ),
          AppCell(bill.roomNoSnapshot ?? '-'),
          Align(
            alignment: Alignment.centerRight,
            child: AppCell(
              Formatters.currency(amount(bill), symbol: widget.symbol),
            ),
          ),
          AppCell(
            FeePromise.label(bill),
            muted: promise == FeePromiseState.none,
            color: promise == FeePromiseState.none
                ? null
                : FeePromise.color(promise),
          ),
          AppStatusBadge.payment(bill.paymentStatus),
        ];
      },
    );
  }
}
