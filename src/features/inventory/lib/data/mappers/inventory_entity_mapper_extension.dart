import 'package:inventory/data/models/inventory_model.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';

extension InventoryModelToEntity on InventoryModel {
  InventoryEntity toEntity() {
    return InventoryEntity(
        productId: productId,
        batchId: batchId,
        binLocation: binLocation,
        currentStock: currentStock,
        reservedStock: reservedStock,
        availableStock: availableStock,
        minStockLevel: minStockLevel,
        reorderQuantity: reorderQuantity,
        branchPrice: branchPrice,
        isLowStock: isLowStock,
        isActive: isActive,
        lastSoldAt: lastSoldAt,
        lastRestockedAt: lastRestockedAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        product: product,
        batch: batch);
  }
}

extension InventoryEntityToModel on InventoryEntity {
  InventoryModel toModel() {
    return InventoryModel(
        productId: productId,
        batchId: batchId,
        binLocation: binLocation,
        currentStock: currentStock,
        reservedStock: reservedStock,
        availableStock: availableStock,
        minStockLevel: minStockLevel,
        reorderQuantity: reorderQuantity,
        branchPrice: branchPrice,
        isLowStock: isLowStock,
        isActive: isActive,
        lastSoldAt: lastSoldAt,
        lastRestockedAt: lastRestockedAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        product: product,
        batch: batch);
  }
}
