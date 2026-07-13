import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'inventory_dao.g.dart';

@DriftAccessor(tables: [InventoryItems])
class InventoryDao extends DatabaseAccessor<AppDatabase>
    with _$InventoryDaoMixin {
  InventoryDao(super.db);

  Stream<List<InventoryItem>> watchAll() => (select(inventoryItems)
        ..orderBy([(t) => OrderingTerm(expression: t.itemName)]))
      .watch();

  Future<InventoryItem?> findById(int id) =>
      (select(inventoryItems)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<List<InventoryItem>> forRoom(String roomNo) =>
      (select(inventoryItems)..where((t) => t.assignedRoomNo.equals(roomNo)))
          .get();

  Future<int> createItem(InventoryItemsCompanion entry) =>
      into(inventoryItems).insert(entry);

  Future<bool> updateItem(InventoryItemsCompanion entry) =>
      update(inventoryItems).replace(entry);

  Future<int> deleteItem(int id) =>
      (delete(inventoryItems)..where((t) => t.id.equals(id))).go();
}
