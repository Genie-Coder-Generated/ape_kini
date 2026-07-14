import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_list_query.dart';
import 'package:batch_loss/applications/data/models/batch_loss_query.dart';
import 'package:batch_loss/data/data_sources/fire_store_data_sources/i_data_sources/i_batch_loss_service_fire_store_data_source.dart';

import '../../data/models/batch_loss_model.dart';
import '../entities/batch_loss_entity.dart';
import 'i_repositories/i_batch_loss_repository.dart';

class BatchLossRepositoryFireStoreDataSourceImpl
    implements IBatchLossRepository {
  BatchLossRepositoryFireStoreDataSourceImpl(
      {required this.iBatchLossServiceFireStoreDataSource});

  final IBatchLossServiceFireStoreDataSource
      iBatchLossServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveBatchLoss(
      BatchLossFormData batchLossFormData) async {
    try {
      BatchLossEntity batchLossEntity = batchLossFormData.batchLossEntity;
      final BatchLossModel batchLossModel =
          BatchLossModel.fromJson(batchLossEntity.toJson());

      final String shopId = batchLossFormData.shopId;

      final String branchId = batchLossFormData.branchId;

      final String? batchLossId =
          await iBatchLossServiceFireStoreDataSource.saveBatchLoss(
        batchLoss: batchLossModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (batchLossId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(batchLossId);
    } catch (e) {
      debugPrint(
          'BatchLossRepositoryFireStoreDataSourceImpl | saveBatchLoss | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateBatchLoss(
      BatchLossFormData batchLossFormData) async {
    try {
      BatchLossEntity batchLossEntity = batchLossFormData.batchLossEntity;
      final BatchLossModel batchLossModel =
          BatchLossModel.fromJson(batchLossEntity.toJson());

      final String shopId = batchLossFormData.shopId;

      final String branchId = batchLossFormData.branchId;

      bool isUpdated =
          await iBatchLossServiceFireStoreDataSource.updateBatchLoss(
        batchLoss: batchLossModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'BatchLossRepositoryFireStoreDataSourceImpl | updateBatchLoss | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteBatchLoss(
      BatchLossDeleteData batchLossDeleteData) async {
    try {
      String batchLossId = batchLossDeleteData.batchLossId;

      String shopId = batchLossDeleteData.shopId;

      String branchId = batchLossDeleteData.branchId;

      bool hasDeleted =
          await iBatchLossServiceFireStoreDataSource.deleteBatchLoss(
        batchLossId: batchLossId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'BatchLossRepositoryFireStoreDataSourceImpl | deleteBatchLoss | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, BatchLossEntity>> getBatchLoss(
      BatchLossQuery batchLossQuery) async {
    try {
      final String? batchLossId = batchLossQuery.batchLossId;

      final String? shopId = batchLossQuery.shopId;

      final String? branchId = batchLossQuery.branchId;

      if (batchLossId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, BatchLossEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final BatchLossEntity? batchLoss =
          await iBatchLossServiceFireStoreDataSource.getBatchLoss(
        batchLossId: batchLossId,
        shopId: shopId,
        branchId: branchId,
      );

      if (batchLoss == null) {
        return const Left<DbFailure, BatchLossEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, BatchLossEntity>(batchLoss);
    } catch (e) {
      debugPrint(
          'BatchLossRepositoryFireStoreDataSourceImpl | getBatchLoss | error: $e');
      return const Left<DbFailure, BatchLossEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<BatchLossEntity>>> getAllBatchLosss(
      BatchLossListQuery batchLossListQuery) async {
    try {
      final String? shopId = batchLossListQuery.shopId;

      final String? branchId = batchLossListQuery.branchId;

      if (shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, List<BatchLossEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<BatchLossEntity>? allBatchLosss =
          await iBatchLossServiceFireStoreDataSource.getAllBatchLosss(
        shopId: shopId,
        branchId: branchId,
      );

      if (allBatchLosss != null) {
        return Right<IFailure, List<BatchLossEntity>>(allBatchLosss);
      }

      return const Left<DbFailure, List<BatchLossEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'BatchLossRepositoryFireStoreDataSourceImpl | getAllBatchLosss | error: $e');
      return const Left<DbFailure, List<BatchLossEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
