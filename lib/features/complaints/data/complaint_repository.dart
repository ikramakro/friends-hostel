import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/id_generator.dart';

/// CRUD + validation for complaints / maintenance tickets.
class ComplaintRepository {
  ComplaintRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<Complaint>> watchAll() => _db.complaintsDao.watchAll();

  Future<void> addComplaint({
    required String title,
    String? description,
    String? studentId,
    String? roomNo,
    ComplaintPriority priority = ComplaintPriority.medium,
    String? assignedTo,
  }) async {
    if (title.trim().isEmpty) {
      throw const ValidationException('A complaint title is required.');
    }
    final count = (await _db.complaintsDao.watchAll().first).length;
    final id = await _db.complaintsDao.createComplaint(
      ComplaintsCompanion.insert(
        complaintId: IdGenerator.complaint(count + 1),
        title: title.trim(),
        description: Value(description),
        studentId: Value(studentId),
        roomNo: Value(roomNo),
        priority: Value(priority),
        assignedTo: Value(assignedTo),
        status: const Value(ComplaintStatus.open),
      ),
    );
    await _audit.log(
      action: 'complaint_created',
      entityType: 'Complaint',
      entityId: '$id',
      newValue: title.trim(),
    );
  }

  Future<void> updateComplaint(
    Complaint existing, {
    required String title,
    String? description,
    String? studentId,
    String? roomNo,
    required ComplaintPriority priority,
    required ComplaintStatus status,
    String? assignedTo,
    String? remarks,
  }) async {
    if (title.trim().isEmpty) {
      throw const ValidationException('A complaint title is required.');
    }
    final resolved = status == ComplaintStatus.resolved ||
        status == ComplaintStatus.closed;
    await _db.complaintsDao.updateComplaint(
      ComplaintsCompanion(
        id: Value(existing.id),
        complaintId: Value(existing.complaintId),
        title: Value(title.trim()),
        description: Value(description),
        studentId: Value(studentId),
        roomNo: Value(roomNo),
        priority: Value(priority),
        status: Value(status),
        assignedTo: Value(assignedTo),
        remarks: Value(remarks),
        createdAt: Value(existing.createdAt),
        resolvedAt: Value(resolved ? (existing.resolvedAt ?? DateTime.now()) : null),
      ),
    );
    await _audit.log(
      action: 'complaint_updated',
      entityType: 'Complaint',
      entityId: existing.complaintId,
      oldValue: existing.status.label,
      newValue: status.label,
    );
  }

  Future<void> deleteComplaint(Complaint complaint) async {
    await _db.complaintsDao.deleteComplaint(complaint.id);
    await _audit.log(
      action: 'complaint_deleted',
      entityType: 'Complaint',
      entityId: complaint.complaintId,
      oldValue: complaint.title,
    );
  }
}
