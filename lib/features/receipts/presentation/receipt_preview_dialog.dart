import 'dart:typed_data';

import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../data/receipt_service.dart';

/// Shows an in-app preview of a payment receipt with print / save actions.
Future<void> showReceiptPreviewDialog(
  BuildContext context,
  WidgetRef ref,
  Payment payment,
) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _ReceiptPreviewDialog(payment: payment),
  );
}

class _LoadedReceipt {
  const _LoadedReceipt({required this.data, required this.bytes});
  final ReceiptData data;
  final Uint8List bytes;
}

class _ReceiptPreviewDialog extends ConsumerStatefulWidget {
  const _ReceiptPreviewDialog({required this.payment});
  final Payment payment;

  @override
  ConsumerState<_ReceiptPreviewDialog> createState() =>
      _ReceiptPreviewDialogState();
}

class _ReceiptPreviewDialogState extends ConsumerState<_ReceiptPreviewDialog> {
  late final Future<_LoadedReceipt> _future;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final service = ref.read(receiptServiceProvider);
    _future = () async {
      final data = await service.gather(widget.payment);
      final bytes = await service.buildPdf(data);
      return _LoadedReceipt(data: data, bytes: bytes);
    }();
  }

  Future<void> _open(Uint8List bytes, {required bool print}) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(receiptServiceProvider).openPdf(
            bytes,
            'receipt_${widget.payment.receiptNo}.pdf',
            print: print,
          );
      if (mounted) {
        AppInfo.success(
          context,
          print
              ? 'Print started. Check the print dialog or printer.'
              : 'Receipt opened from Downloads.',
        );
      }
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 560, maxHeight: 760),
      title: Text('Receipt · ${widget.payment.receiptNo}'),
      content: SizedBox(
        width: 520,
        height: 560,
        child: FutureBuilder<_LoadedReceipt>(
          future: _future,
          builder: (context, snap) {
            if (snap.hasError) {
              return AppErrorState(error: snap.error!);
            }
            if (!snap.hasData) {
              return const AppLoading(message: 'Preparing receipt…');
            }
            return Column(
              children: [
                Expanded(child: _ReceiptPaper(data: snap.data!.data)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    fluent.Button(
                      onPressed: _busy
                          ? null
                          : () => _open(snap.data!.bytes, print: false),
                      child: const Text('Open PDF'),
                    ),
                    const SizedBox(width: 8),
                    fluent.FilledButton(
                      onPressed: _busy
                          ? null
                          : () => _open(snap.data!.bytes, print: true),
                      child: _busy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: fluent.ProgressRing(strokeWidth: 2),
                            )
                          : const Text('Print'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class _ReceiptPaper extends StatelessWidget {
  const _ReceiptPaper({required this.data});
  final ReceiptData data;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    final p = data.payment;
    final bill = data.bill;
    String money(num? v) => Formatters.currency(v ?? 0, symbol: data.currency);

    Widget row(String label, String value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            SizedBox(
              width: 140,
              child: Text(label,
                  style: theme.typography.caption
                      ?.copyWith(color: AppColors.neutral)),
            ),
            Expanded(
              child: Text(value, style: theme.typography.bodyStrong),
            ),
          ],
        ),
      );
    }

    Widget amount(String label, String value, {bool strong = false}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label)),
            Text(
              value,
              style: strong ? theme.typography.bodyStrong : theme.typography.body,
            ),
          ],
        ),
      );
    }

    final rent = bill?.rent ?? data.student?.monthlyRent ?? 0;
    final food = bill?.food ?? data.student?.foodFee ?? 0;
    final others = bill?.others ?? 0;
    final previous = bill?.previousBalance ?? 0;
    final discount = bill?.discount ?? 0;
    final total = bill?.totalBill ?? (rent + food);
    final received = bill?.received ?? p.amountPaid;
    final remaining = bill?.remaining ?? (total - received);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(data.hostelName, style: theme.typography.subtitle),
            Text('FEE RECEIPT / PAYMENT SLIP',
                style: theme.typography.caption
                    ?.copyWith(color: AppColors.neutral)),
            const SizedBox(height: AppSpacing.md),
            row('S. No', (p.sNo ?? '').trim().isEmpty ? '-' : p.sNo!.trim()),
            row('Receipt No', p.receiptNo),
            row('Payment Date', Formatters.date(p.date)),
            row('Student ID', p.studentId),
            row('Month', Formatters.monthLong(p.month)),
            row('Student Name', data.student?.name ?? p.studentNameSnapshot),
            row('Room No',
                data.student?.roomNo ?? bill?.roomNoSnapshot ?? '-'),
            row('Payment Method', p.paymentMethod.label),
            if ((p.remarks ?? '').trim().isNotEmpty)
              row('Remarks', p.remarks!.trim()),
            const SizedBox(height: AppSpacing.md),
            amount('Rent', money(rent)),
            amount('Food', money(food)),
            amount('Others', money(others)),
            amount('Previous Balance', money(previous)),
            amount('Discount', '- ${money(discount)}'),
            amount('Total Bill', money(total), strong: true),
            amount('Amount Received', money(received), strong: true),
            amount('Remaining Balance', money(remaining), strong: true),
          ],
        ),
      ),
    );
  }
}
