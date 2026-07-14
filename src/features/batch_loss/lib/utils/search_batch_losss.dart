import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<BatchLossEntity> searchBatchLosss({
  required List<BatchLossEntity> allBatchLosss,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allBatchLosss;
  }

  return allBatchLosss.filter([
    (batchLoss) => batchLoss.productId,
    (batchLoss) => batchLoss.variantId,
    (batchLoss) => batchLoss.batchId,
    (batchLoss) => batchLoss.supplierId,
    (batchLoss) => batchLoss.id,
    (batchLoss) => batchLoss.supplierImgUrl,
    (batchLoss) => batchLoss.supplierPhone,
    (batchLoss) => batchLoss.note,
    (batchLoss) => batchLoss.supplierName,
  ], query);
}
