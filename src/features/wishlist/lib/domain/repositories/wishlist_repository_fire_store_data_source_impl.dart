import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/data/models/wishlist_list_query.dart';
import 'package:wishlist/applications/data/models/wishlist_query.dart';
import 'package:wishlist/data/data_sources/fire_store_data_sources/i_data_sources/i_wishlist_service_fire_store_data_source.dart';

import '../../data/models/wishlist_model.dart';
import '../entities/wishlist_entity.dart';
import 'i_repositories/i_wishlist_repository.dart';

import 'package:auth/auth.dart';

class WishlistRepositoryFireStoreDataSourceImpl implements IWishlistRepository {
  WishlistRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iWishlistServiceFireStoreDataSource});

  final IWishlistServiceFireStoreDataSource iWishlistServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveWishlist(
      WishlistFormData wishlistFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      WishlistEntity wishlistEntity = wishlistFormData.wishlistEntity;
      final WishlistModel wishlistModel =
          WishlistModel.fromJson(wishlistEntity.toJson());

      final String? wishlistId =
          await iWishlistServiceFireStoreDataSource.saveWishlist(
        wishlist: wishlistModel,
        userId: userId,
      );

      if (wishlistId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(wishlistId);
    } catch (e) {
      debugPrint(
          'WishlistRepositoryFireStoreDataSourceImpl | saveWishlist | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateWishlist(
      WishlistFormData wishlistFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      WishlistEntity wishlistEntity = wishlistFormData.wishlistEntity;
      final WishlistModel wishlistModel =
          WishlistModel.fromJson(wishlistEntity.toJson());

      bool isUpdated = await iWishlistServiceFireStoreDataSource.updateWishlist(
        wishlist: wishlistModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'WishlistRepositoryFireStoreDataSourceImpl | updateWishlist | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteWishlist(
      WishlistDeleteData wishlistDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String wishlistId = wishlistDeleteData.wishlistId;

      bool hasDeleted =
          await iWishlistServiceFireStoreDataSource.deleteWishlist(
        wishlistId: wishlistId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'WishlistRepositoryFireStoreDataSourceImpl | deleteWishlist | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, WishlistEntity>> getWishlist(
      WishlistQuery wishlistQuery) async {
    try {
      final String? wishlistId = wishlistQuery.wishlistId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (wishlistId == null || userId == null) {
        return const Left<FireStoreDbFailure, WishlistEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final WishlistEntity? wishlist =
          await iWishlistServiceFireStoreDataSource.getWishlist(
        wishlistId: wishlistId,
        userId: userId,
      );

      if (wishlist == null) {
        return const Left<DbFailure, WishlistEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, WishlistEntity>(wishlist);
    } catch (e) {
      debugPrint(
          'WishlistRepositoryFireStoreDataSourceImpl | getWishlist | error: $e');
      return const Left<DbFailure, WishlistEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<WishlistEntity>>> getStreamAllWishlists(
      WishlistListQuery wishlistListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<WishlistEntity>>>(
          iWishlistServiceFireStoreDataSource.getStreamAllWishlists(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'WishlistRepositoryFireStoreDataSourceImpl | getStreamAllWishlists | error: $e');
      return none();
    }
  }
}
