import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_profile/constants/shop_profile_fire_store_path_const.dart';
import 'i_data_sources/i_shop_profile_service_fire_store_data_source.dart';

import '../../../domain/entities/shop_profile_entity.dart';
import '../../models/shop_profile_model.dart';

class ShopProfileServiceFireStoreDataSourceImpl
    implements IShopProfileServiceFireStoreDataSource {
  ShopProfileServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveShopProfile({
    required ShopProfileModel shopProfile,
  }) async {
    try {
      final String collectionPath =
          ShopProfileFireStorePathConst.shopProfileCollection;

      final String? shopProfileId = await iFireStoreDbCrudService.saveDocument(
        data: shopProfile.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ShopProfile Saved Successfully',
      );
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | saveShopProfile | shopProfileId: $shopProfileId');

      if (shopProfileId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ShopProfileModel(id: shopProfileId).toJson(),
          collectionPath: collectionPath,
          id: shopProfileId,
        );
        return shopProfileId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | saveShopProfile | Error saving ShopProfile: $e');
      return null;
    }
  }

  @override
  Future<bool> updateShopProfile({
    required ShopProfileModel shopProfile,
  }) async {
    try {
      final String? shopProfileId = shopProfile.id;

      if (shopProfileId != null) {
        final String collectionPath =
            ShopProfileFireStorePathConst.shopProfileCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: shopProfile.toJson(),
          collectionPath: collectionPath,
          id: shopProfileId,
          successTxt: 'ShopProfile updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | updateShopProfile | Error updating ShopProfile: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteShopProfile({
    required String shopProfileId,
  }) async {
    try {
      final String collectionPath =
          ShopProfileFireStorePathConst.shopProfileCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: shopProfileId,
        successTxt: 'ShopProfile deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | deleteShopProfile | Error deleting ShopProfile: $e');
      return false;
    }
  }

  @override
  Future<ShopProfileEntity?> getShopProfile({
    required String shopProfileId,
  }) async {
    try {
      final String collectionPath =
          ShopProfileFireStorePathConst.shopProfileById(
        shopProfileId: shopProfileId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: shopProfileId);

      return json != null ? ShopProfileModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | getShopProfile | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ShopProfileEntity>>? getStreamAllShopProfiles() {
    try {
      final String collectionPath =
          ShopProfileFireStorePathConst.shopProfileCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => ShopProfileModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ShopProfileServiceFireStoreDataSourceImpl | getStreamAllShopProfiles | error: $e');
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
