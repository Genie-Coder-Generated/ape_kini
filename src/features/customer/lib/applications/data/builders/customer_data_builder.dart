import 'package:cross_file/cross_file.dart';
import 'package:customer/applications/data/models/customer_delete_image.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';

import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/domain/entities/customer_entity.dart';

import 'i_builder/i_customer_data_builder.dart';

class CustomerDataBuilder implements ICustomerDataBuilder {
  const CustomerDataBuilder();

  @override
  CustomerFormData? buildFormData({
    required CustomerEntity? customerEntity,
    XFile? pickedFile,
    required String? shopId,
  }) {
    if (customerEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return CustomerFormData(
      customerEntity: customerEntity,
      pickedFile: pickedFile,
      shopId: shopId,
    );
  }

  @override
  CustomerDeleteData? buildDeleteData({
    required String? customerId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (customerId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return CustomerDeleteData(
      customerId: customerId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }

  @override
  CustomerImageData? buildImageData({
    required String? customerId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  }) {
    if (customerId == null ||
        shopId == null ||
        shopId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return CustomerImageData(
      customerId: customerId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
    );
  }

  @override
  CustomerDeleteImage? buildDeleteImage({
    required String? customerId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (customerId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return CustomerDeleteImage(
      customerId: customerId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }
}
