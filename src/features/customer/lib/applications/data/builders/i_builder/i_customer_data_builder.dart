import 'package:cross_file/cross_file.dart';
import 'package:customer/applications/data/models/customer_delete_image.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';

import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/domain/entities/customer_entity.dart';

abstract class ICustomerDataBuilder {
  /// Builds form data for saving or updating
  CustomerFormData? buildFormData({
    required CustomerEntity? customerEntity,
    XFile? pickedFile,
    required String? shopId,
  });

  /// Builds delete request data
  CustomerDeleteData? buildDeleteData({
    required String? customerId,
    String? imgUrl,
    required String? shopId,
  });

  /// Builds image upload request data
  CustomerImageData? buildImageData({
    required String? customerId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  CustomerDeleteImage? buildDeleteImage({
    required String? customerId,
    String? imgUrl,
    required String? shopId,
  });
}
