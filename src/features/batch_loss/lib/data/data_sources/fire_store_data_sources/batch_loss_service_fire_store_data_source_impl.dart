import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/constants/batch_loss_fire_store_path_const.dart';
import 'i_data_sources/i_batch_loss_service_fire_store_data_source.dart';

import '../../../domain/entities/batch_loss_entity.dart';
import '../../models/batch_loss_model.dart';

class BatchLossServiceFireStoreDataSourceImpl
    implements IBatchLossServiceFireStoreDataSource {
  BatchLossServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveBatchLoss({
    required BatchLossModel batchLoss,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          BatchLossFireStorePathConst.batchLossCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? batchLossId = await iFireStoreDbCrudService.saveDocument(
        data: batchLoss.toJson(),
        collectionPath: collectionPath,
        successTxt: 'BatchLoss Saved Successfully',
      );
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | saveBatchLoss | batchLossId: $batchLossId');

      if (batchLossId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: BatchLossModel(id: batchLossId).toJson(),
          collectionPath: collectionPath,
          id: batchLossId,
        );
        return batchLossId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | saveBatchLoss | Error saving BatchLoss: $e');
      return null;
    }
  }

  @override
  Future<bool> updateBatchLoss({
    required BatchLossModel batchLoss,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? batchLossId = batchLoss.id;

      if (batchLossId != null) {
        final String collectionPath =
            BatchLossFireStorePathConst.batchLossCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: batchLoss.toJson(),
          collectionPath: collectionPath,
          id: batchLossId,
          successTxt: 'BatchLoss updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | updateBatchLoss | Error updating BatchLoss: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteBatchLoss({
    required String batchLossId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          BatchLossFireStorePathConst.batchLossCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: batchLossId,
        successTxt: 'BatchLoss deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | deleteBatchLoss | Error deleting BatchLoss: $e');
      return false;
    }
  }

  @override
  Future<BatchLossEntity?> getBatchLoss({
    required String batchLossId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = BatchLossFireStorePathConst.batchLossById(
        batchLossId: batchLossId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: batchLossId);

      return json != null ? BatchLossModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | getBatchLoss | error: $e');
      return null;
    }
  }

  @override
  Future<List<BatchLossEntity>?> getAllBatchLosss({
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          BatchLossFireStorePathConst.batchLossCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | getAllBatchLosss | documentList Type: ${documentList.runtimeType} documentList all batchLosss: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<BatchLossEntity> batchLosss = documentList
            .map((data) => data == null ? null : BatchLossEntity.fromJson(data))
            .whereType<BatchLossEntity>()
            .toList();

        debugPrint(
            'BatchLossServiceFireStoreDataSourceImpl | getAllBatchLosss | all batchLosss: $batchLosss.toList().toString()} ');

        return batchLosss;
      }

      return [];
    } catch (e) {
      debugPrint(
          'BatchLossServiceFireStoreDataSourceImpl | getAllBatchLosss | Error getting all batchLosss: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'expiredAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
