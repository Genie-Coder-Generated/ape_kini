import 'package:cross_file/cross_file.dart';
import 'package:product_category/applications/data/models/product_category_delete_image.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';

import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

abstract class IProductCategoryDataBuilder {
  /// Builds form data for saving or updating
  ProductCategoryFormData? buildFormData({
    required ProductCategoryEntity? productCategoryEntity,
    XFile? pickedFile,
    required String? shopCategoryId,
  });

  /// Builds delete request data
  ProductCategoryDeleteData? buildDeleteData({
    required String? productCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
  });

  /// Builds image upload request data
  ProductCategoryImageData? buildImageData({
    required String? productCategoryId,
    required XFile? pickedFile,
    required String? shopCategoryId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ProductCategoryDeleteImage? buildDeleteImage({
    required String? productCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
  });
}
