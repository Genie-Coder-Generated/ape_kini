import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/data/models/shop_list_query.dart';
import 'package:shop/applications/data/models/shop_query.dart';

import '../../entities/shop_entity.dart';

abstract class IShopRepository {
  Future<Either<IFailure, String>> saveShop(ShopFormData shopFormData);
  Future<Either<IFailure, bool>> updateShop(ShopFormData shopFormData);
  Future<Either<IFailure, bool>> deleteShop(ShopDeleteData shopDeleteData);
  Future<Either<IFailure, ShopEntity>> getShop(ShopQuery shopQuery);

  Future<Either<IFailure, List<ShopEntity>>> getAllShops(
      ShopListQuery shopListQuery);
}
