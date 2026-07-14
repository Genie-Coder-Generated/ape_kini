import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shop/constants/shop_fire_store_path_const.dart';
import 'i_data_sources/i_shop_service_fire_store_data_source.dart';

import '../../../domain/entities/shop_entity.dart';
import '../../models/shop_model.dart';

class ShopServiceFireStoreDataSourceImpl
    implements IShopServiceFireStoreDataSource {
  ShopServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveShop({
    required ShopModel shop,
  }) async {
    try {
      final String collectionPath = ShopFireStorePathConst.shopCollection;

      final String? shopId = await iFireStoreDbCrudService.saveDocument(
        data: shop.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Shop Saved Successfully',
      );
      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | saveShop | shopId: $shopId');

      if (shopId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ShopModel(id: shopId).toJson(),
          collectionPath: collectionPath,
          id: shopId,
        );
        return shopId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | saveShop | Error saving Shop: $e');
      return null;
    }
  }

  @override
  Future<bool> updateShop({
    required ShopModel shop,
  }) async {
    try {
      final String? shopId = shop.id;

      if (shopId != null) {
        final String collectionPath = ShopFireStorePathConst.shopCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: shop.toJson(),
          collectionPath: collectionPath,
          id: shopId,
          successTxt: 'Shop updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | updateShop | Error updating Shop: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteShop({
    required String shopId,
  }) async {
    try {
      final String collectionPath = ShopFireStorePathConst.shopCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: shopId,
        successTxt: 'Shop deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | deleteShop | Error deleting Shop: $e');
      return false;
    }
  }

  @override
  Future<ShopEntity?> getShop({
    required String shopId,
  }) async {
    try {
      final String collectionPath = ShopFireStorePathConst.shopById(
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: shopId);

      return json != null ? ShopModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('ShopServiceFireStoreDataSourceImpl | getShop | error: $e');
      return null;
    }
  }

  @override
  Future<List<ShopEntity>?> getAllShops() async {
    try {
      final String collectionPath = ShopFireStorePathConst.shopCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | getAllShops | documentList Type: ${documentList.runtimeType} documentList all shops: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<ShopEntity> shops = documentList
            .map((data) => data == null ? null : ShopEntity.fromJson(data))
            .whereType<ShopEntity>()
            .toList();

        debugPrint(
            'ShopServiceFireStoreDataSourceImpl | getAllShops | all shops: $shops.toList().toString()} ');

        return shops;
      }

      return [];
    } catch (e) {
      debugPrint(
          'ShopServiceFireStoreDataSourceImpl | getAllShops | Error getting all shops: $e');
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
