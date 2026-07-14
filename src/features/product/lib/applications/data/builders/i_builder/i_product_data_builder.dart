import 'package:cross_file/cross_file.dart';
import 'package:product/applications/data/models/product_delete_image.dart';
import 'package:product/applications/data/models/product_image_data.dart';

import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/domain/entities/product_entity.dart';

abstract class IProductDataBuilder {
  /// Builds form data for saving or updating
  ProductFormData? buildFormData({
    required ProductEntity? productEntity,
    XFile? pickedFile,
    required String? shopId,
  });

  /// Builds delete request data
  ProductDeleteData? buildDeleteData({
    required String? productId,
    String? imgUrl,
    required String? shopId,
  });

  /// Builds image upload request data
  ProductImageData? buildImageData({
    required String? productId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ProductDeleteImage? buildDeleteImage({
    required String? productId,
    String? imgUrl,
    required String? shopId,
  });
}
