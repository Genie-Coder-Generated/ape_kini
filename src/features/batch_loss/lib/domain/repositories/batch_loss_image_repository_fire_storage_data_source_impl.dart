import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';
import 'package:batch_loss/data/data_sources/fire_storage_data_sources/i_data_sources/i_batch_loss_image_service.dart';
import 'package:batch_loss/data/data_sources/fire_store_data_sources/i_data_sources/i_batch_loss_service_fire_store_data_source.dart';
import 'package:batch_loss/data/models/batch_loss_model.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_image_repository.dart';

class BatchLossImageRepositoryFireStorageDataSourceImpl
    extends IBatchLossImageRepository {
  BatchLossImageRepositoryFireStorageDataSourceImpl({
    required this.iBatchLossImageService,
    required this.iBatchLossServiceFireStoreDataSource,
  });

  final IBatchLossImageService iBatchLossImageService;
  final IBatchLossServiceFireStoreDataSource
      iBatchLossServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadBatchLossImage(
      BatchLossImageData batchLossImageData) async {
    try {
      final String shopId = batchLossImageData.shopId;

      final String branchId = batchLossImageData.branchId;

      final XFile pickedFile = batchLossImageData.pickedFile;

      final String? batchLossId = batchLossImageData.batchLossId;
      final void Function(double progress)? onProgress =
          batchLossImageData.onProgress;

      debugPrint(
          'BatchLossImageRepositoryFireStorageDataSourceImpl | uploadBatchLossImage | batchLossId:$batchLossId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iBatchLossImageService.uploadBatchLossImage(
        pickedFile: pickedFile,
        fileName: batchLossId,
        shopId: shopId,
        branchId: branchId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      BatchLossModel batchLossModel = BatchLossModel(
        id: batchLossId,
      );

      bool isUpdated =
          await iBatchLossServiceFireStoreDataSource.updateBatchLoss(
        batchLoss: batchLossModel,
        shopId: shopId,
        branchId: branchId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'BatchLossImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteBatchLossImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iBatchLossImageService.deleteBatchLossImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'BatchLossImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
