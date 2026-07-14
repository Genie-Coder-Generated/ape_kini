import 'package:cross_file/cross_file.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_image.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';

import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

abstract class IProductSubCategoryDataBuilder {
  /// Builds form data for saving or updating
  ProductSubCategoryFormData? buildFormData({
    required ProductSubCategoryEntity? productSubCategoryEntity,
    XFile? pickedFile,
    required String? shopCategoryId,
    required String? productCategoryId,
  });

  /// Builds delete request data
  ProductSubCategoryDeleteData? buildDeleteData({
    required String? productSubCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
    required String? productCategoryId,
  });

  /// Builds image upload request data
  ProductSubCategoryImageData? buildImageData({
    required String? productSubCategoryId,
    required XFile? pickedFile,
    required String? shopCategoryId,
    required String? productCategoryId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ProductSubCategoryDeleteImage? buildDeleteImage({
    required String? productSubCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
    required String? productCategoryId,
  });
}
