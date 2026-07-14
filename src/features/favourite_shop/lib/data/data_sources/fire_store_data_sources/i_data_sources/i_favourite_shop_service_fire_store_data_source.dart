import 'package:favourite_shop/data/models/favourite_shop_model.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

abstract class IFavouriteShopServiceFireStoreDataSource {
  Future<String?> saveFavouriteShop({
    required FavouriteShopModel favouriteShop,
    required String userId,
  });

  Future<bool> updateFavouriteShop({
    required FavouriteShopModel favouriteShop,
    required String userId,
  });

  Future<bool> deleteFavouriteShop({
    required String favouriteShopId,
    required String userId,
  });

  Future<FavouriteShopEntity?> getFavouriteShop({
    required String favouriteShopId,
    required String userId,
  });

  Stream<List<FavouriteShopEntity>>? getStreamAllFavouriteShops({
    required String userId,
  });
}
