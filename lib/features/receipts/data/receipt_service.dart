import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/system_file_opener.dart';

/// Everything needed to render a payment receipt, gathered from the DB.
class ReceiptData {
  const ReceiptData({
    required this.payment,
    required this.settings,
    this.student,
    this.bill,
  });

  final Payment payment;
  final AppSetting? settings;
  final Student? student;
  final MonthlyBill? bill;

  String get currency => settings?.currencySymbol ?? 'PKR';
  String get hostelName => settings?.hostelName ?? 'Friends 3 Hostel';
  String? get hostelAddress => settings?.hostelAddress;
  String? get hostelContact => settings?.hostelContact;
}

/// Builds, previews, prints and saves A4 payment receipts.
class ReceiptService {
  ReceiptService(this._db);

  final AppDatabase _db;

  Future<ReceiptData> gather(Payment payment) async {
    final settings = await _db.settingsDao.getSettings();
    final student = await _db.studentsDao.findByStudentId(payment.studentId);
    final bill =
        await _db.billingDao.findForStudentMonth(payment.studentId, payment.month);
    return ReceiptData(
      payment: payment,
      settings: settings,
      student: student,
      bill: bill,
    );
  }

  Future<Uint8List> buildPdf(ReceiptData data) async {
    final doc = pw.Document();
    final p = data.payment;
    final bill = data.bill;
    String money(num? v) =>
        _pdf(Formatters.currency(v ?? 0, symbol: data.currency));

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              _header(data),
              pw.SizedBox(height: 16),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(vertical: 6),
                alignment: pw.Alignment.center,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.grey200,
                ),
                child: pw.Text('FEE RECEIPT / PAYMENT SLIP',
                    style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold, fontSize: 14)),
              ),
              pw.SizedBox(height: 16),
              _twoCol([
                ('S. No', _pdf((p.sNo ?? '').trim().isEmpty ? '-' : p.sNo!.trim())),
                ('Receipt No', _pdf(p.receiptNo)),
                ('Payment Date', _pdf(Formatters.date(p.date))),
                ('Student ID', _pdf(p.studentId)),
                ('Month', _pdf(Formatters.monthLong(p.month))),
                ('Student Name', _pdf(data.student?.name ?? p.studentNameSnapshot)),
                ('Father Name', _pdf(data.student?.fatherName ?? '-')),
                ('Room No', _pdf(data.student?.roomNo ?? bill?.roomNoSnapshot ?? '-')),
                ('Bed No', _pdf(data.student?.bedNo ?? '-')),
              ]),
              pw.SizedBox(height: 16),
              _breakdownTable(data, money),
              pw.SizedBox(height: 12),
              _twoCol([
                ('Payment Method', _pdf(p.paymentMethod.label)),
                ('Received By', _pdf(p.receivedBy ?? '-')),
                if ((p.remarks ?? '').trim().isNotEmpty)
                  ('Remarks', _pdf(p.remarks!.trim())),
              ]),
              pw.SizedBox(height: 48),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  _signature('Received By'),
                  _signature('Authorized Signature'),
                ],
              ),
              pw.SizedBox(height: 12),
              pw.Center(
                child: pw.Text(
                  'This is a computer generated receipt.',
                  style: const pw.TextStyle(
                      fontSize: 9, color: PdfColors.grey600),
                ),
              ),
            ],
          );
        },
      ),
    );
    return doc.save();
  }

  pw.Widget _header(ReceiptData data) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Container(
          width: 44,
          height: 44,
          decoration: pw.BoxDecoration(
            color: PdfColor.fromInt(0xFF0F9D8C),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          alignment: pw.Alignment.center,
          child: pw.Text('F3',
              style: pw.TextStyle(
                  color: PdfColors.white,
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 18)),
        ),
        pw.SizedBox(width: 12),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(_pdf(data.hostelName),
                style: pw.TextStyle(
                    fontSize: 18, fontWeight: pw.FontWeight.bold)),
            if (data.hostelAddress != null)
              pw.Text(_pdf(data.hostelAddress),
                  style: const pw.TextStyle(
                      fontSize: 10, color: PdfColors.grey600)),
            if (data.hostelContact != null)
              pw.Text(_pdf(data.hostelContact),
                  style: const pw.TextStyle(
                      fontSize: 10, color: PdfColors.grey600)),
            if (data.hostelAddress == null && data.hostelContact == null)
              pw.Text('Hostel Management System',
                  style: const pw.TextStyle(
                      fontSize: 10, color: PdfColors.grey600)),
          ],
        ),
      ],
    );
  }

  pw.Widget _twoCol(List<(String, String)> pairs) {
    final rows = <pw.TableRow>[];
    for (var i = 0; i < pairs.length; i += 2) {
      final left = pairs[i];
      final right = i + 1 < pairs.length ? pairs[i + 1] : null;
      rows.add(pw.TableRow(children: [
        _kv(left.$1, left.$2),
        if (right != null) _kv(right.$1, right.$2) else pw.SizedBox(),
      ]));
    }
    return pw.Table(children: rows);
  }

  pw.Widget _kv(String k, String v) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.RichText(
        text: pw.TextSpan(children: [
          pw.TextSpan(
              text: '$k:  ',
              style: const pw.TextStyle(color: PdfColors.grey700, fontSize: 10)),
          pw.TextSpan(
              text: v,
              style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold, fontSize: 11)),
        ]),
      ),
    );
  }

  pw.Widget _breakdownTable(ReceiptData data, String Function(num?) money) {
    final bill = data.bill;
    final rent = bill?.rent ?? data.student?.monthlyRent ?? 0;
    final food = bill?.food ?? data.student?.foodFee ?? 0;
    final others = bill?.others ?? 0;
    final previous = bill?.previousBalance ?? 0;
    final discount = bill?.discount ?? 0;
    final total = bill?.totalBill ?? (rent + food);
    final received = bill?.received ?? data.payment.amountPaid;
    final remaining = bill?.remaining ?? (total - received);

    pw.TableRow line(String label, String value, {bool strong = false}) {
      return pw.TableRow(children: [
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 8),
          child: pw.Text(label,
              style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: strong ? pw.FontWeight.bold : pw.FontWeight.normal)),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 8),
          child: pw.Text(value,
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: strong ? pw.FontWeight.bold : pw.FontWeight.normal)),
        ),
      ]);
    }

    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
      columnWidths: const {
        0: pw.FlexColumnWidth(3),
        1: pw.FlexColumnWidth(2),
      },
      children: [
        line('Description', 'Amount', strong: true),
        line('Rent', money(rent)),
        line('Food', money(food)),
        line('Others', money(others)),
        line('Previous Balance', money(previous)),
        line('Discount', '- ${money(discount)}'),
        line('Total Bill', money(total), strong: true),
        line('Amount Received', money(received), strong: true),
        line('Remaining Balance', money(remaining), strong: true),
      ],
    );
  }

  pw.Widget _signature(String label) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Container(width: 160, height: 0.8, color: PdfColors.grey600),
        pw.SizedBox(height: 4),
        pw.Text(label, style: const pw.TextStyle(fontSize: 10)),
      ],
    );
  }

  /// Helvetica cannot draw most Unicode; map to Latin-1 so print does not fail.
  static String _pdf(String? raw) {
    final t = raw ?? '-';
    final buffer = StringBuffer();
    for (final rune in t.runes) {
      buffer.writeCharCode(switch (rune) {
        0x2018 || 0x2019 || 0x201B => 0x27, // '
        0x201C || 0x201D => 0x22, // "
        0x2013 || 0x2014 => 0x2D, // -
        _ when rune <= 0xFF => rune,
        _ => 0x3F, // ?
      });
    }
    return buffer.toString();
  }

  Future<void> printReceipt(ReceiptData data) async {
    final bytes = await buildPdf(data);
    await openPdf(
      bytes,
      'receipt_${data.payment.receiptNo}.pdf',
      print: true,
    );
  }

  Future<void> sharePdf(ReceiptData data) async {
    final bytes = await buildPdf(data);
    await openPdf(bytes, 'receipt_${data.payment.receiptNo}.pdf');
  }

  /// Writes the PDF to Downloads and either prints it or opens it.
  ///
  /// The `printing` plugin's layout sheet hangs inside this Fluent desktop
  /// shell, so we hand the file to the OS (`open -p` / Print verb).
  Future<void> openPdf(
    Uint8List bytes,
    String filename, {
    bool print = false,
  }) async {
    final safe = filename.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
    final dir = await getDownloadsDirectory() ?? await getTemporaryDirectory();
    await dir.create(recursive: true);
    final file = File(p.join(dir.path, safe));
    await file.writeAsBytes(bytes, flush: true);
    final error = print
        ? await SystemFileOpener.printFile(file.path)
        : await SystemFileOpener.open(file.path);
    if (error != null) {
      throw Exception(error);
    }
  }
}
