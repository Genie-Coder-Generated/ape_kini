import 'package:cross_file/cross_file.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_image.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';

import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

import 'i_builder/i_batch_loss_data_builder.dart';

class BatchLossDataBuilder implements IBatchLossDataBuilder {
  const BatchLossDataBuilder();

  @override
  BatchLossFormData? buildFormData({
    required BatchLossEntity? batchLossEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  }) {
    if (batchLossEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return BatchLossFormData(
      batchLossEntity: batchLossEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  BatchLossDeleteData? buildDeleteData({
    required String? batchLossId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (batchLossId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return BatchLossDeleteData(
      batchLossId: batchLossId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  BatchLossImageData? buildImageData({
    required String? batchLossId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  }) {
    if (batchLossId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return BatchLossImageData(
      batchLossId: batchLossId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  BatchLossDeleteImage? buildDeleteImage({
    required String? batchLossId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (batchLossId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return BatchLossDeleteImage(
      batchLossId: batchLossId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
