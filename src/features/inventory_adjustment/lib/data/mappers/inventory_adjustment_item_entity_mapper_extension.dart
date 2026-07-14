import 'package:inventory_adjustment/data/models/inventory_adjustment_item_model.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_item_entity.dart';

extension InventoryAdjustmentItemModelToEntity on InventoryAdjustmentItemModel {
  InventoryAdjustmentItemEntity toEntity() {
    return InventoryAdjustmentItemEntity(
        productId: productId,
        variantId: variantId,
        batchId: batchId,
        productName: productName,
        previousQuantity: previousQuantity,
        adjustedQuantity: adjustedQuantity,
        newQuantity: newQuantity,
        unitCost: unitCost);
  }
}

extension InventoryAdjustmentItemEntityToModel
    on InventoryAdjustmentItemEntity {
  InventoryAdjustmentItemModel toModel() {
    return InventoryAdjustmentItemModel(
        productId: productId,
        variantId: variantId,
        batchId: batchId,
        productName: productName,
        previousQuantity: previousQuantity,
        adjustedQuantity: adjustedQuantity,
        newQuantity: newQuantity,
        unitCost: unitCost);
  }
}
