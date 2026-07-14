import 'package:batch/domain/entities/batch_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<BatchEntity> searchBatchs({
  required List<BatchEntity> allBatchs,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allBatchs;
  }

  return allBatchs.filter([
    (batch) => batch.productId,
    (batch) => batch.batchId,
  ], query);
}
