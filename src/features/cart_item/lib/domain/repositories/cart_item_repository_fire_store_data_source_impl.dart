import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/data/models/cart_item_list_query.dart';
import 'package:cart_item/applications/data/models/cart_item_query.dart';
import 'package:cart_item/data/data_sources/fire_store_data_sources/i_data_sources/i_cart_item_service_fire_store_data_source.dart';

import '../../data/models/cart_item_model.dart';
import '../entities/cart_item_entity.dart';
import 'i_repositories/i_cart_item_repository.dart';

import 'package:auth/auth.dart';

class CartItemRepositoryFireStoreDataSourceImpl implements ICartItemRepository {
  CartItemRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iCartItemServiceFireStoreDataSource});

  final ICartItemServiceFireStoreDataSource iCartItemServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveCartItem(
      CartItemFormData cartItemFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      CartItemEntity cartItemEntity = cartItemFormData.cartItemEntity;
      final CartItemModel cartItemModel =
          CartItemModel.fromJson(cartItemEntity.toJson());

      final String shopId = cartItemFormData.shopId;

      final String? cartItemId =
          await iCartItemServiceFireStoreDataSource.saveCartItem(
        cartItem: cartItemModel,
        userId: userId,
        shopId: shopId,
      );

      if (cartItemId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(cartItemId);
    } catch (e) {
      debugPrint(
          'CartItemRepositoryFireStoreDataSourceImpl | saveCartItem | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateCartItem(
      CartItemFormData cartItemFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      CartItemEntity cartItemEntity = cartItemFormData.cartItemEntity;
      final CartItemModel cartItemModel =
          CartItemModel.fromJson(cartItemEntity.toJson());

      final String shopId = cartItemFormData.shopId;

      bool isUpdated = await iCartItemServiceFireStoreDataSource.updateCartItem(
        cartItem: cartItemModel,
        userId: userId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'CartItemRepositoryFireStoreDataSourceImpl | updateCartItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCartItem(
      CartItemDeleteData cartItemDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String cartItemId = cartItemDeleteData.cartItemId;

      String shopId = cartItemDeleteData.shopId;

      bool hasDeleted =
          await iCartItemServiceFireStoreDataSource.deleteCartItem(
        cartItemId: cartItemId,
        userId: userId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'CartItemRepositoryFireStoreDataSourceImpl | deleteCartItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, CartItemEntity>> getCartItem(
      CartItemQuery cartItemQuery) async {
    try {
      final String? cartItemId = cartItemQuery.cartItemId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      final String? shopId = cartItemQuery.shopId;

      if (cartItemId == null || userId == null || shopId == null) {
        return const Left<FireStoreDbFailure, CartItemEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final CartItemEntity? cartItem =
          await iCartItemServiceFireStoreDataSource.getCartItem(
        cartItemId: cartItemId,
        userId: userId,
        shopId: shopId,
      );

      if (cartItem == null) {
        return const Left<DbFailure, CartItemEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, CartItemEntity>(cartItem);
    } catch (e) {
      debugPrint(
          'CartItemRepositoryFireStoreDataSourceImpl | getCartItem | error: $e');
      return const Left<DbFailure, CartItemEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<CartItemEntity>>> getStreamAllCartItems(
      CartItemListQuery cartItemListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      final String? shopId = cartItemListQuery.shopId;

      if (userId == null || shopId == null) {
        return none();
      }

      return optionOf<Stream<List<CartItemEntity>>>(
          iCartItemServiceFireStoreDataSource.getStreamAllCartItems(
        userId: userId,
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'CartItemRepositoryFireStoreDataSourceImpl | getStreamAllCartItems | error: $e');
      return none();
    }
  }
}
