import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'package:favourite_shop/domain/usecases/delete_favourite_shop_image.dart';
import 'package:favourite_shop/domain/usecases/upload_favourite_shop_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class FavouriteShopImageManager {
  final DeleteFavouriteShopImage deleteFavouriteShopImage;
  final UploadFavouriteShopImage uploadFavouriteShopImage;

  FavouriteShopImageManager({
    required this.uploadFavouriteShopImage,
    required this.deleteFavouriteShopImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required FavouriteShopImageData favouriteShopImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadFavouriteShopImage(favouriteShopImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: FavouriteShopTxtConst.favouriteShopImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteFavouriteShopImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
