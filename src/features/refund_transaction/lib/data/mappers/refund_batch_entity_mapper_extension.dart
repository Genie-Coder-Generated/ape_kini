import 'package:refund_transaction/data/models/refund_batch_model.dart';
import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';

extension RefundBatchModelToEntity on RefundBatchModel {
  RefundBatchEntity toEntity() {
    return RefundBatchEntity(
        batchId: batchId,
        quantityInBaseUnit: quantityInBaseUnit,
        batchBaseUnitCost: batchBaseUnitCost);
  }
}

extension RefundBatchEntityToModel on RefundBatchEntity {
  RefundBatchModel toModel() {
    return RefundBatchModel(
        batchId: batchId,
        quantityInBaseUnit: quantityInBaseUnit,
        batchBaseUnitCost: batchBaseUnitCost);
  }
}
