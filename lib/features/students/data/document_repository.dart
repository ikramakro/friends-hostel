import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';

/// Manages scanned/attached student documents. The picked file is copied into
/// the app's managed storage (never stored as a BLOB) and only its path is
/// persisted, per the schema design.
class DocumentRepository {
  DocumentRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Future<List<StudentDocument>> forStudent(String studentId) =>
      _db.miscDao.documentsFor(studentId);

  Future<Directory> _docsDir(String studentId) async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'documents', studentId));
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  /// Opens a picker, copies the chosen file into managed storage and records
  /// it. Returns false if the user cancelled.
  Future<bool> pickAndAdd({
    required String studentId,
    required DocumentType type,
    String? notes,
  }) async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Select a document for the student',
    );
    final sourcePath = result?.files.singleOrNull?.path;
    if (sourcePath == null) return false;

    final dir = await _docsDir(studentId);
    final original = p.basename(sourcePath);
    final stamped =
        '${DateTime.now().millisecondsSinceEpoch}_$original';
    final target = File(p.join(dir.path, stamped));
    await File(sourcePath).copy(target.path);

    final id = await _db.miscDao.addDocument(
      StudentDocumentsCompanion.insert(
        studentId: studentId,
        documentType: type,
        fileName: original,
        filePath: target.path,
        notes: Value(notes),
      ),
    );
    await _audit.log(
      action: 'document_added',
      entityType: 'StudentDocument',
      entityId: '$id',
      newValue: '$studentId · ${type.label}',
    );
    return true;
  }

  Future<void> delete(StudentDocument doc) async {
    // Best-effort removal of the managed copy; ignore if already gone.
    try {
      final file = File(doc.filePath);
      if (file.existsSync()) file.deleteSync();
    } catch (_) {
      // Non-fatal: the DB row is still removed below.
    }
    await _db.miscDao.deleteDocument(doc.id);
    await _audit.log(
      action: 'document_deleted',
      entityType: 'StudentDocument',
      entityId: '${doc.id}',
      oldValue: doc.fileName,
    );
  }

  /// Guards against a missing document type selection in the UI.
  void requireType(DocumentType? type) {
    if (type == null) {
      throw const ValidationException('Choose a document type.');
    }
  }
}
