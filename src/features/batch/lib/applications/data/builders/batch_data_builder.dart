import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/domain/entities/batch_entity.dart';

import 'i_builder/i_batch_data_builder.dart';

class BatchDataBuilder implements IBatchDataBuilder {
  const BatchDataBuilder();

  @override
  BatchFormData? buildFormData({
    required BatchEntity? batchEntity,
    required String? shopId,
    required String? productId,
  }) {
    if (batchEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return BatchFormData(
      batchEntity: batchEntity,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  BatchDeleteData? buildDeleteData({
    required String? batchId,
    required String? shopId,
    required String? productId,
  }) {
    if (batchId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return BatchDeleteData(
      batchId: batchId,
      shopId: shopId,
      productId: productId,
    );
  }
}
