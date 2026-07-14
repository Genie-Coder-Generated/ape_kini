import 'package:inventory_adjustment/data/models/inventory_adjustment_model.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

extension InventoryAdjustmentModelToEntity on InventoryAdjustmentModel {
  InventoryAdjustmentEntity toEntity() {
    return InventoryAdjustmentEntity(
        id: id,
        variantName: variantName,
        batchNumber: batchNumber,
        previousQuantity: previousQuantity,
        adjustedQuantity: adjustedQuantity,
        newQuantity: newQuantity,
        unitCost: unitCost,
        totalValue: totalValue,
        createdAt: createdAt,
        product: product,
        adjustedBy: adjustedBy,
        adjustmentType: adjustmentType,
        reason: reason,
        notes: notes);
  }
}

extension InventoryAdjustmentEntityToModel on InventoryAdjustmentEntity {
  InventoryAdjustmentModel toModel() {
    return InventoryAdjustmentModel(
        id: id,
        variantName: variantName,
        batchNumber: batchNumber,
        previousQuantity: previousQuantity,
        adjustedQuantity: adjustedQuantity,
        newQuantity: newQuantity,
        unitCost: unitCost,
        totalValue: totalValue,
        createdAt: createdAt,
        product: product,
        adjustedBy: adjustedBy,
        adjustmentType: adjustmentType,
        reason: reason,
        notes: notes);
  }
}
