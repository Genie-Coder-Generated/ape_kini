import 'package:cross_file/cross_file.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_image.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';

import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

abstract class IFavouriteShopDataBuilder {
  /// Builds form data for saving or updating
  FavouriteShopFormData? buildFormData({
    required FavouriteShopEntity? favouriteShopEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  FavouriteShopDeleteData? buildDeleteData({
    required String? favouriteShopId,
    String? imgUrl,
  });

  /// Builds image upload request data
  FavouriteShopImageData? buildImageData({
    required String? favouriteShopId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  FavouriteShopDeleteImage? buildDeleteImage({
    required String? favouriteShopId,
    String? imgUrl,
  });
}
