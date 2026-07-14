import 'package:cross_file/cross_file.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_image.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';

import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

abstract class IBatchLossDataBuilder {
  /// Builds form data for saving or updating
  BatchLossFormData? buildFormData({
    required BatchLossEntity? batchLossEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  BatchLossDeleteData? buildDeleteData({
    required String? batchLossId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });

  /// Builds image upload request data
  BatchLossImageData? buildImageData({
    required String? batchLossId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  BatchLossDeleteImage? buildDeleteImage({
    required String? batchLossId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });
}
