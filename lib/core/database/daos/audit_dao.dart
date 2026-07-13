import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'audit_dao.g.dart';

@DriftAccessor(tables: [AuditLogs])
class AuditDao extends DatabaseAccessor<AppDatabase> with _$AuditDaoMixin {
  AuditDao(super.db);

  Stream<List<AuditLog>> watchAll() => (select(auditLogs)
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<List<AuditLog>> recent({int limit = 100}) => (select(auditLogs)
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ])
        ..limit(limit))
      .get();

  Future<int> record(AuditLogsCompanion entry) =>
      into(auditLogs).insert(entry);
}
