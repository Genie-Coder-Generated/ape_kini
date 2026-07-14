import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_list_query.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_query.dart';

import '../../entities/favourite_shop_entity.dart';

abstract class IFavouriteShopRepository {
  Future<Either<IFailure, String>> saveFavouriteShop(
      FavouriteShopFormData favouriteShopFormData);
  Future<Either<IFailure, bool>> updateFavouriteShop(
      FavouriteShopFormData favouriteShopFormData);
  Future<Either<IFailure, bool>> deleteFavouriteShop(
      FavouriteShopDeleteData favouriteShopDeleteData);
  Future<Either<IFailure, FavouriteShopEntity>> getFavouriteShop(
      FavouriteShopQuery favouriteShopQuery);

  Option<Stream<List<FavouriteShopEntity>>> getStreamAllFavouriteShops(
      FavouriteShopListQuery favouriteShopListQuery);
}
