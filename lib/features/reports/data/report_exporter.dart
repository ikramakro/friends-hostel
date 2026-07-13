import 'dart:convert';
import 'dart:typed_data';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../core/utils/formatters.dart';
import '../domain/report_result.dart';

/// Exports a [ReportResult] to CSV (save dialog) or PDF (print/share).
class ReportExporter {
  const ReportExporter();

  String _fileStem(ReportResult r) =>
      r.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');

  /// Writes the report as a CSV file to a user-chosen location.
  /// Returns the saved path, or null if cancelled.
  Future<String?> exportCsv(ReportResult report) async {
    final rows = <List<dynamic>>[
      [report.title],
      [report.subtitle],
      [],
      report.columns,
      ...report.rows,
      [],
      for (final s in report.summary) [s.$1, s.$2],
    ];
    final csv = Csv().encode(rows);
    return FilePicker.saveFile(
      dialogTitle: 'Export ${report.title} as CSV',
      fileName: '${_fileStem(report)}.csv',
      bytes: utf8.encode(csv),
    );
  }

  Future<void> printPdf(ReportResult report) async {
    await Printing.layoutPdf(onLayout: (_) => _buildPdf(report));
  }

  Future<void> sharePdf(ReportResult report) async {
    final bytes = await _buildPdf(report);
    await Printing.sharePdf(bytes: bytes, filename: '${_fileStem(report)}.pdf');
  }

  Future<Uint8List> _buildPdf(ReportResult report) async {
    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        header: (context) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 12),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(report.title,
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.Text(report.subtitle,
                  style: const pw.TextStyle(
                      fontSize: 10, color: PdfColors.grey600)),
              pw.Text('Generated ${Formatters.dateTime(DateTime.now())}',
                  style: const pw.TextStyle(
                      fontSize: 8, color: PdfColors.grey500)),
            ],
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            headers: report.columns,
            data: report.rows,
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
            headerDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFF0F9D8C)),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellHeight: 18,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColors.grey100),
          ),
          if (report.summary.isNotEmpty) ...[
            pw.SizedBox(height: 14),
            pw.Divider(),
            for (final s in report.summary)
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 2),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(s.$1,
                        style: const pw.TextStyle(
                            fontSize: 10, color: PdfColors.grey700)),
                    pw.Text(s.$2,
                        style: pw.TextStyle(
                            fontSize: 11, fontWeight: pw.FontWeight.bold)),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
    return doc.save();
  }
}
