import 'package:cross_file/cross_file.dart';
import 'package:product_category/applications/data/models/product_category_delete_image.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';

import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

import 'i_builder/i_product_category_data_builder.dart';

class ProductCategoryDataBuilder implements IProductCategoryDataBuilder {
  const ProductCategoryDataBuilder();

  @override
  ProductCategoryFormData? buildFormData({
    required ProductCategoryEntity? productCategoryEntity,
    XFile? pickedFile,
    required String? shopCategoryId,
  }) {
    if (productCategoryEntity == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty) {
      return null;
    }

    return ProductCategoryFormData(
      productCategoryEntity: productCategoryEntity,
      pickedFile: pickedFile,
      shopCategoryId: shopCategoryId,
    );
  }

  @override
  ProductCategoryDeleteData? buildDeleteData({
    required String? productCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
  }) {
    if (productCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty) {
      return null;
    }

    return ProductCategoryDeleteData(
      productCategoryId: productCategoryId,
      imgUrl: imgUrl,
      shopCategoryId: shopCategoryId,
    );
  }

  @override
  ProductCategoryImageData? buildImageData({
    required String? productCategoryId,
    required XFile? pickedFile,
    required String? shopCategoryId,
    void Function(double progress)? onProgress,
  }) {
    if (productCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return ProductCategoryImageData(
      productCategoryId: productCategoryId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopCategoryId: shopCategoryId,
    );
  }

  @override
  ProductCategoryDeleteImage? buildDeleteImage({
    required String? productCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
  }) {
    if (productCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty) {
      return null;
    }

    return ProductCategoryDeleteImage(
      productCategoryId: productCategoryId,
      imgUrl: imgUrl,
      shopCategoryId: shopCategoryId,
    );
  }
}
