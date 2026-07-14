import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/data/models/shop_category_list_query.dart';
import 'package:shop_category/applications/data/models/shop_category_query.dart';

import '../../entities/shop_category_entity.dart';

abstract class IShopCategoryRepository {
  Future<Either<IFailure, String>> saveShopCategory(
      ShopCategoryFormData shopCategoryFormData);
  Future<Either<IFailure, bool>> updateShopCategory(
      ShopCategoryFormData shopCategoryFormData);
  Future<Either<IFailure, bool>> deleteShopCategory(
      ShopCategoryDeleteData shopCategoryDeleteData);
  Future<Either<IFailure, ShopCategoryEntity>> getShopCategory(
      ShopCategoryQuery shopCategoryQuery);

  Future<Either<IFailure, List<ShopCategoryEntity>>> getAllShopCategories(
      ShopCategoryListQuery shopCategoryListQuery);
}
