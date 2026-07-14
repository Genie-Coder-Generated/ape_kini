import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:cart/constants/cart_fire_store_path_const.dart';
import 'i_data_sources/i_cart_service_fire_store_data_source.dart';

import '../../../domain/entities/cart_entity.dart';
import '../../models/cart_model.dart';

class CartServiceFireStoreDataSourceImpl
    implements ICartServiceFireStoreDataSource {
  CartServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveCart({
    required CartModel cart,
    required String userId,
  }) async {
    try {
      final String collectionPath = CartFireStorePathConst.cartCollection(
        userId: userId,
      );

      final String? cartId = await iFireStoreDbCrudService.saveDocument(
        data: cart.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Cart Saved Successfully',
      );
      debugPrint(
          'CartServiceFireStoreDataSourceImpl | saveCart | cartId: $cartId');

      if (cartId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: CartModel(id: cartId).toJson(),
          collectionPath: collectionPath,
          id: cartId,
        );
        return cartId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'CartServiceFireStoreDataSourceImpl | saveCart | Error saving Cart: $e');
      return null;
    }
  }

  @override
  Future<bool> updateCart({
    required CartModel cart,
    required String userId,
  }) async {
    try {
      final String? cartId = cart.id;

      if (cartId != null) {
        final String collectionPath = CartFireStorePathConst.cartCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: cart.toJson(),
          collectionPath: collectionPath,
          id: cartId,
          successTxt: 'Cart updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'CartServiceFireStoreDataSourceImpl | updateCart | Error updating Cart: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteCart({
    required String cartId,
    required String userId,
  }) async {
    try {
      final String collectionPath = CartFireStorePathConst.cartCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: cartId,
        successTxt: 'Cart deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'CartServiceFireStoreDataSourceImpl | deleteCart | Error deleting Cart: $e');
      return false;
    }
  }

  @override
  Future<CartEntity?> getCart({
    required String cartId,
    required String userId,
  }) async {
    try {
      final String collectionPath = CartFireStorePathConst.cartById(
        cartId: cartId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: cartId);

      return json != null ? CartModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('CartServiceFireStoreDataSourceImpl | getCart | error: $e');
      return null;
    }
  }

  @override
  Stream<List<CartEntity>>? getStreamAllCarts({
    required String userId,
  }) {
    try {
      final String collectionPath = CartFireStorePathConst.cartCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => CartModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'CartServiceFireStoreDataSourceImpl | getStreamAllCarts | error: $e');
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
