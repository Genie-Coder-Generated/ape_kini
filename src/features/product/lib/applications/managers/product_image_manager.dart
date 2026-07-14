import 'package:product/applications/data/models/product_image_data.dart';
import 'package:product/constants/product_txt_const.dart';
import 'package:product/domain/usecases/delete_product_image.dart';
import 'package:product/domain/usecases/upload_product_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ProductImageManager {
  final DeleteProductImage deleteProductImage;
  final UploadProductImage uploadProductImage;

  ProductImageManager({
    required this.uploadProductImage,
    required this.deleteProductImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ProductImageData productImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadProductImage(productImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ProductTxtConst.productImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteProductImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
