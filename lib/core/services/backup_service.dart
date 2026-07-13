import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/app_constants.dart';
import '../database/app_database.dart';
import '../utils/formatters.dart';
import 'audit_service.dart';

/// Handles manual database backup, export and restore. The database lives in a
/// single SQLite file, so a backup is a checkpointed copy of that file.
class BackupService {
  BackupService(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<BackupRecord>> watchHistory() => _db.settingsDao.watchBackups();

  Future<Directory> _backupsDir() async {
    final dir = await getApplicationSupportDirectory();
    final backups = Directory(p.join(dir.path, 'backups'));
    if (!backups.existsSync()) backups.createSync(recursive: true);
    return backups;
  }

  String _timestampName() {
    final now = DateTime.now();
    final stamp =
        '${now.year}${_two(now.month)}${_two(now.day)}_${_two(now.hour)}${_two(now.minute)}${_two(now.second)}';
    return 'friends3_hms_$stamp.sqlite';
  }

  String _two(int v) => v.toString().padLeft(2, '0');

  /// Flushes the write-ahead log so the file on disk is a complete snapshot.
  Future<void> _checkpoint() async {
    await _db.customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
  }

  /// Creates a timestamped backup inside the app's managed backups folder and
  /// records it in history. Returns the created record.
  Future<BackupRecord> createBackup() async {
    await _checkpoint();
    final source = await AppDatabase.databaseFile();
    final dir = await _backupsDir();
    final fileName = _timestampName();
    final target = File(p.join(dir.path, fileName));
    await source.copy(target.path);

    final size = await target.length();
    final id = await _db.settingsDao.addBackup(
      BackupRecordsCompanion.insert(
        fileName: fileName,
        filePath: target.path,
        sizeBytes: Value(size),
      ),
    );
    final settings = await _db.settingsDao.getSettings();
    if (settings != null) {
      await _db.settingsDao.touchLastBackup(settings.id, DateTime.now());
    }
    await _audit.log(
      action: 'backup_created',
      entityType: 'Backup',
      entityId: '$id',
      newValue: fileName,
    );
    return (await _db.settingsDao.watchBackups().first)
        .firstWhere((b) => b.id == id);
  }

  /// Exports a copy of the database to a user-chosen location.
  /// Returns the saved path, or null if the user cancelled.
  Future<String?> exportDatabase() async {
    await _checkpoint();
    final source = await AppDatabase.databaseFile();
    final path = await FilePicker.saveFile(
      dialogTitle: 'Export ${AppConstants.shortName} database',
      fileName: _timestampName(),
      bytes: await source.readAsBytes(),
    );
    if (path == null) return null;
    // On some platforms saveFile only returns the path without writing bytes.
    final out = File(path);
    if (!out.existsSync() || await out.length() == 0) {
      await source.copy(path);
    }
    await _audit.log(
      action: 'backup_exported',
      entityType: 'Backup',
      newValue: p.basename(path),
    );
    return path;
  }

  /// Restores the database from a user-chosen `.sqlite` file. The chosen file is
  /// copied over the live database file; the app must be restarted afterwards.
  /// Returns the restored file name, or null if the user cancelled.
  Future<String?> restoreFromFile() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Select a backup to restore',
      type: FileType.custom,
      allowedExtensions: ['sqlite', 'db'],
    );
    final picked = result?.files.singleOrNull?.path;
    if (picked == null) return null;

    // Safety copy of the current database before overwriting.
    await createBackup();
    final target = await AppDatabase.databaseFile();
    await File(picked).copy(target.path);

    await _audit.log(
      action: 'backup_restored',
      entityType: 'Backup',
      newValue: p.basename(picked),
    );
    return p.basename(picked);
  }

  String describeSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  String describeWhen(DateTime when) => Formatters.dateTime(when);
}
