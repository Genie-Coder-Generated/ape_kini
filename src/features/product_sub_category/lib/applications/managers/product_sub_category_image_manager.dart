import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';
import 'package:product_sub_category/domain/usecases/delete_product_sub_category_image.dart';
import 'package:product_sub_category/domain/usecases/upload_product_sub_category_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ProductSubCategoryImageManager {
  final DeleteProductSubCategoryImage deleteProductSubCategoryImage;
  final UploadProductSubCategoryImage uploadProductSubCategoryImage;

  ProductSubCategoryImageManager({
    required this.uploadProductSubCategoryImage,
    required this.deleteProductSubCategoryImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ProductSubCategoryImageData productSubCategoryImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result =
        await uploadProductSubCategoryImage(productSubCategoryImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ProductSubCategoryTxtConst
          .productSubCategoryImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteProductSubCategoryImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
