import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/system_file_opener.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_status_badge.dart';
import '../../billing/domain/fee_promise.dart';
import '../../billing/presentation/bill_extras_dialog.dart';
import '../../billing/presentation/billing_providers.dart';
import '../../billing/presentation/promise_date_dialog.dart';
import '../../payments/presentation/payment_form_dialog.dart';
import '../../receipts/presentation/receipt_preview_dialog.dart';
import 'shift_room_dialog.dart';
import 'student_form_dialog.dart';

/// Shows a read-only profile for [student]: personal info, billing history and
/// payment history.
Future<void> showStudentProfileDialog(
  BuildContext context,
  WidgetRef ref,
  Student student,
) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _StudentProfileDialog(student: student),
  );
}

/// Looks up a student by business id and opens [showStudentProfileDialog].
Future<void> showStudentProfileById(
  BuildContext context,
  WidgetRef ref,
  String studentId,
) async {
  final student =
      await ref.read(studentRepositoryProvider).findByStudentId(studentId);
  if (!context.mounted) return;
  if (student == null) {
    AppInfo.error(context, 'Student $studentId was not found.');
    return;
  }
  await showStudentProfileDialog(context, ref, student);
}

class _ProfileData {
  const _ProfileData(this.bills, this.payments, this.documents, this.leaves);
  final List<MonthlyBill> bills;
  final List<Payment> payments;
  final List<StudentDocument> documents;
  final List<LeaveLog> leaves;
}

class _StudentProfileDialog extends ConsumerStatefulWidget {
  const _StudentProfileDialog({required this.student});
  final Student student;

  @override
  ConsumerState<_StudentProfileDialog> createState() =>
      _StudentProfileDialogState();
}

class _StudentProfileDialogState extends ConsumerState<_StudentProfileDialog> {
  late Student _student;
  late Future<_ProfileData> _future;

  @override
  void initState() {
    super.initState();
    _student = widget.student;
    _future = _load();
  }

  Future<_ProfileData> _load() async {
    final id = _student.studentId;
    final bills =
        await ref.read(billingRepositoryProvider).historyForStudent(id);
    final payments = await ref.read(paymentRepositoryProvider).forStudent(id);
    final documents =
        await ref.read(documentRepositoryProvider).forStudent(id);
    final leaves = await ref.read(databaseProvider).miscDao.leavesFor(id);
    return _ProfileData(bills, payments, documents, leaves);
  }

  void _reload() {
    final next = _load();
    setState(() {
      _future = next;
    });
  }

  Future<void> _edit() async {
    await showStudentFormDialog(context, ref, existing: _student);
    if (!mounted) return;
    final updated =
        await ref.read(studentRepositoryProvider).findById(_student.id);
    if (!mounted || updated == null) return;
    setState(() => _student = updated);
    _reload();
  }

