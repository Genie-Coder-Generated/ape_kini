import 'package:cross_file/cross_file.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_image.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';

import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

import 'i_builder/i_favourite_shop_data_builder.dart';

class FavouriteShopDataBuilder implements IFavouriteShopDataBuilder {
  const FavouriteShopDataBuilder();

  @override
  FavouriteShopFormData? buildFormData({
    required FavouriteShopEntity? favouriteShopEntity,
    XFile? pickedFile,
  }) {
    if (favouriteShopEntity == null) {
      return null;
    }

    return FavouriteShopFormData(
      favouriteShopEntity: favouriteShopEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  FavouriteShopDeleteData? buildDeleteData({
    required String? favouriteShopId,
    String? imgUrl,
  }) {
    if (favouriteShopId == null) {
      return null;
    }

    return FavouriteShopDeleteData(
      favouriteShopId: favouriteShopId,
      imgUrl: imgUrl,
    );
  }

  @override
  FavouriteShopImageData? buildImageData({
    required String? favouriteShopId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (favouriteShopId == null || pickedFile == null) {
      return null;
    }

    return FavouriteShopImageData(
      favouriteShopId: favouriteShopId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  FavouriteShopDeleteImage? buildDeleteImage({
    required String? favouriteShopId,
    String? imgUrl,
  }) {
    if (favouriteShopId == null) {
      return null;
    }

    return FavouriteShopDeleteImage(
      favouriteShopId: favouriteShopId,
      imgUrl: imgUrl,
    );
  }
}
