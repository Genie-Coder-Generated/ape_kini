import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/domain/entities/batch_entity.dart';

abstract class IBatchDataBuilder {
  /// Builds form data for saving or updating
  BatchFormData? buildFormData({
    required BatchEntity? batchEntity,
    required String? shopId,
    required String? productId,
  });

  /// Builds delete request data
  BatchDeleteData? buildDeleteData({
    required String? batchId,
    required String? shopId,
    required String? productId,
  });
}
