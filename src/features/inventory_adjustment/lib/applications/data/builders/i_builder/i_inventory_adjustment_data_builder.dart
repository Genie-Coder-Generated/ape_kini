import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

abstract class IInventoryAdjustmentDataBuilder {
  /// Builds form data for saving or updating
  InventoryAdjustmentFormData? buildFormData({
    required InventoryAdjustmentEntity? inventoryAdjustmentEntity,
    required String? shopId,
  });

  /// Builds delete request data
  InventoryAdjustmentDeleteData? buildDeleteData({
    required String? inventoryAdjustmentId,
    required String? shopId,
  });
}
