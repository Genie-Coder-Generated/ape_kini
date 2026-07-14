import 'package:cross_file/cross_file.dart';
import 'package:delivery/applications/data/models/delivery_delete_image.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';

import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

abstract class IDeliveryDataBuilder {
  /// Builds form data for saving or updating
  DeliveryFormData? buildFormData({
    required DeliveryEntity? deliveryEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  DeliveryDeleteData? buildDeleteData({
    required String? deliveryId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });

  /// Builds image upload request data
  DeliveryImageData? buildImageData({
    required String? deliveryId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  DeliveryDeleteImage? buildDeleteImage({
    required String? deliveryId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });
}
