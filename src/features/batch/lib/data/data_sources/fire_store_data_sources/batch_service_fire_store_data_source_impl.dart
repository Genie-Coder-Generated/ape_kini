import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:batch/constants/batch_fire_store_path_const.dart';
import 'i_data_sources/i_batch_service_fire_store_data_source.dart';

import '../../../domain/entities/batch_entity.dart';
import '../../models/batch_model.dart';

class BatchServiceFireStoreDataSourceImpl
    implements IBatchServiceFireStoreDataSource {
  BatchServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveBatch({
    required BatchModel batch,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath = BatchFireStorePathConst.batchCollection(
        shopId: shopId,
        productId: productId,
      );

      final String? batchId = await iFireStoreDbCrudService.saveDocument(
        data: batch.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Batch Saved Successfully',
      );
      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | saveBatch | batchId: $batchId');

      if (batchId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: BatchModel(batchId: batchId).toJson(),
          collectionPath: collectionPath,
          id: batchId,
        );
        return batchId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | saveBatch | Error saving Batch: $e');
      return null;
    }
  }

  @override
  Future<bool> updateBatch({
    required BatchModel batch,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String? batchId = batch.batchId;

      if (batchId != null) {
        final String collectionPath = BatchFireStorePathConst.batchCollection(
          shopId: shopId,
          productId: productId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: batch.toJson(),
          collectionPath: collectionPath,
          id: batchId,
          successTxt: 'Batch updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | updateBatch | Error updating Batch: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteBatch({
    required String batchId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath = BatchFireStorePathConst.batchCollection(
        shopId: shopId,
        productId: productId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: batchId,
        successTxt: 'Batch deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | deleteBatch | Error deleting Batch: $e');
      return false;
    }
  }

  @override
  Future<BatchEntity?> getBatch({
    required String batchId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath = BatchFireStorePathConst.batchById(
        batchId: batchId,
        shopId: shopId,
        productId: productId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: batchId);

      return json != null ? BatchModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('BatchServiceFireStoreDataSourceImpl | getBatch | error: $e');
      return null;
    }
  }

  @override
  Future<List<BatchEntity>?> getAllBatchs({
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath = BatchFireStorePathConst.batchCollection(
        shopId: shopId,
        productId: productId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | getAllBatchs | documentList Type: ${documentList.runtimeType} documentList all batchs: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<BatchEntity> batchs = documentList
            .map((data) => data == null ? null : BatchEntity.fromJson(data))
            .whereType<BatchEntity>()
            .toList();

        debugPrint(
            'BatchServiceFireStoreDataSourceImpl | getAllBatchs | all batchs: $batchs.toList().toString()} ');

        return batchs;
      }

      return [];
    } catch (e) {
      debugPrint(
          'BatchServiceFireStoreDataSourceImpl | getAllBatchs | Error getting all batchs: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'expiredDate',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
