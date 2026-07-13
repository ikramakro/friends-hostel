import 'package:drift/drift.dart';

import '../database/app_database.dart';
import 'session.dart';

/// Thin wrapper around [AuditDao] that records important state changes.
///
/// Business repositories call this after a successful mutation so the audit
/// trail stays complete without scattering insert logic everywhere. When no
/// explicit user is supplied it attributes the action to the signed-in user
/// held in [AppSession].
class AuditService {
  AuditService(this._db);

  final AppDatabase _db;

  Future<void> log({
    required String action,
    required String entityType,
    String? entityId,
    String? oldValue,
    String? newValue,
    int? userId,
    String? userName,
  }) {
    return _db.auditDao.record(
      AuditLogsCompanion.insert(
        action: action,
        entityType: entityType,
        entityId: Value(entityId),
        oldValue: Value(oldValue),
        newValue: Value(newValue),
        userId: Value(userId ?? AppSession.currentUserId),
        userName: Value(userName ?? AppSession.currentUserName),
      ),
    );
  }
}
