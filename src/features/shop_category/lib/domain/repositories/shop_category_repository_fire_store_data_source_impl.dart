import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/data/models/shop_category_list_query.dart';
import 'package:shop_category/applications/data/models/shop_category_query.dart';
import 'package:shop_category/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_category_service_fire_store_data_source.dart';

import '../../data/models/shop_category_model.dart';
import '../entities/shop_category_entity.dart';
import 'i_repositories/i_shop_category_repository.dart';

class ShopCategoryRepositoryFireStoreDataSourceImpl
    implements IShopCategoryRepository {
  ShopCategoryRepositoryFireStoreDataSourceImpl(
      {required this.iShopCategoryServiceFireStoreDataSource});

  final IShopCategoryServiceFireStoreDataSource
      iShopCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveShopCategory(
      ShopCategoryFormData shopCategoryFormData) async {
    try {
      ShopCategoryEntity shopCategoryEntity =
          shopCategoryFormData.shopCategoryEntity;
      final ShopCategoryModel shopCategoryModel =
          ShopCategoryModel.fromJson(shopCategoryEntity.toJson());

      final String? shopCategoryId =
          await iShopCategoryServiceFireStoreDataSource.saveShopCategory(
        shopCategory: shopCategoryModel,
      );

      if (shopCategoryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(shopCategoryId);
    } catch (e) {
      debugPrint(
          'ShopCategoryRepositoryFireStoreDataSourceImpl | saveShopCategory | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateShopCategory(
      ShopCategoryFormData shopCategoryFormData) async {
    try {
      ShopCategoryEntity shopCategoryEntity =
          shopCategoryFormData.shopCategoryEntity;
      final ShopCategoryModel shopCategoryModel =
          ShopCategoryModel.fromJson(shopCategoryEntity.toJson());

      bool isUpdated =
          await iShopCategoryServiceFireStoreDataSource.updateShopCategory(
        shopCategory: shopCategoryModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ShopCategoryRepositoryFireStoreDataSourceImpl | updateShopCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShopCategory(
      ShopCategoryDeleteData shopCategoryDeleteData) async {
    try {
      String shopCategoryId = shopCategoryDeleteData.shopCategoryId;

      bool hasDeleted =
          await iShopCategoryServiceFireStoreDataSource.deleteShopCategory(
        shopCategoryId: shopCategoryId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ShopCategoryRepositoryFireStoreDataSourceImpl | deleteShopCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ShopCategoryEntity>> getShopCategory(
      ShopCategoryQuery shopCategoryQuery) async {
    try {
      final String? shopCategoryId = shopCategoryQuery.shopCategoryId;

      if (shopCategoryId == null) {
        return const Left<FireStoreDbFailure, ShopCategoryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ShopCategoryEntity? shopCategory =
          await iShopCategoryServiceFireStoreDataSource.getShopCategory(
        shopCategoryId: shopCategoryId,
      );

      if (shopCategory == null) {
        return const Left<DbFailure, ShopCategoryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ShopCategoryEntity>(shopCategory);
    } catch (e) {
      debugPrint(
          'ShopCategoryRepositoryFireStoreDataSourceImpl | getShopCategory | error: $e');
      return const Left<DbFailure, ShopCategoryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<ShopCategoryEntity>>> getAllShopCategories(
      ShopCategoryListQuery shopCategoryListQuery) async {
    try {
      final List<ShopCategoryEntity>? allShopCategories =
          await iShopCategoryServiceFireStoreDataSource.getAllShopCategories();

      if (allShopCategories != null) {
        return Right<IFailure, List<ShopCategoryEntity>>(allShopCategories);
      }

      return const Left<DbFailure, List<ShopCategoryEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'ShopCategoryRepositoryFireStoreDataSourceImpl | getAllShopCategories | error: $e');
      return const Left<DbFailure, List<ShopCategoryEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
