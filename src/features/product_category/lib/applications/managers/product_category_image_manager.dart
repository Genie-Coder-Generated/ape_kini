import 'package:product_category/applications/data/models/product_category_image_data.dart';
import 'package:product_category/constants/product_category_txt_const.dart';
import 'package:product_category/domain/usecases/delete_product_category_image.dart';
import 'package:product_category/domain/usecases/upload_product_category_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ProductCategoryImageManager {
  final DeleteProductCategoryImage deleteProductCategoryImage;
  final UploadProductCategoryImage uploadProductCategoryImage;

  ProductCategoryImageManager({
    required this.uploadProductCategoryImage,
    required this.deleteProductCategoryImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ProductCategoryImageData productCategoryImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadProductCategoryImage(productCategoryImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg:
          ProductCategoryTxtConst.productCategoryImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteProductCategoryImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
