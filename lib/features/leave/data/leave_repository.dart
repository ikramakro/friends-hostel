import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';

/// CRUD + validation for student leave / exit requests.
class LeaveRepository {
  LeaveRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<LeaveLog>> watchAll() => _db.miscDao.watchLeaves();

  Future<void> addLeave({
    required String studentId,
    String? leaveType,
    DateTime? fromDate,
    DateTime? toDate,
    String? reason,
    LeaveStatus status = LeaveStatus.pending,
    String? approvedBy,
    String? remarks,
  }) async {
    if (studentId.trim().isEmpty) {
      throw const ValidationException('Select a student for this request.');
    }
    if (fromDate != null && toDate != null && toDate.isBefore(fromDate)) {
      throw const ValidationException('End date cannot be before start date.');
    }
    final id = await _db.miscDao.addLeave(
      LeaveLogsCompanion.insert(
        studentId: studentId.trim(),
        leaveType: Value(leaveType),
        fromDate: Value(fromDate),
        toDate: Value(toDate),
        reason: Value(reason),
        status: Value(status),
        approvedBy: Value(approvedBy),
        remarks: Value(remarks),
      ),
    );
    await _audit.log(
      action: 'leave_created',
      entityType: 'LeaveLog',
      entityId: '$id',
      newValue: studentId.trim(),
    );
  }

  Future<void> updateLeave(
    LeaveLog existing, {
    required String studentId,
    String? leaveType,
    DateTime? fromDate,
    DateTime? toDate,
    String? reason,
    required LeaveStatus status,
    String? approvedBy,
    String? remarks,
  }) async {
    if (fromDate != null && toDate != null && toDate.isBefore(fromDate)) {
      throw const ValidationException('End date cannot be before start date.');
    }
    await _db.miscDao.updateLeave(
      LeaveLogsCompanion(
        id: Value(existing.id),
        studentId: Value(studentId.trim()),
        leaveType: Value(leaveType),
        fromDate: Value(fromDate),
        toDate: Value(toDate),
        reason: Value(reason),
        status: Value(status),
        approvedBy: Value(approvedBy),
        remarks: Value(remarks),
        createdAt: Value(existing.createdAt),
      ),
    );
    await _audit.log(
      action: 'leave_updated',
      entityType: 'LeaveLog',
      entityId: '${existing.id}',
      oldValue: existing.status.label,
      newValue: status.label,
    );
  }

  Future<void> deleteLeave(LeaveLog leave) async {
    await _db.miscDao.deleteLeave(leave.id);
    await _audit.log(
      action: 'leave_deleted',
      entityType: 'LeaveLog',
      entityId: '${leave.id}',
      oldValue: leave.studentId,
    );
  }
}
