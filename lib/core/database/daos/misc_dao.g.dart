// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'misc_dao.dart';

// ignore_for_file: type=lint
mixin _$MiscDaoMixin on DatabaseAccessor<AppDatabase> {
  $StudentDocumentsTable get studentDocuments =>
      attachedDatabase.studentDocuments;
  $VisitorLogsTable get visitorLogs => attachedDatabase.visitorLogs;
  $LeaveLogsTable get leaveLogs => attachedDatabase.leaveLogs;
  MiscDaoManager get managers => MiscDaoManager(this);
}

class MiscDaoManager {
  final _$MiscDaoMixin _db;
  MiscDaoManager(this._db);
  $$StudentDocumentsTableTableManager get studentDocuments =>
      $$StudentDocumentsTableTableManager(
        _db.attachedDatabase,
        _db.studentDocuments,
      );
  $$VisitorLogsTableTableManager get visitorLogs =>
      $$VisitorLogsTableTableManager(_db.attachedDatabase, _db.visitorLogs);
  $$LeaveLogsTableTableManager get leaveLogs =>
      $$LeaveLogsTableTableManager(_db.attachedDatabase, _db.leaveLogs);
}
