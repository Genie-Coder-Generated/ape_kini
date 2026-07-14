import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';

abstract class IInventoryDataBuilder {
  /// Builds form data for saving or updating
  InventoryFormData? buildFormData({
    required InventoryEntity? inventoryEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  InventoryDeleteData? buildDeleteData({
    required String? inventoryId,
    required String? shopId,
    required String? branchId,
  });
}
