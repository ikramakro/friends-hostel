import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';

/// Reads/writes the single application settings row.
class SettingsRepository {
  SettingsRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<AppSetting?> watch() => _db.settingsDao.watchSettings();

  Future<AppSetting?> get() => _db.settingsDao.getSettings();

  Future<void> update({
    required String hostelName,
    String? hostelAddress,
    String? hostelContact,
    required double defaultRent,
    required double defaultFoodFee,
    required double defaultSecurityDeposit,
    required int defaultBedsPerRoom,
    required String receiptPrefix,
    required String currencySymbol,
    required bool backupReminderEnabled,
  }) async {
    if (hostelName.trim().isEmpty) {
      throw const ValidationException('Hostel name is required.');
    }
    if (receiptPrefix.trim().isEmpty) {
      throw const ValidationException('Receipt prefix is required.');
    }
    if (defaultRent < 0 ||
        defaultFoodFee < 0 ||
        defaultSecurityDeposit < 0) {
      throw const ValidationException('Default fees cannot be negative.');
    }
    if (defaultBedsPerRoom <= 0) {
      throw const ValidationException('Beds per room must be at least 1.');
    }
    final current = await _db.settingsDao.getSettings();
    if (current == null) return;
    await _db.settingsDao.updateSettings(
      current.id,
      AppSettingsCompanion(
        hostelName: Value(hostelName.trim()),
        hostelAddress: Value(hostelAddress?.trim().isEmpty == true
            ? null
            : hostelAddress?.trim()),
        hostelContact: Value(hostelContact?.trim().isEmpty == true
            ? null
            : hostelContact?.trim()),
        defaultRent: Value(defaultRent),
        defaultFoodFee: Value(defaultFoodFee),
        defaultSecurityDeposit: Value(defaultSecurityDeposit),
        defaultBedsPerRoom: Value(defaultBedsPerRoom),
        receiptPrefix: Value(receiptPrefix.trim()),
        currencySymbol: Value(currencySymbol.trim()),
        backupReminderEnabled: Value(backupReminderEnabled),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await _audit.log(
      action: 'settings_changed',
      entityType: 'Settings',
      entityId: '${current.id}',
      newValue: hostelName.trim(),
    );
  }
}
