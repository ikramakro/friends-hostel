import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/features/reports/data/report_exporter.dart';
import 'package:friends3_hms/features/reports/domain/report_result.dart';

void main() {
  test('PDF includes the full spreadsheet fields, not the short on-screen columns',
      () async {
    const report = ReportResult(
      title: 'Student Ledger',
      subtitle: 'October 2026',
      columns: ['S. No', 'Name'],
      rows: [
        ['1', 'Ali'],
      ],
      exportColumns: [
        'S. No',
        'Name',
        'Father Name',
        'Billing ID',
        'Paper S. Nos',
      ],
      exportRows: [
        ['1', 'Ali', 'Khan', 'BILL-OCT-1', '245'],
      ],
      summary: [('Students', '1')],
    );

    final bytes = await const ReportExporter().buildPdf(report);
    expect(ascii.decode(bytes.take(5).toList()), '%PDF-');
    final asText = _pdfText(bytes);
    expect(asText, contains('Father'));
    expect(asText, contains('Billing'));
    expect(asText, contains('Paper'));
    expect(asText, contains('Khan'));
    expect(asText, contains('BILL-OCT-1'));
  });
}

String _pdfText(Uint8List bytes) {
  final raw = latin1.decode(bytes);
  final out = StringBuffer(raw);
  for (final match in RegExp(r'stream\r?\n(.*?)\nendstream', dotAll: true)
      .allMatches(raw)) {
    try {
      out.write(latin1.decode(zlib.decode(latin1.encode(match.group(1)!))));
    } catch (_) {}
  }
  return out.toString();
}
