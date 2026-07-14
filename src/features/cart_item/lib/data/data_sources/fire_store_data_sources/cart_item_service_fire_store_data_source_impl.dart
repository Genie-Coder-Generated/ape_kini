import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:cart_item/constants/cart_item_fire_store_path_const.dart';
import 'i_data_sources/i_cart_item_service_fire_store_data_source.dart';

import '../../../domain/entities/cart_item_entity.dart';
import '../../models/cart_item_model.dart';

class CartItemServiceFireStoreDataSourceImpl
    implements ICartItemServiceFireStoreDataSource {
  CartItemServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveCartItem({
    required CartItemModel cartItem,
    required String userId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          CartItemFireStorePathConst.cartItemCollection(
        userId: userId,
        shopId: shopId,
      );

      final String? cartItemId = await iFireStoreDbCrudService.saveDocument(
        data: cartItem.toJson(),
        collectionPath: collectionPath,
        successTxt: 'CartItem Saved Successfully',
      );
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | saveCartItem | cartItemId: $cartItemId');

      if (cartItemId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: CartItemModel(id: cartItemId).toJson(),
          collectionPath: collectionPath,
          id: cartItemId,
        );
        return cartItemId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | saveCartItem | Error saving CartItem: $e');
      return null;
    }
  }

  @override
  Future<bool> updateCartItem({
    required CartItemModel cartItem,
    required String userId,
    required String shopId,
  }) async {
    try {
      final String? cartItemId = cartItem.id;

      if (cartItemId != null) {
        final String collectionPath =
            CartItemFireStorePathConst.cartItemCollection(
          userId: userId,
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: cartItem.toJson(),
          collectionPath: collectionPath,
          id: cartItemId,
          successTxt: 'CartItem updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | updateCartItem | Error updating CartItem: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteCartItem({
    required String cartItemId,
    required String userId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          CartItemFireStorePathConst.cartItemCollection(
        userId: userId,
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: cartItemId,
        successTxt: 'CartItem deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | deleteCartItem | Error deleting CartItem: $e');
      return false;
    }
  }

  @override
  Future<CartItemEntity?> getCartItem({
    required String cartItemId,
    required String userId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = CartItemFireStorePathConst.cartItemById(
        cartItemId: cartItemId,
        userId: userId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: cartItemId);

      return json != null ? CartItemModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | getCartItem | error: $e');
      return null;
    }
  }

  @override
  Stream<List<CartItemEntity>>? getStreamAllCartItems({
    required String userId,
    required String shopId,
  }) {
    try {
      final String collectionPath =
          CartItemFireStorePathConst.cartItemCollection(
        userId: userId,
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => CartItemModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'CartItemServiceFireStoreDataSourceImpl | getStreamAllCartItems | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
