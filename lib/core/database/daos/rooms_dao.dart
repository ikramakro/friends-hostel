import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'rooms_dao.g.dart';

@DriftAccessor(tables: [Rooms])
class RoomsDao extends DatabaseAccessor<AppDatabase> with _$RoomsDaoMixin {
  RoomsDao(super.db);

  Future<List<Room>> getAll() =>
      (select(rooms)..orderBy([(t) => OrderingTerm(expression: t.roomNo)]))
          .get();

  Stream<List<Room>> watchAll() =>
      (select(rooms)..orderBy([(t) => OrderingTerm(expression: t.roomNo)]))
          .watch();

  Future<Room?> findById(int id) =>
      (select(rooms)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<Room?> findByRoomNo(String roomNo) =>
      (select(rooms)..where((t) => t.roomNo.equals(roomNo))).getSingleOrNull();

  Future<bool> roomNoExists(String roomNo, {int? excludeId}) async {
    final query = select(rooms)..where((t) => t.roomNo.equals(roomNo));
    if (excludeId != null) {
      query.where((t) => t.id.equals(excludeId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  Future<int> createRoom(RoomsCompanion entry) => into(rooms).insert(entry);

  Future<bool> updateRoom(Insertable<Room> entry) =>
      update(rooms).replace(entry);

  Future<int> deleteRoom(int id) =>
      (delete(rooms)..where((t) => t.id.equals(id))).go();

  Future<int> countAll() async {
    final count = rooms.id.count();
    final query = selectOnly(rooms)..addColumns([count]);
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<int> totalBeds() async {
    final sum = rooms.totalBeds.sum();
    final query = selectOnly(rooms)..addColumns([sum]);
    return (await query.getSingle()).read(sum) ?? 0;
  }
}
