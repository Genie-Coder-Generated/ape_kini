import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/data/models/cart_list_query.dart';
import 'package:cart/applications/data/models/cart_query.dart';
import 'package:cart/data/data_sources/fire_store_data_sources/i_data_sources/i_cart_service_fire_store_data_source.dart';

import '../../data/models/cart_model.dart';
import '../entities/cart_entity.dart';
import 'i_repositories/i_cart_repository.dart';

import 'package:auth/auth.dart';

class CartRepositoryFireStoreDataSourceImpl implements ICartRepository {
  CartRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iCartServiceFireStoreDataSource});

  final ICartServiceFireStoreDataSource iCartServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveCart(CartFormData cartFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      CartEntity cartEntity = cartFormData.cartEntity;
      final CartModel cartModel = CartModel.fromJson(cartEntity.toJson());

      final String? cartId = await iCartServiceFireStoreDataSource.saveCart(
        cart: cartModel,
        userId: userId,
      );

      if (cartId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(cartId);
    } catch (e) {
      debugPrint(
          'CartRepositoryFireStoreDataSourceImpl | saveCart | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateCart(CartFormData cartFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      CartEntity cartEntity = cartFormData.cartEntity;
      final CartModel cartModel = CartModel.fromJson(cartEntity.toJson());

      bool isUpdated = await iCartServiceFireStoreDataSource.updateCart(
        cart: cartModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'CartRepositoryFireStoreDataSourceImpl | updateCart | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCart(
      CartDeleteData cartDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String cartId = cartDeleteData.cartId;

      bool hasDeleted = await iCartServiceFireStoreDataSource.deleteCart(
        cartId: cartId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'CartRepositoryFireStoreDataSourceImpl | deleteCart | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, CartEntity>> getCart(CartQuery cartQuery) async {
    try {
      final String? cartId = cartQuery.cartId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (cartId == null || userId == null) {
        return const Left<FireStoreDbFailure, CartEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final CartEntity? cart = await iCartServiceFireStoreDataSource.getCart(
        cartId: cartId,
        userId: userId,
      );

      if (cart == null) {
        return const Left<DbFailure, CartEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, CartEntity>(cart);
    } catch (e) {
      debugPrint('CartRepositoryFireStoreDataSourceImpl | getCart | error: $e');
      return const Left<DbFailure, CartEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<CartEntity>>> getStreamAllCarts(
      CartListQuery cartListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<CartEntity>>>(
          iCartServiceFireStoreDataSource.getStreamAllCarts(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'CartRepositoryFireStoreDataSourceImpl | getStreamAllCarts | error: $e');
      return none();
    }
  }
}
