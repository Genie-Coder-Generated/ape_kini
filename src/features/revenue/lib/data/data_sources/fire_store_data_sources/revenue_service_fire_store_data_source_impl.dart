import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:revenue/constants/revenue_fire_store_path_const.dart';
import 'i_data_sources/i_revenue_service_fire_store_data_source.dart';

import '../../../domain/entities/revenue_entity.dart';
import '../../models/revenue_model.dart';

class RevenueServiceFireStoreDataSourceImpl
    implements IRevenueServiceFireStoreDataSource {
  RevenueServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveRevenue({
    required RevenueModel revenue,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = RevenueFireStorePathConst.revenueCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? revenueId = await iFireStoreDbCrudService.saveDocument(
        data: revenue.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Revenue Saved Successfully',
      );
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | saveRevenue | revenueId: $revenueId');

      if (revenueId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: RevenueModel(id: revenueId).toJson(),
          collectionPath: collectionPath,
          id: revenueId,
        );
        return revenueId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | saveRevenue | Error saving Revenue: $e');
      return null;
    }
  }

  @override
  Future<bool> updateRevenue({
    required RevenueModel revenue,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? revenueId = revenue.id;

      if (revenueId != null) {
        final String collectionPath =
            RevenueFireStorePathConst.revenueCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: revenue.toJson(),
          collectionPath: collectionPath,
          id: revenueId,
          successTxt: 'Revenue updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | updateRevenue | Error updating Revenue: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteRevenue({
    required String revenueId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = RevenueFireStorePathConst.revenueCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: revenueId,
        successTxt: 'Revenue deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | deleteRevenue | Error deleting Revenue: $e');
      return false;
    }
  }

  @override
  Future<RevenueEntity?> getRevenue({
    required String revenueId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = RevenueFireStorePathConst.revenueById(
        revenueId: revenueId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: revenueId);

      return json != null ? RevenueModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | getRevenue | error: $e');
      return null;
    }
  }

  @override
  Future<List<RevenueEntity>?> getAllRevenues({
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = RevenueFireStorePathConst.revenueCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | getAllRevenues | documentList Type: ${documentList.runtimeType} documentList all revenues: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<RevenueEntity> revenues = documentList
            .map((data) => data == null ? null : RevenueEntity.fromJson(data))
            .whereType<RevenueEntity>()
            .toList();

        debugPrint(
            'RevenueServiceFireStoreDataSourceImpl | getAllRevenues | all revenues: $revenues.toList().toString()} ');

        return revenues;
      }

      return [];
    } catch (e) {
      debugPrint(
          'RevenueServiceFireStoreDataSourceImpl | getAllRevenues | Error getting all revenues: $e');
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
