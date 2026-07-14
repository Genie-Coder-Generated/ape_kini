import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';

abstract class IShopCategoryImageRepository {
  Future<Either<IFailure, String>> uploadShopCategoryImage(
      ShopCategoryImageData shopCategoryImageData);
  Future<Either<IFailure, bool>> deleteShopCategoryImage(String imgUrl);
}
