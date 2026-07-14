import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:wishlist/constants/wishlist_fire_store_path_const.dart';
import 'i_data_sources/i_wishlist_service_fire_store_data_source.dart';

import '../../../domain/entities/wishlist_entity.dart';
import '../../models/wishlist_model.dart';

class WishlistServiceFireStoreDataSourceImpl
    implements IWishlistServiceFireStoreDataSource {
  WishlistServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveWishlist({
    required WishlistModel wishlist,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          WishlistFireStorePathConst.wishlistCollection(
        userId: userId,
      );

      final String? wishlistId = await iFireStoreDbCrudService.saveDocument(
        data: wishlist.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Wishlist Saved Successfully',
      );
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | saveWishlist | wishlistId: $wishlistId');

      if (wishlistId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: WishlistModel(id: wishlistId).toJson(),
          collectionPath: collectionPath,
          id: wishlistId,
        );
        return wishlistId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | saveWishlist | Error saving Wishlist: $e');
      return null;
    }
  }

  @override
  Future<bool> updateWishlist({
    required WishlistModel wishlist,
    required String userId,
  }) async {
    try {
      final String? wishlistId = wishlist.id;

      if (wishlistId != null) {
        final String collectionPath =
            WishlistFireStorePathConst.wishlistCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: wishlist.toJson(),
          collectionPath: collectionPath,
          id: wishlistId,
          successTxt: 'Wishlist updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | updateWishlist | Error updating Wishlist: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteWishlist({
    required String wishlistId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          WishlistFireStorePathConst.wishlistCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: wishlistId,
        successTxt: 'Wishlist deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | deleteWishlist | Error deleting Wishlist: $e');
      return false;
    }
  }

  @override
  Future<WishlistEntity?> getWishlist({
    required String wishlistId,
    required String userId,
  }) async {
    try {
      final String collectionPath = WishlistFireStorePathConst.wishlistById(
        wishlistId: wishlistId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: wishlistId);

      return json != null ? WishlistModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | getWishlist | error: $e');
      return null;
    }
  }

  @override
  Stream<List<WishlistEntity>>? getStreamAllWishlists({
    required String userId,
  }) {
    try {
      final String collectionPath =
          WishlistFireStorePathConst.wishlistCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => WishlistModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'WishlistServiceFireStoreDataSourceImpl | getStreamAllWishlists | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'price',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