  Future<void> _addDocument() async {
    final type = await _promptDocumentType(context);
    if (type == null) return;
    try {
      final added = await ref
          .read(documentRepositoryProvider)
          .pickAndAdd(studentId: _student.studentId, type: type);
      if (added) {
        _reload();
        if (mounted) AppInfo.success(context, 'Document attached.');
      }
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  Future<void> _openDocument(StudentDocument doc) async {
    final error = await SystemFileOpener.open(doc.filePath);
    if (error != null && mounted) AppInfo.error(context, error);
  }

  Future<void> _deleteDocument(StudentDocument doc) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Document',
      message: 'Remove "${doc.fileName}" from this student?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(documentRepositoryProvider).delete(doc);
      _reload();
      if (mounted) AppInfo.success(context, 'Document removed.');
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _student;
    final symbol =
        ref.watch(settingsStreamProvider).asData?.value?.currencySymbol ?? 'PKR';
    final theme = fluent.FluentTheme.of(context);

    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 720, maxHeight: 760),
      title: Row(
        children: [
          Expanded(child: Text(s.name)),
          AppStatusBadge.monthFee(
            watchMonthFees(ref).statusByStudent[s.studentId],
          ),
          const SizedBox(width: 8),
          AppStatusBadge.student(s.status),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _infoGrid(s),
            const SizedBox(height: AppSpacing.lg),
            FutureBuilder<_ProfileData>(
              future: _future,
              builder: (context, snap) {
                if (!snap.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(AppSpacing.xl),
                    child: AppLoading(),
                  );
                }
                final data = snap.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Billing History',
                        style: theme.typography.subtitle),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.bills.isEmpty)
                      const _MutedText('No bills generated yet.')
                    else
                      for (final b in data.bills)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.calculator),
                          title: Text(Formatters.monthLong(b.month)),
                          subtitle: Text(
                              'Total ${Formatters.currency(b.totalBill, symbol: symbol)} · '
                              'Received ${Formatters.currency(b.received, symbol: symbol)}'
                              '${b.remaining > 0 && b.promisedPayDate != null ? ' · Promise ${FeePromise.label(b)}' : ''}'
                              '${(b.promisedNote ?? '').trim().isEmpty ? '' : ' · ${b.promisedNote!.trim()}'}'
                              '${(b.remarks ?? '').trim().isEmpty ? '' : ' · ${b.remarks!.trim()}'}'),
                          trailing: AppStatusBadge.payment(b.paymentStatus),
                          onPressed: () async {
                            await showBillExtrasDialog(context, ref, b);
                            if (mounted) _reload();
                          },
                        ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Payment History',
                        style: theme.typography.subtitle),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.payments.isEmpty)
                      const _MutedText('No payments recorded yet.')
                    else
                      for (final p in data.payments)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.payment_card),
                          title: Text(
                              '${Formatters.currency(p.amountPaid, symbol: symbol)} · ${p.paymentMethod.label}'),
                          subtitle: Text(
                            [
                              if ((p.sNo ?? '').trim().isNotEmpty)
                                'S. No ${p.sNo!.trim()}',
                              p.receiptNo,
                              Formatters.date(p.date),
                              if ((p.remarks ?? '').trim().isNotEmpty)
                                p.remarks!.trim(),
                            ].join(' · '),
                          ),
                          trailing: const Icon(
                            fluent.FluentIcons.chevron_right,
                            size: 12,
                            color: AppColors.neutral,
                          ),
                          onPressed: () =>
                              showReceiptPreviewDialog(context, ref, p),
                        ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: Text('Documents',
                              style: theme.typography.subtitle),
                        ),
                        fluent.Button(
                          onPressed: _addDocument,
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(fluent.FluentIcons.add, size: 12),
                              SizedBox(width: 6),
                              Text('Add Document'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.documents.isEmpty)
                      const _MutedText('No documents attached yet.')
                    else
                      for (final d in data.documents)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.page),
                          title: Text(d.fileName),
                          subtitle: Text(
                              '${d.documentType.label} · ${Formatters.date(d.createdAt)}'),
                          onPressed: () => _openDocument(d),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              fluent.IconButton(
                                icon: const Icon(fluent.FluentIcons.open_file,
                                    size: 14),
                                onPressed: () => _openDocument(d),
                              ),
                              fluent.IconButton(
                                icon: const Icon(fluent.FluentIcons.delete,
                                    size: 14),
                                onPressed: () => _deleteDocument(d),
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Leave & Exit History',
                        style: theme.typography.subtitle),
                    const SizedBox(height: AppSpacing.sm),
                    if (data.leaves.isEmpty)
                      const _MutedText('No leave or exit requests.')
                    else
                      for (final l in data.leaves)
                        fluent.ListTile(
                          leading: const Icon(fluent.FluentIcons.leave),
                          title: Text(l.leaveType ?? 'Leave'),
                          subtitle: Text(
                              '${Formatters.date(l.fromDate)} → ${Formatters.date(l.toDate)}'),
                          trailing: AppStatusBadge.leave(l.status),
                        ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      actions: [
        fluent.FilledButton(
          onPressed: _edit,
          child: const Text('Edit'),
        ),
        if (!s.status.isClosed)
          fluent.Button(
            onPressed: () async {
              final shifted = await showShiftRoomDialog(context, ref, s);
              if (shifted && mounted) Navigator.of(context).pop();
            },
            child: const Text('Shift room'),
          ),
        if (!s.status.isClosed)
          fluent.Button(
            onPressed: () async {
              final ok = await showConfirmDialog(
                context,
                title: 'Cancel set',
                message:
                    'Cancel ${s.name}\'s set${s.roomNo != null ? ' in ${s.roomNo}' : ''}? '
                    'They leave the room and move to Set Cancel.',
                confirmLabel: 'Cancel set',
                destructive: true,
              );
              if (!ok) return;
              try {
                await ref.read(studentRepositoryProvider).cancelSet(s);
                if (!mounted) return;
                AppInfo.success(context, '${s.name} moved to Set Cancel.');
                Navigator.of(context).pop();
              } catch (e) {
                if (mounted) AppInfo.error(context, '$e');
              }
            },
            child: const Text('Cancel set'),
          ),
        if (!s.status.isClosed && (s.roomNo ?? '').isNotEmpty)
          fluent.Button(
            onPressed: () async {
              final ok = await showConfirmDialog(
                context,
                title: 'Remove from room',
                message:
                    'Remove ${s.name} from room ${s.roomNo}? The student stays in the list, without a room.',
                confirmLabel: 'Remove room',
                destructive: true,
              );
              if (!ok) return;
              try {
                await ref
                    .read(studentRepositoryProvider)
                    .clearRoomAssignment(s);
                if (!mounted) return;
                AppInfo.success(context, '${s.name} removed from the room.');
                Navigator.of(context).pop();
              } catch (e) {
                if (mounted) AppInfo.error(context, '$e');
              }
            },
            child: const Text('Remove room'),
          ),
        fluent.Button(
          onPressed: () async {
            await showPaymentFormDialog(context, ref, student: s);
            if (mounted) _reload();
          },
          child: const Text('Add Payment'),
        ),
        fluent.Button(
          onPressed: () async {
            final bill = await ref
                .read(billingRepositoryProvider)
                .findForStudentMonth(
                  s.studentId,
                  ref.read(selectedMonthProvider),
                );
            if (!mounted) return;
            if (bill == null || bill.remaining <= 0) {
              AppInfo.error(
                context,
                'Generate an unpaid bill for this month first.',
              );
              return;
            }
            final saved = await showPromiseDateDialog(context, ref, bill);
            if (saved && mounted) _reload();
          },
          child: const Text('Promise date'),
        ),
        fluent.Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  Widget _infoGrid(Student s) {
    final pairs = <(String, String)>[
      ('Student ID', s.studentId),
      ('Father Name', s.fatherName ?? '-'),
      ('CNIC', s.cnic ?? '-'),
      ('Contact', s.contact ?? '-'),
      ('Guardian', s.guardianContact ?? '-'),
      ('Room / Bed', '${s.roomNo ?? '-'} / ${s.bedNo ?? '-'}'),
      ('Joined', Formatters.date(s.joiningDate)),
      if (s.leavingDate != null)
        (
          s.status == StudentStatus.setCancelled ? 'Set cancelled' : 'Left',
          Formatters.date(s.leavingDate),
        ),
      ('Monthly Rent', Formatters.currency(s.monthlyRent)),
      ('Food Fee', Formatters.currency(s.foodFee)),
      ('Security Deposit',
          '${Formatters.currency(s.securityDeposit)} (${s.securityDepositStatus.label})'),
      ('Permanent Address', s.address ?? '-'),
      ('Present Address', s.presentAddress ?? '-'),
      ('Institution', s.institution ?? '-'),
      ('Education Type', s.educationType ?? '-'),
      (
        'Semester',
        EducationCatalog.isUniversity(s.educationType)
            ? (s.semester ?? '-')
            : '-',
      ),
      ('Nationality', s.nationality ?? '-'),
    ];
    final remarks = (s.notes ?? '').trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.sm,
          children: [
            for (final p in pairs)
              SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.$1,
                        style: fluent.FluentTheme.of(context)
                            .typography
                            .caption
                            ?.copyWith(color: AppColors.neutral)),
                    Text(p.$2, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text('Remarks',
            style: fluent.FluentTheme.of(context)
                .typography
                .caption
                ?.copyWith(color: AppColors.neutral)),
        Text(remarks.isEmpty ? '-' : remarks),
      ],
    );
  }
}

class _MutedText extends StatelessWidget {
  const _MutedText(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Text(text, style: const TextStyle(color: AppColors.neutral)),
      );
}

/// Asks the user which kind of document they are attaching before the file
/// picker opens, so the stored row is correctly categorised.
Future<DocumentType?> _promptDocumentType(BuildContext context) {
  DocumentType selected = DocumentType.cnic;
  return fluent.showDialog<DocumentType>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => fluent.ContentDialog(
        constraints: const BoxConstraints(maxWidth: 380),
        title: const Text('Document Type'),
        content: fluent.ComboBox<DocumentType>(
          isExpanded: true,
          value: selected,
          items: [
            for (final t in DocumentType.values)
              fluent.ComboBoxItem(value: t, child: Text(t.label)),
          ],
          onChanged: (v) => setState(() => selected = v ?? selected),
        ),
        actions: [
          fluent.Button(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          fluent.FilledButton(
            onPressed: () => Navigator.of(context).pop(selected),
            child: const Text('Choose File'),
          ),
        ],
      ),
    ),
  );
}
