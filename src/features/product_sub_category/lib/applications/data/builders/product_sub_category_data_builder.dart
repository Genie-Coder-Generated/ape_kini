import 'package:cross_file/cross_file.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_image.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';

import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

import 'i_builder/i_product_sub_category_data_builder.dart';

class ProductSubCategoryDataBuilder implements IProductSubCategoryDataBuilder {
  const ProductSubCategoryDataBuilder();

  @override
  ProductSubCategoryFormData? buildFormData({
    required ProductSubCategoryEntity? productSubCategoryEntity,
    XFile? pickedFile,
    required String? shopCategoryId,
    required String? productCategoryId,
  }) {
    if (productSubCategoryEntity == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        productCategoryId == null ||
        productCategoryId.isEmpty) {
      return null;
    }

    return ProductSubCategoryFormData(
      productSubCategoryEntity: productSubCategoryEntity,
      pickedFile: pickedFile,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
    );
  }

  @override
  ProductSubCategoryDeleteData? buildDeleteData({
    required String? productSubCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
    required String? productCategoryId,
  }) {
    if (productSubCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        productCategoryId == null ||
        productCategoryId.isEmpty) {
      return null;
    }

    return ProductSubCategoryDeleteData(
      productSubCategoryId: productSubCategoryId,
      imgUrl: imgUrl,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
    );
  }

  @override
  ProductSubCategoryImageData? buildImageData({
    required String? productSubCategoryId,
    required XFile? pickedFile,
    required String? shopCategoryId,
    required String? productCategoryId,
    void Function(double progress)? onProgress,
  }) {
    if (productSubCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        productCategoryId == null ||
        productCategoryId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return ProductSubCategoryImageData(
      productSubCategoryId: productSubCategoryId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
    );
  }

  @override
  ProductSubCategoryDeleteImage? buildDeleteImage({
    required String? productSubCategoryId,
    String? imgUrl,
    required String? shopCategoryId,
    required String? productCategoryId,
  }) {
    if (productSubCategoryId == null ||
        shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        productCategoryId == null ||
        productCategoryId.isEmpty) {
      return null;
    }

    return ProductSubCategoryDeleteImage(
      productSubCategoryId: productSubCategoryId,
      imgUrl: imgUrl,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
    );
  }
}
