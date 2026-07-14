import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<FavouriteShopEntity> searchFavouriteShops({
  required List<FavouriteShopEntity> allFavouriteShops,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allFavouriteShops;
  }

  return allFavouriteShops.filter([
    (favouriteShop) => favouriteShop.id,
    (favouriteShop) => favouriteShop.shopId,
    (favouriteShop) => favouriteShop.imgUrl,
    (favouriteShop) => favouriteShop.shopName,
  ], query);
}
