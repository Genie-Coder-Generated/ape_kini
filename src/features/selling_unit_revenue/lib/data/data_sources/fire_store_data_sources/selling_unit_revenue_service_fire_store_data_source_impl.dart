import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_fire_store_path_const.dart';
import 'i_data_sources/i_selling_unit_revenue_service_fire_store_data_source.dart';

import '../../../domain/entities/selling_unit_revenue_entity.dart';
import '../../models/selling_unit_revenue_model.dart';

class SellingUnitRevenueServiceFireStoreDataSourceImpl
    implements ISellingUnitRevenueServiceFireStoreDataSource {
  SellingUnitRevenueServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSellingUnitRevenue({
    required SellingUnitRevenueModel sellingUnitRevenue,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          SellingUnitRevenueFireStorePathConst.sellingUnitRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      final String? sellingUnitRevenueId =
          await iFireStoreDbCrudService.saveDocument(
        data: sellingUnitRevenue.toJson(),
        collectionPath: collectionPath,
        successTxt: 'SellingUnitRevenue Saved Successfully',
      );
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | saveSellingUnitRevenue | sellingUnitRevenueId: $sellingUnitRevenueId');

      if (sellingUnitRevenueId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SellingUnitRevenueModel(id: sellingUnitRevenueId).toJson(),
          collectionPath: collectionPath,
          id: sellingUnitRevenueId,
        );
        return sellingUnitRevenueId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | saveSellingUnitRevenue | Error saving SellingUnitRevenue: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSellingUnitRevenue({
    required SellingUnitRevenueModel sellingUnitRevenue,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String? sellingUnitRevenueId = sellingUnitRevenue.id;

      if (sellingUnitRevenueId != null) {
        final String collectionPath =
            SellingUnitRevenueFireStorePathConst.sellingUnitRevenueCollection(
          shopId: shopId,
          productId: productId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: sellingUnitRevenue.toJson(),
          collectionPath: collectionPath,
          id: sellingUnitRevenueId,
          successTxt: 'SellingUnitRevenue updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | updateSellingUnitRevenue | Error updating SellingUnitRevenue: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSellingUnitRevenue({
    required String sellingUnitRevenueId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          SellingUnitRevenueFireStorePathConst.sellingUnitRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: sellingUnitRevenueId,
        successTxt: 'SellingUnitRevenue deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | deleteSellingUnitRevenue | Error deleting SellingUnitRevenue: $e');
      return false;
    }
  }

  @override
  Future<SellingUnitRevenueEntity?> getSellingUnitRevenue({
    required String sellingUnitRevenueId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          SellingUnitRevenueFireStorePathConst.sellingUnitRevenueById(
        sellingUnitRevenueId: sellingUnitRevenueId,
        shopId: shopId,
        productId: productId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: sellingUnitRevenueId);

      return json != null ? SellingUnitRevenueModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | getSellingUnitRevenue | error: $e');
      return null;
    }
  }

  @override
  Future<List<SellingUnitRevenueEntity>?> getAllSellingUnitRevenues({
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          SellingUnitRevenueFireStorePathConst.sellingUnitRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | getAllSellingUnitRevenues | documentList Type: ${documentList.runtimeType} documentList all sellingUnitRevenues: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<SellingUnitRevenueEntity> sellingUnitRevenues = documentList
            .map((data) =>
                data == null ? null : SellingUnitRevenueEntity.fromJson(data))
            .whereType<SellingUnitRevenueEntity>()
            .toList();

        debugPrint(
            'SellingUnitRevenueServiceFireStoreDataSourceImpl | getAllSellingUnitRevenues | all sellingUnitRevenues: $sellingUnitRevenues.toList().toString()} ');

        return sellingUnitRevenues;
      }

      return [];
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueServiceFireStoreDataSourceImpl | getAllSellingUnitRevenues | Error getting all sellingUnitRevenues: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'date',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
