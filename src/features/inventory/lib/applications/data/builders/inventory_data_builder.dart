import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';

import 'i_builder/i_inventory_data_builder.dart';

class InventoryDataBuilder implements IInventoryDataBuilder {
  const InventoryDataBuilder();

  @override
  InventoryFormData? buildFormData({
    required InventoryEntity? inventoryEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (inventoryEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return InventoryFormData(
      inventoryEntity: inventoryEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  InventoryDeleteData? buildDeleteData({
    required String? inventoryId,
    required String? shopId,
    required String? branchId,
  }) {
    if (inventoryId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return InventoryDeleteData(
      inventoryId: inventoryId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
