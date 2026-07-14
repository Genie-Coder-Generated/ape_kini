import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/data/models/batch_list_query.dart';
import 'package:batch/applications/data/models/batch_query.dart';
import 'package:batch/data/data_sources/fire_store_data_sources/i_data_sources/i_batch_service_fire_store_data_source.dart';

import '../../data/models/batch_model.dart';
import '../entities/batch_entity.dart';
import 'i_repositories/i_batch_repository.dart';

class BatchRepositoryFireStoreDataSourceImpl implements IBatchRepository {
  BatchRepositoryFireStoreDataSourceImpl(
      {required this.iBatchServiceFireStoreDataSource});

  final IBatchServiceFireStoreDataSource iBatchServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveBatch(
      BatchFormData batchFormData) async {
    try {
      BatchEntity batchEntity = batchFormData.batchEntity;
      final BatchModel batchModel = BatchModel.fromJson(batchEntity.toJson());

      final String shopId = batchFormData.shopId;

      final String productId = batchFormData.productId;

      final String? batchId = await iBatchServiceFireStoreDataSource.saveBatch(
        batch: batchModel,
        shopId: shopId,
        productId: productId,
      );

      if (batchId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(batchId);
    } catch (e) {
      debugPrint(
          'BatchRepositoryFireStoreDataSourceImpl | saveBatch | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateBatch(
      BatchFormData batchFormData) async {
    try {
      BatchEntity batchEntity = batchFormData.batchEntity;
      final BatchModel batchModel = BatchModel.fromJson(batchEntity.toJson());

      final String shopId = batchFormData.shopId;

      final String productId = batchFormData.productId;

      bool isUpdated = await iBatchServiceFireStoreDataSource.updateBatch(
        batch: batchModel,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'BatchRepositoryFireStoreDataSourceImpl | updateBatch | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteBatch(
      BatchDeleteData batchDeleteData) async {
    try {
      String batchId = batchDeleteData.batchId;

      String shopId = batchDeleteData.shopId;

      String productId = batchDeleteData.productId;

      bool hasDeleted = await iBatchServiceFireStoreDataSource.deleteBatch(
        batchId: batchId,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'BatchRepositoryFireStoreDataSourceImpl | deleteBatch | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, BatchEntity>> getBatch(BatchQuery batchQuery) async {
    try {
      final String? batchId = batchQuery.batchId;

      final String? shopId = batchQuery.shopId;

      final String? productId = batchQuery.productId;

      if (batchId == null || shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, BatchEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final BatchEntity? batch =
          await iBatchServiceFireStoreDataSource.getBatch(
        batchId: batchId,
        shopId: shopId,
        productId: productId,
      );

      if (batch == null) {
        return const Left<DbFailure, BatchEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, BatchEntity>(batch);
    } catch (e) {
      debugPrint(
          'BatchRepositoryFireStoreDataSourceImpl | getBatch | error: $e');
      return const Left<DbFailure, BatchEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<BatchEntity>>> getAllBatchs(
      BatchListQuery batchListQuery) async {
    try {
      final String? shopId = batchListQuery.shopId;

      final String? productId = batchListQuery.productId;

      if (shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, List<BatchEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<BatchEntity>? allBatchs =
          await iBatchServiceFireStoreDataSource.getAllBatchs(
        shopId: shopId,
        productId: productId,
      );

      if (allBatchs != null) {
        return Right<IFailure, List<BatchEntity>>(allBatchs);
      }

      return const Left<DbFailure, List<BatchEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'BatchRepositoryFireStoreDataSourceImpl | getAllBatchs | error: $e');
      return const Left<DbFailure, List<BatchEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
