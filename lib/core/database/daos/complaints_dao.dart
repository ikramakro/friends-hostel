import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import '../app_database.dart';
import '../tables.dart';

part 'complaints_dao.g.dart';

@DriftAccessor(tables: [Complaints])
class ComplaintsDao extends DatabaseAccessor<AppDatabase>
    with _$ComplaintsDaoMixin {
  ComplaintsDao(super.db);

  Stream<List<Complaint>> watchAll() => (select(complaints)
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
        ]))
      .watch();

  Future<Complaint?> findById(int id) =>
      (select(complaints)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Complaint>> forRoom(String roomNo) =>
      (select(complaints)..where((t) => t.roomNo.equals(roomNo))).get();

  Future<int> countOpen() async {
    final count = complaints.id.count();
    final query = selectOnly(complaints)
      ..addColumns([count])
      ..where(complaints.status.equalsValue(ComplaintStatus.open) |
          complaints.status.equalsValue(ComplaintStatus.inProgress));
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<int> createComplaint(ComplaintsCompanion entry) =>
      into(complaints).insert(entry);

  Future<bool> updateComplaint(ComplaintsCompanion entry) =>
      update(complaints).replace(entry);

  Future<int> deleteComplaint(int id) =>
      (delete(complaints)..where((t) => t.id.equals(id))).go();
}
