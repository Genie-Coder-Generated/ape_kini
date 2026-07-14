import 'package:shop_category/applications/data/models/shop_category_image_data.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'package:shop_category/domain/usecases/delete_shop_category_image.dart';
import 'package:shop_category/domain/usecases/upload_shop_category_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ShopCategoryImageManager {
  final DeleteShopCategoryImage deleteShopCategoryImage;
  final UploadShopCategoryImage uploadShopCategoryImage;

  ShopCategoryImageManager({
    required this.uploadShopCategoryImage,
    required this.deleteShopCategoryImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ShopCategoryImageData shopCategoryImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadShopCategoryImage(shopCategoryImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ShopCategoryTxtConst.shopCategoryImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteShopCategoryImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
