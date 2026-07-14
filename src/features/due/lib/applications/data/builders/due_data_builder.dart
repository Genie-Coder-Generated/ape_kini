import 'package:cross_file/cross_file.dart';
import 'package:due/applications/data/models/due_delete_image.dart';
import 'package:due/applications/data/models/due_image_data.dart';

import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/domain/entities/due_entity.dart';

import 'i_builder/i_due_data_builder.dart';

class DueDataBuilder implements IDueDataBuilder {
  const DueDataBuilder();

  @override
  DueFormData? buildFormData({
    required DueEntity? dueEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? customerId,
  }) {
    if (dueEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return DueFormData(
      dueEntity: dueEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  DueDeleteData? buildDeleteData({
    required String? dueId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  }) {
    if (dueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return DueDeleteData(
      dueId: dueId,
      imgUrl: imgUrl,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  DueImageData? buildImageData({
    required String? dueId,
    required XFile? pickedFile,
    required String? shopId,
    required String? customerId,
    void Function(double progress)? onProgress,
  }) {
    if (dueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return DueImageData(
      dueId: dueId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  DueDeleteImage? buildDeleteImage({
    required String? dueId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  }) {
    if (dueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return DueDeleteImage(
      dueId: dueId,
      imgUrl: imgUrl,
      shopId: shopId,
      customerId: customerId,
    );
  }
}
