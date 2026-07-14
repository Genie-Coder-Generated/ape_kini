import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';

abstract class IFavouriteShopImageRepository {
  Future<Either<IFailure, String>> uploadFavouriteShopImage(
      FavouriteShopImageData favouriteShopImageData);
  Future<Either<IFailure, bool>> deleteFavouriteShopImage(String imgUrl);
}
