import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/data/models/shop_list_query.dart';
import 'package:shop/applications/data/models/shop_query.dart';
import 'package:shop/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_service_fire_store_data_source.dart';

import '../../data/models/shop_model.dart';
import '../entities/shop_entity.dart';
import 'i_repositories/i_shop_repository.dart';

class ShopRepositoryFireStoreDataSourceImpl implements IShopRepository {
  ShopRepositoryFireStoreDataSourceImpl(
      {required this.iShopServiceFireStoreDataSource});

  final IShopServiceFireStoreDataSource iShopServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveShop(ShopFormData shopFormData) async {
    try {
      ShopEntity shopEntity = shopFormData.shopEntity;
      final ShopModel shopModel = ShopModel.fromJson(shopEntity.toJson());

      final String? shopId = await iShopServiceFireStoreDataSource.saveShop(
        shop: shopModel,
      );

      if (shopId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(shopId);
    } catch (e) {
      debugPrint(
          'ShopRepositoryFireStoreDataSourceImpl | saveShop | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateShop(ShopFormData shopFormData) async {
    try {
      ShopEntity shopEntity = shopFormData.shopEntity;
      final ShopModel shopModel = ShopModel.fromJson(shopEntity.toJson());

      bool isUpdated = await iShopServiceFireStoreDataSource.updateShop(
        shop: shopModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ShopRepositoryFireStoreDataSourceImpl | updateShop | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShop(
      ShopDeleteData shopDeleteData) async {
    try {
      String shopId = shopDeleteData.shopId;

      bool hasDeleted = await iShopServiceFireStoreDataSource.deleteShop(
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ShopRepositoryFireStoreDataSourceImpl | deleteShop | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ShopEntity>> getShop(ShopQuery shopQuery) async {
    try {
      final String? shopId = shopQuery.shopId;

      if (shopId == null) {
        return const Left<FireStoreDbFailure, ShopEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ShopEntity? shop = await iShopServiceFireStoreDataSource.getShop(
        shopId: shopId,
      );

      if (shop == null) {
        return const Left<DbFailure, ShopEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ShopEntity>(shop);
    } catch (e) {
      debugPrint('ShopRepositoryFireStoreDataSourceImpl | getShop | error: $e');
      return const Left<DbFailure, ShopEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<ShopEntity>>> getAllShops(
      ShopListQuery shopListQuery) async {
    try {
      final List<ShopEntity>? allShops =
          await iShopServiceFireStoreDataSource.getAllShops();

      if (allShops != null) {
        return Right<IFailure, List<ShopEntity>>(allShops);
      }

      return const Left<DbFailure, List<ShopEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'ShopRepositoryFireStoreDataSourceImpl | getAllShops | error: $e');
      return const Left<DbFailure, List<ShopEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
