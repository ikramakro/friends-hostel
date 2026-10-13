import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/core/constants/app_constants.dart';
import 'package:friends3_hms/core/errors/app_exception.dart';
import 'package:friends3_hms/core/services/google_form_intake.dart';

void main() {
  test('builds a CSV export URL from a Google Sheets link', () {
    expect(
      GoogleFormIntake.csvExportUrl(
        'https://docs.google.com/spreadsheets/d/ABC123xyz/edit#gid=42',
      ),
      'https://docs.google.com/spreadsheets/d/ABC123xyz/export?format=csv&gid=42',
    );
    expect(
      GoogleFormIntake.csvExportUrl(
        'https://docs.google.com/spreadsheets/d/e/2PACX-abc/pubhtml',
      ),
      'https://docs.google.com/spreadsheets/d/e/2PACX-abc/pub?output=csv',
    );
    expect(
      GoogleFormIntake.csvExportUrl(
        'https://docs.google.com/spreadsheets/d/ABC/export?format=csv&gid=0',
      ),
      'https://docs.google.com/spreadsheets/d/ABC/export?format=csv&gid=0',
    );
    expect(GoogleFormIntake.csvExportUrl('not a sheet'), isNull);
    expect(
      GoogleFormIntake.csvExportUrl(GoogleFormIntake.publishedFormUrl),
      isNull,
    );
    expect(
      GoogleFormIntake.csvExportUrl(GoogleFormIntake.publishedSheetUrl),
      'https://docs.google.com/spreadsheets/d/1jZIA5xpmgM2f2Wr7--ScoCJorNXYSe2ge7CV-k1bBOA/export?format=csv&gid=1531176032',
    );
  });

  test('Apps Script includes the hostel name and linked sheet', () {
    final script = GoogleFormIntake.appsScript(hostelName: "FRIEND'S BOYS Hostel-II");
    expect(script, contains("FRIEND'S BOYS Hostel-II"));
    expect(script, contains('FormApp.create'));
    expect(script, contains('setDestination'));
    expect(script, contains('Full Name'));
    expect(script, contains('Mobile'));
    expect(script, contains('Room No'));
    expect(script, contains('Education Type'));
    expect(script, contains('MDCAT'));
    expect(script, contains('FSC 1st'));
    expect(script, contains('University'));
    expect(script, contains('Semester'));
    expect(script, contains('1st Sem'));
    expect(script, contains('10th Sem'));
    expect(script, contains('createChoice'));
  });

  test('parses education type and semester labels', () {
    expect(EducationCatalog.parseType('universty'), 'University');
    expect(EducationCatalog.parseType('FSc 1st'), 'FSC 1st');
    expect(EducationCatalog.parseType('MDCAT'), 'MDCAT');
    expect(EducationCatalog.parseSemester('3'), '3rd Sem');
    expect(EducationCatalog.parseSemester('10th Sem'), '10th Sem');
    expect(EducationCatalog.isUniversity('University'), isTrue);
    expect(EducationCatalog.isUniversity('MDCAT'), isFalse);
  });

  test('rejects the student form URL as a sheet', () async {
    expect(
      () => GoogleFormIntake.fetchCsv(GoogleFormIntake.publishedFormUrl),
      throwsA(isA<ValidationException>()),
    );
  });
}
