import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_list_query.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_query.dart';
import 'package:favourite_shop/data/data_sources/fire_store_data_sources/i_data_sources/i_favourite_shop_service_fire_store_data_source.dart';

import '../../data/models/favourite_shop_model.dart';
import '../entities/favourite_shop_entity.dart';
import 'i_repositories/i_favourite_shop_repository.dart';

import 'package:auth/auth.dart';

class FavouriteShopRepositoryFireStoreDataSourceImpl
    implements IFavouriteShopRepository {
  FavouriteShopRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iFavouriteShopServiceFireStoreDataSource});

  final IFavouriteShopServiceFireStoreDataSource
      iFavouriteShopServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveFavouriteShop(
      FavouriteShopFormData favouriteShopFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      FavouriteShopEntity favouriteShopEntity =
          favouriteShopFormData.favouriteShopEntity;
      final FavouriteShopModel favouriteShopModel =
          FavouriteShopModel.fromJson(favouriteShopEntity.toJson());

      final String? favouriteShopId =
          await iFavouriteShopServiceFireStoreDataSource.saveFavouriteShop(
        favouriteShop: favouriteShopModel,
        userId: userId,
      );

      if (favouriteShopId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(favouriteShopId);
    } catch (e) {
      debugPrint(
          'FavouriteShopRepositoryFireStoreDataSourceImpl | saveFavouriteShop | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateFavouriteShop(
      FavouriteShopFormData favouriteShopFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      FavouriteShopEntity favouriteShopEntity =
          favouriteShopFormData.favouriteShopEntity;
      final FavouriteShopModel favouriteShopModel =
          FavouriteShopModel.fromJson(favouriteShopEntity.toJson());

      bool isUpdated =
          await iFavouriteShopServiceFireStoreDataSource.updateFavouriteShop(
        favouriteShop: favouriteShopModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'FavouriteShopRepositoryFireStoreDataSourceImpl | updateFavouriteShop | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteFavouriteShop(
      FavouriteShopDeleteData favouriteShopDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String favouriteShopId = favouriteShopDeleteData.favouriteShopId;

      bool hasDeleted =
          await iFavouriteShopServiceFireStoreDataSource.deleteFavouriteShop(
        favouriteShopId: favouriteShopId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'FavouriteShopRepositoryFireStoreDataSourceImpl | deleteFavouriteShop | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, FavouriteShopEntity>> getFavouriteShop(
      FavouriteShopQuery favouriteShopQuery) async {
    try {
      final String? favouriteShopId = favouriteShopQuery.favouriteShopId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (favouriteShopId == null || userId == null) {
        return const Left<FireStoreDbFailure, FavouriteShopEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final FavouriteShopEntity? favouriteShop =
          await iFavouriteShopServiceFireStoreDataSource.getFavouriteShop(
        favouriteShopId: favouriteShopId,
        userId: userId,
      );

      if (favouriteShop == null) {
        return const Left<DbFailure, FavouriteShopEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, FavouriteShopEntity>(favouriteShop);
    } catch (e) {
      debugPrint(
          'FavouriteShopRepositoryFireStoreDataSourceImpl | getFavouriteShop | error: $e');
      return const Left<DbFailure, FavouriteShopEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<FavouriteShopEntity>>> getStreamAllFavouriteShops(
      FavouriteShopListQuery favouriteShopListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<FavouriteShopEntity>>>(
          iFavouriteShopServiceFireStoreDataSource.getStreamAllFavouriteShops(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'FavouriteShopRepositoryFireStoreDataSourceImpl | getStreamAllFavouriteShops | error: $e');
      return none();
    }
  }
}
