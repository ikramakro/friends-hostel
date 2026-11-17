import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/painting.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/utils/formatters.dart';
import '../../../core/utils/system_file_opener.dart';
import '../domain/report_result.dart';

/// Exports a [ReportResult] to PDF, Excel (.xls), or a long PNG image.
class ReportExporter {
  const ReportExporter();

  String _fileStem(ReportResult r) =>
      r.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');

  Future<String?> exportPdf(ReportResult report) async {
    return _saveBytes(
      dialogTitle: 'Export ${report.title} as PDF',
      fileName: '${_fileStem(report)}.pdf',
      bytes: await buildPdf(report),
      extension: 'pdf',
    );
  }

  Future<String?> exportExcel(ReportResult report) async {
    return _saveBytes(
      dialogTitle: 'Export ${report.title} as Excel',
      fileName: '${_fileStem(report)}.xls',
      bytes: Uint8List.fromList(utf8.encode(_toSpreadsheetXml(report))),
      extension: 'xls',
    );
  }

  Future<String?> exportImage(ReportResult report) async {
    return _saveBytes(
      dialogTitle: 'Export ${report.title} as image',
      fileName: '${_fileStem(report)}.png',
      bytes: await _renderPng(report),
      extension: 'png',
    );
  }

  Future<String?> _saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
    required String extension,
  }) async {
    String? path;
    var pickerFailed = false;
    try {
      path = await FilePicker.saveFile(
        dialogTitle: dialogTitle,
        fileName: fileName,
        bytes: bytes,
        type: FileType.custom,
        allowedExtensions: [extension],
      );
    } catch (_) {
      pickerFailed = true;
    }
    if (path == null && pickerFailed) {
      path = await _fallbackPath(fileName);
    }
    if (path == null) return null;
    if (!path.toLowerCase().endsWith('.$extension')) {
      path = '$path.$extension';
    }
    final out = File(path);
    await out.parent.create(recursive: true);
    await out.writeAsBytes(bytes, flush: true);
    await _reveal(out.path);
    return out.path;
  }

  Future<String> _fallbackPath(String fileName) async {
    final dir = await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    return p.join(dir.path, fileName);
  }

  Future<void> _reveal(String path) async {
    await SystemFileOpener.open(path);
  }

  String _xml(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');

  String _toSpreadsheetXml(ReportResult report) {
    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
          '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
          'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">')
      ..writeln(
          '<Styles><Style ss:ID="sBold"><Font ss:Bold="1"/></Style></Styles>')
      ..writeln('<Worksheet ss:Name="Report"><Table>');

    void row(List<String> cells, {bool bold = false}) {
      buffer.write('<Row>');
      for (final cell in cells) {
        final style = bold ? ' ss:StyleID="sBold"' : '';
        buffer.write(
            '<Cell$style><Data ss:Type="String">${_xml(cell)}</Data></Cell>');
      }
      buffer.writeln('</Row>');
    }

    row([report.title], bold: true);
    row([report.subtitle]);
    row(['Generated ${Formatters.dateTime(DateTime.now())}']);
    row(const ['']);
    row(report.spreadsheetColumns, bold: true);
    for (final r in report.spreadsheetRows) {
      row(r);
    }
    if (report.summary.isNotEmpty) {
      row(const ['']);
      for (final s in report.summary) {
        row([s.$1, s.$2], bold: true);
      }
    }
    buffer.writeln('</Table></Worksheet></Workbook>');
    return buffer.toString();
  }

  /// Same full field set as Excel (student, bill, and payment columns).
  Future<Uint8List> buildPdf(ReportResult report) async {
    final headers = report.spreadsheetColumns;
    final rows = _paddedSheetRows(report);
    final columnCount = headers.isEmpty ? 1 : headers.length;
    const cellWidth = 58.0;
    const side = 18.0;
    final pageWidth = (side * 2 + columnCount * cellWidth).clamp(
      PdfPageFormat.a4.landscape.width,
      4200.0,
    );
    final fontSize = columnCount > 16 ? 6.0 : 8.0;
    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat(
          pageWidth,
          PdfPageFormat.a4.landscape.height,
          marginAll: side,
        ),
        header: (context) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 10),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(report.title,
                  style: pw.TextStyle(
                      fontSize: 14, fontWeight: pw.FontWeight.bold)),
              pw.Text(report.subtitle,
                  style: const pw.TextStyle(
                      fontSize: 9, color: PdfColors.grey600)),
              pw.Text('Generated ${Formatters.dateTime(DateTime.now())}',
                  style: const pw.TextStyle(
                      fontSize: 8, color: PdfColors.grey500)),
            ],
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: rows,
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: fontSize,
                color: PdfColors.white),
            headerDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFF0F9D8C)),
            cellStyle: pw.TextStyle(fontSize: fontSize),
            cellHeight: columnCount > 16 ? 22 : 16,
            cellAlignments: {
              for (var i = 0; i < columnCount; i++) i: pw.Alignment.centerLeft,
            },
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

  List<List<String>> _paddedSheetRows(ReportResult report) {
    final columns = report.spreadsheetColumns;
    final source = report.spreadsheetRows;
    if (source.isEmpty) {
      return [List.filled(columns.isEmpty ? 1 : columns.length, '')];
    }
    return [
      for (final row in source)
        [
          for (var i = 0; i < columns.length; i++)
            i < row.length ? row[i] : '',
        ],
    ];
  }

  Future<Uint8List> _renderPng(ReportResult report) async {
    const padding = 32.0;
    const rowH = 30.0;
    final headers = report.spreadsheetColumns;
    final body = _paddedSheetRows(report);
    final colCount = headers.isEmpty ? 1 : headers.length;
    final width = (padding * 2 + colCount * 120).clamp(900.0, 8000.0);
    final colW = (width - padding * 2) / colCount;
    final headerH = 96.0 + report.summary.length * 22;
    final height =
        (padding * 2 + headerH + rowH * (body.length + 1)).clamp(420.0, 20000.0);

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, width, height));
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width, height),
      Paint()..color = const Color(0xFFFFFFFF),
    );

    var y = padding;
    _drawText(canvas, report.title, Offset(padding, y),
        size: 22, weight: FontWeight.w700, maxWidth: width - padding * 2);
    y += 30;
    _drawText(canvas, report.subtitle, Offset(padding, y),
        size: 13, color: const Color(0xFF64748B), maxWidth: width - padding * 2);
    y += 22;
    _drawText(
      canvas,
      'Generated ${Formatters.dateTime(DateTime.now())}',
      Offset(padding, y),
      size: 11,
      color: const Color(0xFF94A3B8),
      maxWidth: width - padding * 2,
    );
    y += 28;
    for (final s in report.summary) {
      _drawText(canvas, '${s.$1}: ${s.$2}', Offset(padding, y),
          size: 12, weight: FontWeight.w600, maxWidth: width - padding * 2);
      y += 20;
    }
    y += 8;

    canvas.drawRect(
      Rect.fromLTWH(padding, y, width - padding * 2, rowH),
      Paint()..color = const Color(0xFF0F766E),
    );
    for (var c = 0; c < colCount; c++) {
      _drawText(
        canvas,
        headers[c],
        Offset(padding + c * colW + 8, y + 7),
        size: 11,
        weight: FontWeight.w700,
        color: const Color(0xFFFFFFFF),
        maxWidth: colW - 12,
      );
    }
    y += rowH;

    for (var r = 0; r < body.length; r++) {
      if (r.isOdd) {
        canvas.drawRect(
          Rect.fromLTWH(padding, y, width - padding * 2, rowH),
          Paint()..color = const Color(0xFFF1F5F9),
        );
      }
      final row = body[r];
      for (var c = 0; c < colCount; c++) {
        final text = c < row.length ? row[c] : '';
        _drawText(
          canvas,
          text,
          Offset(padding + c * colW + 8, y + 7),
          size: 11,
          maxWidth: colW - 12,
        );
      }
      y += rowH;
    }

    final picture = recorder.endRecording();
    final image = await picture.toImage(width.round(), height.round());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    if (bytes == null) {
      throw StateError('Could not render report image.');
    }
    return bytes.buffer.asUint8List();
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset offset, {
    double size = 12,
    FontWeight weight = FontWeight.w400,
    Color color = const Color(0xFF0F172A),
    required double maxWidth,
  }) {
    final builder = ui.ParagraphBuilder(
      ui.ParagraphStyle(
        fontSize: size,
        fontWeight: weight,
        maxLines: 1,
        ellipsis: '…',
      ),
    )
      ..pushStyle(ui.TextStyle(color: color, fontSize: size, fontWeight: weight))
      ..addText(text);
    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: maxWidth));
    canvas.drawParagraph(paragraph, offset);
  }
}
