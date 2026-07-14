import 'package:cross_file/cross_file.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_image.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';

import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

abstract class IRePaymentDataBuilder {
  /// Builds form data for saving or updating
  RePaymentFormData? buildFormData({
    required RePaymentEntity? rePaymentEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? customerId,
  });

  /// Builds delete request data
  RePaymentDeleteData? buildDeleteData({
    required String? rePaymentId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  });

  /// Builds image upload request data
  RePaymentImageData? buildImageData({
    required String? rePaymentId,
    required XFile? pickedFile,
    required String? shopId,
    required String? customerId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  RePaymentDeleteImage? buildDeleteImage({
    required String? rePaymentId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  });
}
