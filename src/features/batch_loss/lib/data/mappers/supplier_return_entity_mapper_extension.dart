import 'package:batch_loss/data/models/supplier_return_model.dart';
import 'package:batch_loss/domain/entities/supplier_return_entity.dart';

extension SupplierReturnModelToEntity on SupplierReturnModel {
  SupplierReturnEntity toEntity() {
    return SupplierReturnEntity(
        returnId: returnId,
        shopId: shopId,
        supplierId: supplierId,
        productId: productId,
        batchId: batchId,
        returnedQuantityInBaseUnit: returnedQuantityInBaseUnit,
        refundAmountExpected: refundAmountExpected,
        returnedAt: returnedAt,
        reason: reason,
        acceptedBySupplier: acceptedBySupplier);
  }
}

extension SupplierReturnEntityToModel on SupplierReturnEntity {
  SupplierReturnModel toModel() {
    return SupplierReturnModel(
        returnId: returnId,
        shopId: shopId,
        supplierId: supplierId,
        productId: productId,
        batchId: batchId,
        returnedQuantityInBaseUnit: returnedQuantityInBaseUnit,
        refundAmountExpected: refundAmountExpected,
        returnedAt: returnedAt,
        reason: reason,
        acceptedBySupplier: acceptedBySupplier);
  }
}
