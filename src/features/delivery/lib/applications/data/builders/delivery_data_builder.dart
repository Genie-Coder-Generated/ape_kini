import 'package:cross_file/cross_file.dart';
import 'package:delivery/applications/data/models/delivery_delete_image.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';

import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

import 'i_builder/i_delivery_data_builder.dart';

class DeliveryDataBuilder implements IDeliveryDataBuilder {
  const DeliveryDataBuilder();

  @override
  DeliveryFormData? buildFormData({
    required DeliveryEntity? deliveryEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  }) {
    if (deliveryEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return DeliveryFormData(
      deliveryEntity: deliveryEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  DeliveryDeleteData? buildDeleteData({
    required String? deliveryId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (deliveryId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return DeliveryDeleteData(
      deliveryId: deliveryId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  DeliveryImageData? buildImageData({
    required String? deliveryId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  }) {
    if (deliveryId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return DeliveryImageData(
      deliveryId: deliveryId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  DeliveryDeleteImage? buildDeleteImage({
    required String? deliveryId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (deliveryId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return DeliveryDeleteImage(
      deliveryId: deliveryId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
