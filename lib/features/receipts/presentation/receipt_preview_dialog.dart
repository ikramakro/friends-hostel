import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../data/receipt_service.dart';

/// Shows an in-app A4 preview of a payment receipt with print / save actions.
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

class _ReceiptPreviewDialog extends ConsumerStatefulWidget {
  const _ReceiptPreviewDialog({required this.payment});
  final Payment payment;

  @override
  ConsumerState<_ReceiptPreviewDialog> createState() =>
      _ReceiptPreviewDialogState();
}

class _ReceiptPreviewDialogState extends ConsumerState<_ReceiptPreviewDialog> {
  late final Future<ReceiptData> _future =
      ref.read(receiptServiceProvider).gather(widget.payment);

  @override
  Widget build(BuildContext context) {
    final service = ref.read(receiptServiceProvider);
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 720, maxHeight: 820),
      title: Text('Receipt · ${widget.payment.receiptNo}'),
      content: SizedBox(
        width: 640,
        height: 640,
        child: FutureBuilder<ReceiptData>(
          future: _future,
          builder: (context, snap) {
            if (!snap.hasData) return const AppLoading();
            final data = snap.data!;
            return PdfPreview(
              build: (format) => service.buildPdf(data),
              canChangePageFormat: false,
              canChangeOrientation: false,
              canDebug: false,
              allowPrinting: true,
              allowSharing: true,
              pdfFileName: 'receipt_${widget.payment.receiptNo}.pdf',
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
