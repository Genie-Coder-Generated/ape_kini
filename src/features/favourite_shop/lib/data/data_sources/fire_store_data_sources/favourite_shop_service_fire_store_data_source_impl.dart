import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/constants/favourite_shop_fire_store_path_const.dart';
import 'i_data_sources/i_favourite_shop_service_fire_store_data_source.dart';

import '../../../domain/entities/favourite_shop_entity.dart';
import '../../models/favourite_shop_model.dart';

class FavouriteShopServiceFireStoreDataSourceImpl
    implements IFavouriteShopServiceFireStoreDataSource {
  FavouriteShopServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveFavouriteShop({
    required FavouriteShopModel favouriteShop,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          FavouriteShopFireStorePathConst.favouriteShopCollection(
        userId: userId,
      );

      final String? favouriteShopId =
          await iFireStoreDbCrudService.saveDocument(
        data: favouriteShop.toJson(),
        collectionPath: collectionPath,
        successTxt: 'FavouriteShop Saved Successfully',
      );
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | saveFavouriteShop | favouriteShopId: $favouriteShopId');

      if (favouriteShopId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: FavouriteShopModel(shopId: favouriteShopId).toJson(),
          collectionPath: collectionPath,
          id: favouriteShopId,
        );
        return favouriteShopId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | saveFavouriteShop | Error saving FavouriteShop: $e');
      return null;
    }
  }

  @override
  Future<bool> updateFavouriteShop({
    required FavouriteShopModel favouriteShop,
    required String userId,
  }) async {
    try {
      final String? favouriteShopId = favouriteShop.shopId;

      if (favouriteShopId != null) {
        final String collectionPath =
            FavouriteShopFireStorePathConst.favouriteShopCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: favouriteShop.toJson(),
          collectionPath: collectionPath,
          id: favouriteShopId,
          successTxt: 'FavouriteShop updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | updateFavouriteShop | Error updating FavouriteShop: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteFavouriteShop({
    required String favouriteShopId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          FavouriteShopFireStorePathConst.favouriteShopCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: favouriteShopId,
        successTxt: 'FavouriteShop deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | deleteFavouriteShop | Error deleting FavouriteShop: $e');
      return false;
    }
  }

  @override
  Future<FavouriteShopEntity?> getFavouriteShop({
    required String favouriteShopId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          FavouriteShopFireStorePathConst.favouriteShopById(
        favouriteShopId: favouriteShopId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: favouriteShopId);

      return json != null ? FavouriteShopModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | getFavouriteShop | error: $e');
      return null;
    }
  }

  @override
  Stream<List<FavouriteShopEntity>>? getStreamAllFavouriteShops({
    required String userId,
  }) {
    try {
      final String collectionPath =
          FavouriteShopFireStorePathConst.favouriteShopCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => FavouriteShopModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'FavouriteShopServiceFireStoreDataSourceImpl | getStreamAllFavouriteShops | error: $e');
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
