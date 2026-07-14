import 'package:batch/data/models/batch_model.dart';
import 'package:batch/domain/entities/batch_entity.dart';

extension BatchModelToEntity on BatchModel {
  BatchEntity toEntity() {
    return BatchEntity(
        productId: productId,
        batchId: batchId,
        purchaseQuantity: purchaseQuantity,
        purchaseCostTotal: purchaseCostTotal,
        vatAmount: vatAmount,
        transportCost: transportCost,
        handlingCost: handlingCost,
        totalCost: totalCost,
        purchaseCostPerUnit: purchaseCostPerUnit,
        baseUnitCost: baseUnitCost,
        purchaseQuantityInBaseUnit: purchaseQuantityInBaseUnit,
        remainingQuantityInBaseUnit: remainingQuantityInBaseUnit,
        expiredDate: expiredDate,
        lastSoldAt: lastSoldAt,
        purchaseAt: purchaseAt,
        purchaseUnit: purchaseUnit);
  }
}

extension BatchEntityToModel on BatchEntity {
  BatchModel toModel() {
    return BatchModel(
        productId: productId,
        batchId: batchId,
        purchaseQuantity: purchaseQuantity,
        purchaseCostTotal: purchaseCostTotal,
        vatAmount: vatAmount,
        transportCost: transportCost,
        handlingCost: handlingCost,
        totalCost: totalCost,
        purchaseCostPerUnit: purchaseCostPerUnit,
        baseUnitCost: baseUnitCost,
        purchaseQuantityInBaseUnit: purchaseQuantityInBaseUnit,
        remainingQuantityInBaseUnit: remainingQuantityInBaseUnit,
        expiredDate: expiredDate,
        lastSoldAt: lastSoldAt,
        purchaseAt: purchaseAt,
        purchaseUnit: purchaseUnit);
  }
}
