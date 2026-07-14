import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

import 'i_builder/i_inventory_adjustment_data_builder.dart';

class InventoryAdjustmentDataBuilder
    implements IInventoryAdjustmentDataBuilder {
  const InventoryAdjustmentDataBuilder();

  @override
  InventoryAdjustmentFormData? buildFormData({
    required InventoryAdjustmentEntity? inventoryAdjustmentEntity,
    required String? shopId,
  }) {
    if (inventoryAdjustmentEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return InventoryAdjustmentFormData(
      inventoryAdjustmentEntity: inventoryAdjustmentEntity,
      shopId: shopId,
    );
  }

  @override
  InventoryAdjustmentDeleteData? buildDeleteData({
    required String? inventoryAdjustmentId,
    required String? shopId,
  }) {
    if (inventoryAdjustmentId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return InventoryAdjustmentDeleteData(
      inventoryAdjustmentId: inventoryAdjustmentId,
      shopId: shopId,
    );
  }
}
