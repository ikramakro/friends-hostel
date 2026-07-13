import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';

/// CRUD for the visitor check-in / check-out log.
class VisitorRepository {
  VisitorRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<VisitorLog>> watchAll() => _db.miscDao.watchVisitors();

  Future<void> addVisitor({
    required String visitorName,
    String? visitorContact,
    String? studentId,
    String? purpose,
    DateTime? checkInTime,
    String? notes,
  }) async {
    if (visitorName.trim().isEmpty) {
      throw const ValidationException('Visitor name is required.');
    }
    final id = await _db.miscDao.addVisitor(
      VisitorLogsCompanion.insert(
        visitorName: visitorName.trim(),
        visitorContact: Value(visitorContact),
        studentId: Value(studentId),
        purpose: Value(purpose),
        checkInTime: Value(checkInTime ?? DateTime.now()),
        notes: Value(notes),
      ),
    );
    await _audit.log(
      action: 'visitor_checked_in',
      entityType: 'VisitorLog',
      entityId: '$id',
      newValue: visitorName.trim(),
    );
  }

  Future<void> checkOut(VisitorLog visitor) async {
    await _db.miscDao.checkoutVisitor(visitor.id, DateTime.now());
    await _audit.log(
      action: 'visitor_checked_out',
      entityType: 'VisitorLog',
      entityId: '${visitor.id}',
      newValue: visitor.visitorName,
    );
  }

  Future<void> deleteVisitor(VisitorLog visitor) async {
    await _db.miscDao.deleteVisitor(visitor.id);
    await _audit.log(
      action: 'visitor_deleted',
      entityType: 'VisitorLog',
      entityId: '${visitor.id}',
      oldValue: visitor.visitorName,
    );
  }
}
