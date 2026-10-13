import 'dart:convert';
import 'dart:io';

import '../errors/app_exception.dart';

/// Questions students fill on the Google Form, in the order they should appear.
class GoogleFormQuestion {
  const GoogleFormQuestion(this.title, {this.required = false, this.hint});
  final String title;
  final bool required;
  final String? hint;
}

/// Setup helpers for collecting student registrations through Google Forms.
class GoogleFormIntake {
  GoogleFormIntake._();

  static const createFormUrl = 'https://docs.google.com/forms/create';
  static const scriptEditorUrl = 'https://script.google.com/home/start';

  /// Live student registration form (send this link to students).
  static const publishedFormUrl =
      'https://docs.google.com/forms/d/e/1FAIpQLSdJzfspfXK3cWR66aHOL1mFt5z-9dJ4bbxC-ay3tFV9PRjZQg/viewform';

  /// Linked Google Sheet of form responses.
  static const publishedSheetUrl =
      'https://docs.google.com/spreadsheets/d/1jZIA5xpmgM2f2Wr7--ScoCJorNXYSe2ge7CV-k1bBOA/edit?gid=1531176032#gid=1531176032';

  static const questions = <GoogleFormQuestion>[
    GoogleFormQuestion('Full Name', required: true),
    GoogleFormQuestion('Father Name'),
    GoogleFormQuestion('CNIC', hint: 'Optional'),
    GoogleFormQuestion('Mobile', required: true, hint: '03XXXXXXXXX'),
    GoogleFormQuestion('Guardian Contact'),
    GoogleFormQuestion('Permanent Address', required: true),
    GoogleFormQuestion('Present Address'),
    GoogleFormQuestion(
      'Room No',
      required: true,
      hint: 'e.g. C15, G1, HA2, or Hall-A Room-2',
    ),
    GoogleFormQuestion('Bed No', hint: 'Leave blank if unknown'),
    GoogleFormQuestion('Date of Admission', hint: 'DD-MM-YYYY'),
    GoogleFormQuestion(
      'Education Type',
      required: true,
      hint: 'MDCAT, FSC 1st, FSC 2nd, University',
    ),
    GoogleFormQuestion(
      'Semester',
      hint: 'Shown only if Education Type is University — 1st Sem to 10th Sem',
    ),
    GoogleFormQuestion('Institution'),
    GoogleFormQuestion('Nationality', hint: 'e.g. Pakistani'),
    GoogleFormQuestion('Notes'),
  ];

  static String get questionsText => [
        for (final q in questions)
          '${q.required ? '* ' : ''}${q.title}${q.hint == null ? '' : '  (${q.hint})'}',
      ].join('\n');

  /// Paste this into script.google.com → New project → Run once.
  /// It creates the form and a linked spreadsheet of responses.
  static String appsScript({required String hostelName}) {
    final title = json.encode('$hostelName — Student Registration');
    final description =
        json.encode('Fill this form to register at $hostelName.');
    return '''
function createHostelStudentForm() {
  const form = FormApp.create($title);
  form.setDescription($description);
  form.addTextItem().setTitle('Full Name').setRequired(true);
  form.addTextItem().setTitle('Father Name');
  form.addTextItem().setTitle('CNIC');
  form.addTextItem().setTitle('Mobile').setRequired(true);
  form.addTextItem().setTitle('Guardian Contact');
  form.addParagraphTextItem().setTitle('Permanent Address').setRequired(true);
  form.addParagraphTextItem().setTitle('Present Address');
  form.addTextItem().setTitle('Room No').setRequired(true)
    .setHelpText('e.g. C15, G1, HA2, or Hall-A Room-2');
  form.addTextItem().setTitle('Bed No');
  form.addDateItem().setTitle('Date of Admission');
  const education = form.addListItem()
    .setTitle('Education Type')
    .setRequired(true)
    .setHelpText('If you choose University, the next page asks for semester');
  const uniPage = form.addPageBreakItem().setTitle('University');
  form.addListItem()
    .setTitle('Semester')
    .setRequired(true)
    .setChoiceValues(['1st Sem','2nd Sem','3rd Sem','4th Sem','5th Sem','6th Sem','7th Sem','8th Sem','9th Sem','10th Sem']);
  const restPage = form.addPageBreakItem().setTitle('More details');
  form.addTextItem().setTitle('Institution');
  form.addTextItem().setTitle('Nationality');
  form.addParagraphTextItem().setTitle('Notes');
  education.setChoices([
    education.createChoice('MDCAT', restPage),
    education.createChoice('FSC 1st', restPage),
    education.createChoice('FSC 2nd', restPage),
    education.createChoice('University', uniPage),
  ]);
  const ss = SpreadsheetApp.create($title + ' — responses');
  form.setDestination(FormApp.DestinationType.SPREADSHEET, ss.getId());
  Logger.log('Form URL: ' + form.getPublishedUrl());
  Logger.log('Edit URL: ' + form.getEditUrl());
  Logger.log('Sheet URL: ' + ss.getUrl());
}
''';
  }

  /// Turns a Google Sheets link into a CSV export URL, or null if it is not a sheet.
  static String? csvExportUrl(String raw) {
    final t = raw.trim();
    if (t.isEmpty) return null;
    if (t.contains('docs.google.com/forms')) return null;
    if (t.contains('output=csv') || t.contains('export?format=csv')) return t;

    final published = RegExp(r'/spreadsheets/d/e/([a-zA-Z0-9-_]+)').firstMatch(t);
    if (published != null) {
      return 'https://docs.google.com/spreadsheets/d/e/${published.group(1)}/pub?output=csv';
    }

    final id = RegExp(r'/spreadsheets/d/([a-zA-Z0-9-_]+)').firstMatch(t);
    if (id == null) return null;
    final gid = RegExp(r'[?&#]gid=([0-9]+)').firstMatch(t)?.group(1) ?? '0';
    return 'https://docs.google.com/spreadsheets/d/${id.group(1)}/export?format=csv&gid=$gid';
  }

  static Future<String> fetchCsv(String url) async {
    if (url.contains('docs.google.com/forms')) {
      throw const ValidationException(
        'That is the student form link. Paste the Google Sheet of responses '
        '(Responses → Link to Sheets), not the form URL.',
      );
    }
    final export = csvExportUrl(url) ?? url;
    final uri = Uri.tryParse(export);
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      throw const ValidationException('Paste a Google Sheets or CSV link.');
    }
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.userAgentHeader, 'Friends3HMS/1.0');
      final response = await request.close();
      final body = await utf8.decodeStream(response);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ValidationException(
          'Could not download the sheet (HTTP ${response.statusCode}). '
          'Share it as "Anyone with the link can view", or download the CSV from Google Sheets.',
        );
      }
      if (body.contains('<html') || body.contains('<!DOCTYPE')) {
        throw const ValidationException(
          'Google sent a login page instead of the sheet. '
          'Open the spreadsheet → Share → Anyone with the link → Viewer, then try again. '
          'Or File → Download → Comma Separated Values (.csv).',
        );
      }
      return body;
    } on SocketException {
      throw const ValidationException('No internet connection.');
    } finally {
      client.close(force: true);
    }
  }
}
