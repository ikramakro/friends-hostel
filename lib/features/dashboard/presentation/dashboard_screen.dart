import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/student_names.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_filter_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../../core/widgets/fee_status_cards.dart';
import '../../../core/widgets/month_selector.dart';
import '../../billing/domain/fee_promise.dart';
import '../../billing/presentation/billing_providers.dart';
import '../../billing/presentation/promise_date_dialog.dart';
import '../../payments/presentation/payment_form_dialog.dart';
import '../../rooms/domain/room_occupancy.dart';
import '../../rooms/presentation/room_detail_dialog.dart';
import '../../students/presentation/student_profile_dialog.dart';
import '../presentation/widgets/kpi_card.dart';
import 'dashboard_detail_dialog.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _query = '';
  String? _roomFilter;
  RoomStatus? _occupancyFilter;
  PaymentStatus? _feeFilter;

  @override
  Widget build(BuildContext context) {
    final roomsAsync = ref.watch(roomsOccupancyStreamProvider);
    final billsAsync = ref.watch(billingStreamProvider);
    final month = ref.watch(selectedMonthProvider);
    final settings = ref.watch(settingsStreamProvider).asData?.value;
    final names = StudentNames.index(
      ref.watch(studentsStreamProvider).asData?.value ?? const [],
    );
    final symbol = settings?.currencySymbol ?? 'PKR';
    final query = _query.trim().toLowerCase();

    return AppPage(
      title: 'Home',
      subtitle: settings?.hostelName ?? 'Friends 3 Hostel',
      actions: const [MonthSelector()],
      child: roomsAsync.when(
        loading: () => const AppLoading(message: 'Loading hostel data…'),
        error: (e, _) => AppErrorState(error: e),
        data: (rooms) {
          return billsAsync.when(
            loading: () => const AppLoading(message: 'Loading hostel data…'),
            error: (e, _) => AppErrorState(error: e),
            data: (allBills) {
              final students =
                  ref.watch(studentsStreamProvider).asData?.value ??
                      const [];
              final openBills = billsForOpenSeats(
                billsInMonth(allBills, month),
                students,
              );
              return _HomeBody(
                rooms: _filterRooms(rooms, query),
                bills: _filterBills(openBills, query, names),
                allRooms: rooms,
                allBills: openBills,
                names: names,
                symbol: symbol,
                roomFilter: _roomFilter,
                occupancyFilter: _occupancyFilter,
                feeFilter: _feeFilter,
                onQuery: (v) => setState(() => _query = v),
                onRoom: (v) => setState(() => _roomFilter = v),
                onOccupancy: (v) => setState(() => _occupancyFilter = v),
                onFee: (v) => setState(() => _feeFilter = v),
              );
            },
          );
        },
      ),
    );
  }

  List<RoomOccupancy> _filterRooms(List<RoomOccupancy> rooms, String query) {
    return rooms.where((o) {
      if (_roomFilter != null && o.room.roomNo != _roomFilter) return false;
      if (_occupancyFilter != null && o.status != _occupancyFilter) {
        return false;
      }
      if (query.isEmpty) return true;
      final inRoom = o.room.roomNo.toLowerCase().contains(query) ||
          (o.room.floorSection ?? '').toLowerCase().contains(query);
      final inStudents = o.assignedStudents.any((s) =>
          s.name.toLowerCase().contains(query) ||
          (s.contact ?? '').toLowerCase().contains(query) ||
          s.studentId.toLowerCase().contains(query));
      return inRoom || inStudents;
    }).toList();
  }

  List<MonthlyBill> _filterBills(
    List<MonthlyBill> bills,
    String query,
    Map<String, String> names,
  ) {
    return bills.where((b) {
      if (_roomFilter != null && (b.roomNoSnapshot ?? '') != _roomFilter) {
        return false;
      }
      if (_feeFilter != null && b.paymentStatus != _feeFilter) return false;
      if (query.isEmpty) return true;
      final name = StudentNames.resolve(names, b.studentId, b.studentNameSnapshot);
      return name.toLowerCase().contains(query) ||
          b.studentId.toLowerCase().contains(query) ||
          (b.roomNoSnapshot ?? '').toLowerCase().contains(query);
    }).toList();
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody({
    required this.rooms,
    required this.bills,
    required this.allRooms,
    required this.allBills,
    required this.names,
    required this.symbol,
    required this.roomFilter,
    required this.occupancyFilter,
    required this.feeFilter,
    required this.onQuery,
    required this.onRoom,
    required this.onOccupancy,
    required this.onFee,
  });

  final List<RoomOccupancy> rooms;
  final List<MonthlyBill> bills;
  final List<RoomOccupancy> allRooms;
  final List<MonthlyBill> allBills;
  final Map<String, String> names;
  final String symbol;
  final String? roomFilter;
  final RoomStatus? occupancyFilter;
  final PaymentStatus? feeFilter;
  final ValueChanged<String> onQuery;
  final ValueChanged<String?> onRoom;
  final ValueChanged<RoomStatus?> onOccupancy;
  final ValueChanged<PaymentStatus?> onFee;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emptyRooms = rooms.where((o) => o.availableBeds > 0).toList();
    final pending = (feeFilter == null
            ? bills.where((b) => b.paymentStatus != PaymentStatus.paid)
            : bills)
        .toList()
      ..sort(FeePromise.compare);
    final counts = MonthFeeCounts.fromBills(allBills);
    final overduePromises = allBills
        .where((b) => FeePromise.of(b) == FeePromiseState.overdue)
        .length;
    final dueTodayPromises = allBills
        .where((b) => FeePromise.of(b) == FeePromiseState.dueToday)
        .length;
    final emptyBeds = emptyRooms.fold<int>(0, (s, o) => s + o.availableBeds);
    final expected = bills.fold<double>(0, (s, b) => s + b.totalBill);
    final received = bills.fold<double>(0, (s, b) => s + b.received);
    final remaining = bills.fold<double>(0, (s, b) => s + b.remaining);

    void openKpi(DashboardDetailKind kind) => showDashboardDetailDialog(
          context,
          kind: kind,
          rooms: allRooms,
          bills: allBills,
          names: names,
          symbol: symbol,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppFilterBar(
          searchPlaceholder:
              'Search by student, room, phone, or student ID…',
          onSearchChanged: onQuery,
          filters: [
            fluent.ComboBox<String?>(
              value: roomFilter,
              placeholder: const Text('All rooms'),
              items: [
                const fluent.ComboBoxItem(value: null, child: Text('All rooms')),
                for (final o in allRooms)
                  fluent.ComboBoxItem(
                    value: o.room.roomNo,
                    child: Text(o.room.roomNo),
                  ),
              ],
              onChanged: onRoom,
            ),
            fluent.ComboBox<RoomStatus?>(
              value: occupancyFilter,
              placeholder: const Text('All occupancy'),
              items: [
                const fluent.ComboBoxItem(
                    value: null, child: Text('All occupancy')),
                for (final s in RoomStatus.values)
                  fluent.ComboBoxItem(value: s, child: Text(s.label)),
              ],
              onChanged: onOccupancy,
            ),
            fluent.ComboBox<PaymentStatus?>(
              value: feeFilter,
              placeholder: const Text('All fee status'),
              items: [
                const fluent.ComboBoxItem(
                    value: null, child: Text('All fee status')),
                for (final s in PaymentStatus.values)
                  fluent.ComboBoxItem(value: s, child: Text(s.label)),
              ],
              onChanged: onFee,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        FeeStatusCards(
          paid: counts.paid,
          partial: counts.partial,
          unpaid: counts.unpaid,
          onPaid: () => openKpi(DashboardDetailKind.paidFees),
          onPartial: () => openKpi(DashboardDetailKind.partialFees),
          onUnpaid: () => openKpi(DashboardDetailKind.unpaidFees),
        ),
        const SizedBox(height: AppSpacing.md),
        _KpiRow(
          emptyBeds: emptyBeds,
          pendingCount: pending.length,
          overduePromises: overduePromises,
          dueTodayPromises: dueTodayPromises,
          expected: expected,
          received: received,
          remaining: remaining,
          symbol: symbol,
          onOpen: openKpi,
        ),
        const SizedBox(height: AppSpacing.lg),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final sideBySide = constraints.maxWidth > 980;
              final emptyCard = _EmptyBedsCard(
                rooms: emptyRooms,
                onHeaderTap: () => openKpi(DashboardDetailKind.emptyBeds),
                onRoomTap: (o) => showRoomDetailDialog(context, ref, o),
              );
              final pendingCard = _PendingFeesCard(
                bills: pending,
                names: names,
                symbol: symbol,
                onHeaderTap: () => openKpi(DashboardDetailKind.pendingFees),
                onBillTap: (b) =>
                    showStudentProfileById(context, ref, b.studentId),
                onPayTap: (b) => showPaymentFormDialog(
                  context,
                  ref,
                  studentId: b.studentId,
                ),
                onPromiseTap: (b) => showPromiseDateDialog(context, ref, b),
              );
              if (!sideBySide) {
                return ListView(
                  children: [
                    emptyCard,
                    const SizedBox(height: AppSpacing.lg),
                    pendingCard,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: emptyCard),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(flex: 3, child: pendingCard),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _KpiRow extends StatelessWidget {
  const _KpiRow({
    required this.emptyBeds,
    required this.pendingCount,
    required this.overduePromises,
    required this.dueTodayPromises,
    required this.expected,
    required this.received,
    required this.remaining,
    required this.symbol,
    required this.onOpen,
  });

  final int emptyBeds;
  final int pendingCount;
  final int overduePromises;
  final int dueTodayPromises;
  final double expected;
  final double received;
  final double remaining;
  final String symbol;
  final void Function(DashboardDetailKind kind) onOpen;

  @override
  Widget build(BuildContext context) {
    final cards = [
      KpiCard(
        label: 'Empty beds',
        value: '$emptyBeds',
        icon: fluent.FluentIcons.add_friend,
        color: AppColors.success,
        onTap: () => onOpen(DashboardDetailKind.emptyBeds),
      ),
      KpiCard(
        label: 'Pending fee students',
        value: '$pendingCount',
        icon: fluent.FluentIcons.warning,
        color: AppColors.danger,
        warning: pendingCount > 0,
        onTap: () => onOpen(DashboardDetailKind.pendingFees),
      ),
      KpiCard(
        label: 'Overdue promises',
        value: '$overduePromises',
        icon: fluent.FluentIcons.calendar,
        color: AppColors.danger,
        warning: overduePromises > 0,
        onTap: () => onOpen(DashboardDetailKind.overduePromises),
      ),
      KpiCard(
        label: 'Due today',
        value: '$dueTodayPromises',
        icon: fluent.FluentIcons.clock,
        color: AppColors.warning,
        warning: dueTodayPromises > 0,
        onTap: () => onOpen(DashboardDetailKind.dueTodayPromises),
      ),
      KpiCard(
        label: 'Expected revenue',
        value: Formatters.currency(expected, symbol: symbol),
        icon: fluent.FluentIcons.money,
        onTap: () => onOpen(DashboardDetailKind.expected),
      ),
      KpiCard(
        label: 'Collected',
        value: Formatters.currency(received, symbol: symbol),
        icon: fluent.FluentIcons.payment_card,
        color: AppColors.success,
        onTap: () => onOpen(DashboardDetailKind.collected),
      ),
      KpiCard(
        label: 'Remaining dues',
        value: Formatters.currency(remaining, symbol: symbol),
        icon: fluent.FluentIcons.money,
        color: AppColors.warning,
        warning: remaining > 0,
        onTap: () => onOpen(DashboardDetailKind.remaining),
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.md;
        final columns = (constraints.maxWidth / 280).floor().clamp(1, 4);
        final width =
            (constraints.maxWidth - (columns - 1) * spacing) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final card in cards) SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}

class _EmptyBedsCard extends StatelessWidget {
  const _EmptyBedsCard({
    required this.rooms,
    required this.onHeaderTap,
    required this.onRoomTap,
  });
  final List<RoomOccupancy> rooms;
  final VoidCallback onHeaderTap;
  final ValueChanged<RoomOccupancy> onRoomTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Empty beds',
      subtitle: rooms.isEmpty
          ? 'No vacant sets match the filters'
          : '${rooms.fold<int>(0, (s, o) => s + o.availableBeds)} free across ${rooms.length} room(s)',
      onHeaderTap: onHeaderTap,
      child: rooms.isEmpty
          ? const AppEmptyState(
              title: 'No empty beds',
              message: 'Every matching room is full.',
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final bounded = constraints.hasBoundedHeight;
                return ListView.separated(
                  shrinkWrap: !bounded,
                  itemCount: rooms.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final o = rooms[i];
                    final free = o.emptyBedNos;
                    return fluent.ListTile(
                      leading: const Icon(fluent.FluentIcons.home),
                      title: Text('Room ${o.room.roomNo}'),
                      subtitle: Text(
                        '${o.occupiedBeds}/${o.totalBeds} occupied · beds ${free.join(', ')} empty',
                      ),
                      trailing: AppStatusBadge.room(o.status),
                      onPressed: () => onRoomTap(o),
                    );
                  },
                );
              },
            ),
    );
  }
}

class _PendingFeesCard extends StatelessWidget {
  const _PendingFeesCard({
    required this.bills,
    required this.names,
    required this.symbol,
    required this.onHeaderTap,
    required this.onBillTap,
    required this.onPayTap,
    required this.onPromiseTap,
  });
  final List<MonthlyBill> bills;
  final Map<String, String> names;
  final String symbol;
  final VoidCallback onHeaderTap;
  final ValueChanged<MonthlyBill> onBillTap;
  final ValueChanged<MonthlyBill> onPayTap;
  final ValueChanged<MonthlyBill> onPromiseTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Pending fee students',
      subtitle: bills.isEmpty
          ? 'No pending fees match the filters'
          : '${bills.length} student(s) still owe this month',
      onHeaderTap: onHeaderTap,
      child: bills.isEmpty
          ? const AppEmptyState(
              title: 'No pending fees',
              message: 'Everyone matching the filters is settled.',
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final table = AppDataTable(
                  columns: const [
                    AppColumn('Student', flex: 3),
                    AppColumn('Room', flex: 1),
                    AppColumn('Remaining', flex: 2, alignEnd: true),
                    AppColumn('Promise', flex: 2),
                    AppColumn('Status', flex: 2),
                  ],
                  rowActionsWidth: 72,
                  rowCount: bills.length,
                  onRowTap: (i) => onBillTap(bills[i]),
                  cellsBuilder: (i) {
                    final b = bills[i];
                    final promise = FeePromise.of(b);
                    return [
                      AppCell(
                        StudentNames.resolve(
                          names,
                          b.studentId,
                          b.studentNameSnapshot,
                        ),
                        bold: true,
                      ),
                      AppCell(b.roomNoSnapshot ?? '-'),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(
                          Formatters.currency(b.remaining, symbol: symbol),
                        ),
                      ),
                      AppCell(
                        FeePromise.label(b),
                        muted: promise == FeePromiseState.none,
                        color: promise == FeePromiseState.none
                            ? null
                            : FeePromise.color(promise),
                      ),
                      AppStatusBadge.payment(b.paymentStatus),
                    ];
                  },
                  rowActions: (i) => [
                    fluent.Tooltip(
                      message: 'Record payment',
                      child: fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.money, size: 14),
                        onPressed: () => onPayTap(bills[i]),
                      ),
                    ),
                    fluent.Tooltip(
                      message: 'Promise date',
                      child: fluent.IconButton(
                        icon: const Icon(fluent.FluentIcons.calendar, size: 14),
                        onPressed: () => onPromiseTap(bills[i]),
                      ),
                    ),
                  ],
                );
                if (constraints.hasBoundedHeight) return table;
                return SizedBox(height: 320, child: table);
              },
            ),
    );
  }
}
