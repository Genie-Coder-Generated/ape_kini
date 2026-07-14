import 'package:cross_file/cross_file.dart';
import 'package:product/applications/data/models/product_delete_image.dart';
import 'package:product/applications/data/models/product_image_data.dart';

import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/domain/entities/product_entity.dart';

import 'i_builder/i_product_data_builder.dart';

class ProductDataBuilder implements IProductDataBuilder {
  const ProductDataBuilder();

  @override
  ProductFormData? buildFormData({
    required ProductEntity? productEntity,
    XFile? pickedFile,
    required String? shopId,
  }) {
    if (productEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return ProductFormData(
      productEntity: productEntity,
      pickedFile: pickedFile,
      shopId: shopId,
    );
  }

  @override
  ProductDeleteData? buildDeleteData({
    required String? productId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (productId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return ProductDeleteData(
      productId: productId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }

  @override
  ProductImageData? buildImageData({
    required String? productId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  }) {
    if (productId == null ||
        shopId == null ||
        shopId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return ProductImageData(
      productId: productId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
    );
  }

  @override
  ProductDeleteImage? buildDeleteImage({
    required String? productId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (productId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return ProductDeleteImage(
      productId: productId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }
}
