import 'package:cross_file/cross_file.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_image.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';

import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

abstract class IShopCategoryDataBuilder {
  /// Builds form data for saving or updating
  ShopCategoryFormData? buildFormData({
    required ShopCategoryEntity? shopCategoryEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  ShopCategoryDeleteData? buildDeleteData({
    required String? shopCategoryId,
    String? imgUrl,
  });

  /// Builds image upload request data
  ShopCategoryImageData? buildImageData({
    required String? shopCategoryId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ShopCategoryDeleteImage? buildDeleteImage({
    required String? shopCategoryId,
    String? imgUrl,
  });
}
