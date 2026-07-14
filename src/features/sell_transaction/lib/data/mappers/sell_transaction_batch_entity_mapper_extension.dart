import 'package:sell_transaction/data/models/sell_transaction_batch_model.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';

extension SellTransactionBatchModelToEntity on SellTransactionBatchModel {
  SellTransactionBatchEntity toEntity() {
    return SellTransactionBatchEntity(
        batchId: batchId,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        batchBaseUnitCost: batchBaseUnitCost);
  }
}

extension SellTransactionBatchEntityToModel on SellTransactionBatchEntity {
  SellTransactionBatchModel toModel() {
    return SellTransactionBatchModel(
        batchId: batchId,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        batchBaseUnitCost: batchBaseUnitCost);
  }
}
