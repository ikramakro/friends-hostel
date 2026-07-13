import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [AppSettings, BackupRecords])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  /// There is always a single settings row (id = 1 after seeding).
  Future<AppSetting?> getSettings() =>
      (select(appSettings)..limit(1)).getSingleOrNull();

  Stream<AppSetting?> watchSettings() =>
      (select(appSettings)..limit(1)).watchSingleOrNull();

  Future<int> insertSettings(AppSettingsCompanion entry) =>
      into(appSettings).insert(entry);

  Future<int> updateSettings(int id, AppSettingsCompanion entry) =>
      (update(appSettings)..where((t) => t.id.equals(id))).write(entry);

  Future<int> touchLastBackup(int id, DateTime when) =>
      (update(appSettings)..where((t) => t.id.equals(id))).write(
        AppSettingsCompanion(
          lastBackupAt: Value(when),
          updatedAt: Value(DateTime.now()),
        ),
      );

  // --- Backup history ---
  Stream<List<BackupRecord>> watchBackups() => (select(backupRecords)
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<int> addBackup(BackupRecordsCompanion entry) =>
      into(backupRecords).insert(entry);
}
