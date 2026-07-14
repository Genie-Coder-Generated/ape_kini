import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'package:shop_profile/domain/usecases/delete_shop_profile_image.dart';
import 'package:shop_profile/domain/usecases/upload_shop_profile_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ShopProfileImageManager {
  final DeleteShopProfileImage deleteShopProfileImage;
  final UploadShopProfileImage uploadShopProfileImage;

  ShopProfileImageManager({
    required this.uploadShopProfileImage,
    required this.deleteShopProfileImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ShopProfileImageData shopProfileImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadShopProfileImage(shopProfileImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ShopProfileTxtConst.shopProfileImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteShopProfileImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
