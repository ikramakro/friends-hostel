import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/room_order.dart';
import '../../../core/utils/system_file_opener.dart';

/// Permanent student register (admission log) as a CSV file.
class StudentRegisterExporter {
  const StudentRegisterExporter();

  static const headers = [
    'Student ID',
    'Name',
    'Father Name',
    'CNIC',
    'Mobile',
    'Guardian Contact',
    'Room',
    'Bed',
    'Date of Admission',
    'Permanent Address',
    'Present Address',
    'Institution',
    'Education Type',
    'Semester',
    'Nationality',
    'Monthly Rent',
    'Food Fee',
    'Security Deposit',
    'Status',
    'Remarks',
  ];

  List<List<String>> rowsFor(List<Student> students) {
    final ordered = [...students];
    RoomOrder.sortStudents(ordered);
    return [
      headers,
      for (final s in ordered)
        [
          s.studentId,
          s.name,
          s.fatherName ?? '',
          s.cnic ?? '',
          s.contact ?? '',
          s.guardianContact ?? '',
          s.roomNo ?? '',
          s.bedNo ?? '',
          Formatters.date(s.joiningDate),
          s.address ?? '',
          s.presentAddress ?? '',
          s.institution ?? '',
          s.educationType ?? '',
          s.semester ?? '',
          s.nationality ?? '',
          s.monthlyRent.toStringAsFixed(0),
          s.foodFee.toStringAsFixed(0),
          s.securityDeposit.toStringAsFixed(0),
          s.status.label,
          s.notes ?? '',
        ],
    ];
  }

  String toCsv(List<Student> students) =>
      Csv(addBom: true).encode(rowsFor(students));

  /// Writes the register and opens it. Returns the path, or null if cancelled.
  Future<String?> save(List<Student> students) async {
    final bytes = Uint8List.fromList(utf8.encode(toCsv(students)));
    const fileName = 'student_register.csv';
    String? path;
    var pickerFailed = false;
    try {
      path = await FilePicker.saveFile(
        dialogTitle: 'Save student register',
        fileName: fileName,
        bytes: bytes,
        type: FileType.custom,
        allowedExtensions: const ['csv'],
      );
    } catch (_) {
      pickerFailed = true;
    }
    if (path == null && pickerFailed) {
      final dir = await getDownloadsDirectory() ??
          await getApplicationDocumentsDirectory();
      path = p.join(dir.path, fileName);
    }
    if (path == null) return null;
    if (!path.toLowerCase().endsWith('.csv')) path = '$path.csv';
    final out = File(path);
    await out.parent.create(recursive: true);
    await out.writeAsBytes(bytes, flush: true);
    await SystemFileOpener.open(out.path);
    return out.path;
  }
}
