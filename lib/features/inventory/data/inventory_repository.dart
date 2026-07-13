import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/utils/id_generator.dart';

/// CRUD + validation for hostel inventory / assets.
class InventoryRepository {
  InventoryRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<InventoryItem>> watchAll() => _db.inventoryDao.watchAll();

  Future<void> addItem({
    required String itemName,
    required String category,
    int quantity = 1,
    AssetCondition condition = AssetCondition.good,
    String? assignedRoomNo,
    DateTime? purchaseDate,
    double? purchasePrice,
    String? notes,
  }) async {
    if (itemName.trim().isEmpty) {
      throw const ValidationException('Item name is required.');
    }
    if (quantity < 0) {
      throw const ValidationException('Quantity cannot be negative.');
    }
    final count = (await _db.inventoryDao.watchAll().first).length;
    final id = await _db.inventoryDao.createItem(
      InventoryItemsCompanion.insert(
        itemId: IdGenerator.inventory(count + 1),
        itemName: itemName.trim(),
        category: category,
        quantity: Value(quantity),
        condition: Value(condition),
        assignedRoomNo: Value(assignedRoomNo),
        purchaseDate: Value(purchaseDate),
        purchasePrice: Value(purchasePrice),
        notes: Value(notes),
      ),
    );
    await _audit.log(
      action: 'inventory_added',
      entityType: 'Inventory',
      entityId: '$id',
      newValue: itemName.trim(),
    );
  }

  Future<void> updateItem(
    InventoryItem existing, {
    required String itemName,
    required String category,
    required int quantity,
    required AssetCondition condition,
    String? assignedRoomNo,
    DateTime? purchaseDate,
    double? purchasePrice,
    String? notes,
  }) async {
    if (itemName.trim().isEmpty) {
      throw const ValidationException('Item name is required.');
    }
    await _db.inventoryDao.updateItem(
      InventoryItemsCompanion(
        id: Value(existing.id),
        itemId: Value(existing.itemId),
        itemName: Value(itemName.trim()),
        category: Value(category),
        quantity: Value(quantity),
        condition: Value(condition),
        assignedRoomNo: Value(assignedRoomNo),
        purchaseDate: Value(purchaseDate),
        purchasePrice: Value(purchasePrice),
        notes: Value(notes),
        createdAt: Value(existing.createdAt),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await _audit.log(
      action: 'inventory_updated',
      entityType: 'Inventory',
      entityId: existing.itemId,
      newValue: itemName.trim(),
    );
  }

  Future<void> deleteItem(InventoryItem item) async {
    await _db.inventoryDao.deleteItem(item.id);
    await _audit.log(
      action: 'inventory_deleted',
      entityType: 'Inventory',
      entityId: item.itemId,
      oldValue: item.itemName,
    );
  }
}
