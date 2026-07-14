import 'package:cross_file/cross_file.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_image.dart';
import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';

import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

import 'i_builder/i_shop_profile_data_builder.dart';

class ShopProfileDataBuilder implements IShopProfileDataBuilder {
  const ShopProfileDataBuilder();

  @override
  ShopProfileFormData? buildFormData({
    required ShopProfileEntity? shopProfileEntity,
    XFile? pickedFile,
  }) {
    if (shopProfileEntity == null) {
      return null;
    }

    return ShopProfileFormData(
      shopProfileEntity: shopProfileEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  ShopProfileDeleteData? buildDeleteData({
    required String? shopProfileId,
    String? imgUrl,
  }) {
    if (shopProfileId == null) {
      return null;
    }

    return ShopProfileDeleteData(
      shopProfileId: shopProfileId,
      imgUrl: imgUrl,
    );
  }

  @override
  ShopProfileImageData? buildImageData({
    required String? shopProfileId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (shopProfileId == null || pickedFile == null) {
      return null;
    }

    return ShopProfileImageData(
      shopProfileId: shopProfileId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  ShopProfileDeleteImage? buildDeleteImage({
    required String? shopProfileId,
    String? imgUrl,
  }) {
    if (shopProfileId == null) {
      return null;
    }

    return ShopProfileDeleteImage(
      shopProfileId: shopProfileId,
      imgUrl: imgUrl,
    );
  }
}
