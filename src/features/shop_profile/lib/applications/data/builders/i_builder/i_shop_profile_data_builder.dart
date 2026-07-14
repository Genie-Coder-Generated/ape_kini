import 'package:cross_file/cross_file.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_image.dart';
import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';

import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

abstract class IShopProfileDataBuilder {
  /// Builds form data for saving or updating
  ShopProfileFormData? buildFormData({
    required ShopProfileEntity? shopProfileEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  ShopProfileDeleteData? buildDeleteData({
    required String? shopProfileId,
    String? imgUrl,
  });

  /// Builds image upload request data
  ShopProfileImageData? buildImageData({
    required String? shopProfileId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ShopProfileDeleteImage? buildDeleteImage({
    required String? shopProfileId,
    String? imgUrl,
  });
}
