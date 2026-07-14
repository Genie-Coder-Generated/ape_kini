import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/constants/shop_category_fire_store_path_const.dart';
import 'i_data_sources/i_shop_category_service_fire_store_data_source.dart';

import '../../../domain/entities/shop_category_entity.dart';
import '../../models/shop_category_model.dart';

class ShopCategoryServiceFireStoreDataSourceImpl
    implements IShopCategoryServiceFireStoreDataSource {
  ShopCategoryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveShopCategory({
    required ShopCategoryModel shopCategory,
  }) async {
    try {
      final String collectionPath =
          ShopCategoryFireStorePathConst.shopCategoryCollection;

      final String? shopCategoryId = await iFireStoreDbCrudService.saveDocument(
        data: shopCategory.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ShopCategory Saved Successfully',
      );
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | saveShopCategory | shopCategoryId: $shopCategoryId');

      if (shopCategoryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ShopCategoryModel(id: shopCategoryId).toJson(),
          collectionPath: collectionPath,
          id: shopCategoryId,
        );
        return shopCategoryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | saveShopCategory | Error saving ShopCategory: $e');
      return null;
    }
  }

  @override
  Future<bool> updateShopCategory({
    required ShopCategoryModel shopCategory,
  }) async {
    try {
      final String? shopCategoryId = shopCategory.id;

      if (shopCategoryId != null) {
        final String collectionPath =
            ShopCategoryFireStorePathConst.shopCategoryCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: shopCategory.toJson(),
          collectionPath: collectionPath,
          id: shopCategoryId,
          successTxt: 'ShopCategory updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | updateShopCategory | Error updating ShopCategory: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteShopCategory({
    required String shopCategoryId,
  }) async {
    try {
      final String collectionPath =
          ShopCategoryFireStorePathConst.shopCategoryCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: shopCategoryId,
        successTxt: 'ShopCategory deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | deleteShopCategory | Error deleting ShopCategory: $e');
      return false;
    }
  }

  @override
  Future<ShopCategoryEntity?> getShopCategory({
    required String shopCategoryId,
  }) async {
    try {
      final String collectionPath =
          ShopCategoryFireStorePathConst.shopCategoryById(
        shopCategoryId: shopCategoryId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: shopCategoryId);

      return json != null ? ShopCategoryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | getShopCategory | error: $e');
      return null;
    }
  }

  @override
  Future<List<ShopCategoryEntity>?> getAllShopCategories() async {
    try {
      final String collectionPath =
          ShopCategoryFireStorePathConst.shopCategoryCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | getAllShopCategories | documentList Type: ${documentList.runtimeType} documentList all shopCategories: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<ShopCategoryEntity> shopCategories = documentList
            .map((data) =>
                data == null ? null : ShopCategoryEntity.fromJson(data))
            .whereType<ShopCategoryEntity>()
            .toList();

        debugPrint(
            'ShopCategoryServiceFireStoreDataSourceImpl | getAllShopCategories | all shopCategories: $shopCategories.toList().toString()} ');

        return shopCategories;
      }

      return [];
    } catch (e) {
      debugPrint(
          'ShopCategoryServiceFireStoreDataSourceImpl | getAllShopCategories | Error getting all shopCategories: $e');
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
