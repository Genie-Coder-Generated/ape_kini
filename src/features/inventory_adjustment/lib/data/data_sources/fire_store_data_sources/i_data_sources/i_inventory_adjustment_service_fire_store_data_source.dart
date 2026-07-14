import 'package:inventory_adjustment/data/models/inventory_adjustment_model.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

abstract class IInventoryAdjustmentServiceFireStoreDataSource {
  Future<String?> saveInventoryAdjustment({
    required InventoryAdjustmentModel inventoryAdjustment,
    required String shopId,
  });

  Future<bool> updateInventoryAdjustment({
    required InventoryAdjustmentModel inventoryAdjustment,
    required String shopId,
  });

  Future<bool> deleteInventoryAdjustment({
    required String inventoryAdjustmentId,
    required String shopId,
  });

  Future<InventoryAdjustmentEntity?> getInventoryAdjustment({
    required String inventoryAdjustmentId,
    required String shopId,
  });

  Stream<List<InventoryAdjustmentEntity>>? getStreamAllInventoryAdjustments({
    required String shopId,
  });
}
