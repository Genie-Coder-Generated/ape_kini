import 'package:cross_file/cross_file.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_image.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';

import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'i_builder/i_shop_category_data_builder.dart';

class ShopCategoryDataBuilder implements IShopCategoryDataBuilder {
  const ShopCategoryDataBuilder();

  @override
  ShopCategoryFormData? buildFormData({
    required ShopCategoryEntity? shopCategoryEntity,
    XFile? pickedFile,
  }) {
    if (shopCategoryEntity == null) {
      return null;
    }

    return ShopCategoryFormData(
      shopCategoryEntity: shopCategoryEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  ShopCategoryDeleteData? buildDeleteData({
    required String? shopCategoryId,
    String? imgUrl,
  }) {
    if (shopCategoryId == null) {
      return null;
    }

    return ShopCategoryDeleteData(
      shopCategoryId: shopCategoryId,
      imgUrl: imgUrl,
    );
  }

  @override
  ShopCategoryImageData? buildImageData({
    required String? shopCategoryId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (shopCategoryId == null || pickedFile == null) {
      return null;
    }

    return ShopCategoryImageData(
      shopCategoryId: shopCategoryId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  ShopCategoryDeleteImage? buildDeleteImage({
    required String? shopCategoryId,
    String? imgUrl,
  }) {
    if (shopCategoryId == null) {
      return null;
    }

    return ShopCategoryDeleteImage(
      shopCategoryId: shopCategoryId,
      imgUrl: imgUrl,
    );
  }
}
