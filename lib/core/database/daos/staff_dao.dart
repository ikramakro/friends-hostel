import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import '../app_database.dart';
import '../tables.dart';

part 'staff_dao.g.dart';

@DriftAccessor(tables: [StaffUsers])
class StaffDao extends DatabaseAccessor<AppDatabase> with _$StaffDaoMixin {
  StaffDao(super.db);

  Stream<List<StaffUser>> watchAll() =>
      (select(staffUsers)..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .watch();

  Future<List<StaffUser>> getAll() => select(staffUsers).get();

  Future<StaffUser?> findById(int id) =>
      (select(staffUsers)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<StaffUser?> findByUsername(String username) =>
      (select(staffUsers)..where((t) => t.username.equals(username)))
          .getSingleOrNull();

  Future<StaffUser?> findByEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return Future<StaffUser?>.value(null);
    return (select(staffUsers)
          ..where((t) => t.email.equals(trimmed))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<bool> usernameExists(String username, {int? excludeId}) async {
    final query = select(staffUsers)
      ..where((t) => t.username.equals(username));
    if (excludeId != null) {
      query.where((t) => t.id.equals(excludeId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  Future<int> countActive() async {
    final count = staffUsers.id.count();
    final query = selectOnly(staffUsers)
      ..addColumns([count])
      ..where(staffUsers.status.equalsValue(UserStatus.active));
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<int> createUser(StaffUsersCompanion entry) =>
      into(staffUsers).insert(entry);

  Future<bool> updateUser(StaffUsersCompanion entry) =>
      update(staffUsers).replace(entry);

  Future<int> setStatus(int id, UserStatus status) =>
      (update(staffUsers)..where((t) => t.id.equals(id))).write(
        StaffUsersCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now()),
        ),
      );
}
