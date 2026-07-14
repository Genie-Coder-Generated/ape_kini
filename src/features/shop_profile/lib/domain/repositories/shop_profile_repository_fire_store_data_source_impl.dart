import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_list_query.dart';
import 'package:shop_profile/applications/data/models/shop_profile_query.dart';
import 'package:shop_profile/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_profile_service_fire_store_data_source.dart';

import '../../data/models/shop_profile_model.dart';
import '../entities/shop_profile_entity.dart';
import 'i_repositories/i_shop_profile_repository.dart';

class ShopProfileRepositoryFireStoreDataSourceImpl
    implements IShopProfileRepository {
  ShopProfileRepositoryFireStoreDataSourceImpl(
      {required this.iShopProfileServiceFireStoreDataSource});

  final IShopProfileServiceFireStoreDataSource
      iShopProfileServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveShopProfile(
      ShopProfileFormData shopProfileFormData) async {
    try {
      ShopProfileEntity shopProfileEntity =
          shopProfileFormData.shopProfileEntity;
      final ShopProfileModel shopProfileModel =
          ShopProfileModel.fromJson(shopProfileEntity.toJson());

      final String? shopProfileId =
          await iShopProfileServiceFireStoreDataSource.saveShopProfile(
        shopProfile: shopProfileModel,
      );

      if (shopProfileId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(shopProfileId);
    } catch (e) {
      debugPrint(
          'ShopProfileRepositoryFireStoreDataSourceImpl | saveShopProfile | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateShopProfile(
      ShopProfileFormData shopProfileFormData) async {
    try {
      ShopProfileEntity shopProfileEntity =
          shopProfileFormData.shopProfileEntity;
      final ShopProfileModel shopProfileModel =
          ShopProfileModel.fromJson(shopProfileEntity.toJson());

      bool isUpdated =
          await iShopProfileServiceFireStoreDataSource.updateShopProfile(
        shopProfile: shopProfileModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ShopProfileRepositoryFireStoreDataSourceImpl | updateShopProfile | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShopProfile(
      ShopProfileDeleteData shopProfileDeleteData) async {
    try {
      String shopProfileId = shopProfileDeleteData.shopProfileId;

      bool hasDeleted =
          await iShopProfileServiceFireStoreDataSource.deleteShopProfile(
        shopProfileId: shopProfileId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ShopProfileRepositoryFireStoreDataSourceImpl | deleteShopProfile | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ShopProfileEntity>> getShopProfile(
      ShopProfileQuery shopProfileQuery) async {
    try {
      final String? shopProfileId = shopProfileQuery.shopProfileId;

      if (shopProfileId == null) {
        return const Left<FireStoreDbFailure, ShopProfileEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ShopProfileEntity? shopProfile =
          await iShopProfileServiceFireStoreDataSource.getShopProfile(
        shopProfileId: shopProfileId,
      );

      if (shopProfile == null) {
        return const Left<DbFailure, ShopProfileEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ShopProfileEntity>(shopProfile);
    } catch (e) {
      debugPrint(
          'ShopProfileRepositoryFireStoreDataSourceImpl | getShopProfile | error: $e');
      return const Left<DbFailure, ShopProfileEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ShopProfileEntity>>> getStreamAllShopProfiles(
      ShopProfileListQuery shopProfileListQuery) {
    try {
      return optionOf<Stream<List<ShopProfileEntity>>>(
          iShopProfileServiceFireStoreDataSource.getStreamAllShopProfiles());
    } catch (e) {
      debugPrint(
          'ShopProfileRepositoryFireStoreDataSourceImpl | getStreamAllShopProfiles | error: $e');
      return none();
    }
  }
}
