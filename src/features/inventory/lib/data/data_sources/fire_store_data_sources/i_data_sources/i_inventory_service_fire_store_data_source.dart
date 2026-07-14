import 'package:inventory/data/models/inventory_model.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';

abstract class IInventoryServiceFireStoreDataSource {
  Future<String?> saveInventory({
    required InventoryModel inventory,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateInventory({
    required InventoryModel inventory,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteInventory({
    required String inventoryId,
    required String shopId,
    required String branchId,
  });

  Future<InventoryEntity?> getInventory({
    required String inventoryId,
    required String shopId,
    required String branchId,
  });

  Stream<List<InventoryEntity>>? getStreamAllInventories({
    required String shopId,
    required String branchId,
  });
}
