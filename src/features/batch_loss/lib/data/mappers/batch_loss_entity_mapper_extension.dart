import 'package:batch_loss/data/models/batch_loss_model.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

extension BatchLossModelToEntity on BatchLossModel {
  BatchLossEntity toEntity() {
    return BatchLossEntity(
        productId: productId,
        variantId: variantId,
        batchId: batchId,
        supplierId: supplierId,
        id: id,
        supplierImgUrl: supplierImgUrl,
        supplierPhone: supplierPhone,
        quantityInBaseUnit: quantityInBaseUnit,
        purchaseCost: purchaseCost,
        refundAmount: refundAmount,
        lossAmount: lossAmount,
        isReturnable: isReturnable,
        expiredAt: expiredAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        batchLossReason: batchLossReason,
        batchLossStatus: batchLossStatus,
        note: note,
        supplierName: supplierName);
  }
}

extension BatchLossEntityToModel on BatchLossEntity {
  BatchLossModel toModel() {
    return BatchLossModel(
        productId: productId,
        variantId: variantId,
        batchId: batchId,
        supplierId: supplierId,
        id: id,
        supplierImgUrl: supplierImgUrl,
        supplierPhone: supplierPhone,
        quantityInBaseUnit: quantityInBaseUnit,
        purchaseCost: purchaseCost,
        refundAmount: refundAmount,
        lossAmount: lossAmount,
        isReturnable: isReturnable,
        expiredAt: expiredAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        batchLossReason: batchLossReason,
        batchLossStatus: batchLossStatus,
        note: note,
        supplierName: supplierName);
  }
}
