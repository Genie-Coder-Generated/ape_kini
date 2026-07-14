import 'package:cross_file/cross_file.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_image.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';

import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

import 'i_builder/i_re_payment_data_builder.dart';

class RePaymentDataBuilder implements IRePaymentDataBuilder {
  const RePaymentDataBuilder();

  @override
  RePaymentFormData? buildFormData({
    required RePaymentEntity? rePaymentEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? customerId,
  }) {
    if (rePaymentEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return RePaymentFormData(
      rePaymentEntity: rePaymentEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  RePaymentDeleteData? buildDeleteData({
    required String? rePaymentId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  }) {
    if (rePaymentId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return RePaymentDeleteData(
      rePaymentId: rePaymentId,
      imgUrl: imgUrl,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  RePaymentImageData? buildImageData({
    required String? rePaymentId,
    required XFile? pickedFile,
    required String? shopId,
    required String? customerId,
    void Function(double progress)? onProgress,
  }) {
    if (rePaymentId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return RePaymentImageData(
      rePaymentId: rePaymentId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      customerId: customerId,
    );
  }

  @override
  RePaymentDeleteImage? buildDeleteImage({
    required String? rePaymentId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  }) {
    if (rePaymentId == null ||
        shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      return null;
    }

    return RePaymentDeleteImage(
      rePaymentId: rePaymentId,
      imgUrl: imgUrl,
      shopId: shopId,
      customerId: customerId,
    );
  }
}
