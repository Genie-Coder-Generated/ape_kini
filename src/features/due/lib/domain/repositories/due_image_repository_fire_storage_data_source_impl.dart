import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:due/applications/data/models/due_image_data.dart';
import 'package:due/data/data_sources/fire_storage_data_sources/i_data_sources/i_due_image_service.dart';
import 'package:due/data/data_sources/fire_store_data_sources/i_data_sources/i_due_service_fire_store_data_source.dart';
import 'package:due/data/models/due_model.dart';
import 'package:due/domain/repositories/i_repositories/i_due_image_repository.dart';

class DueImageRepositoryFireStorageDataSourceImpl extends IDueImageRepository {
  DueImageRepositoryFireStorageDataSourceImpl({
    required this.iDueImageService,
    required this.iDueServiceFireStoreDataSource,
  });

  final IDueImageService iDueImageService;
  final IDueServiceFireStoreDataSource iDueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadDueImage(
      DueImageData dueImageData) async {
    try {
      final String shopId = dueImageData.shopId;

      final String customerId = dueImageData.customerId;

      final XFile pickedFile = dueImageData.pickedFile;

      final String? dueId = dueImageData.dueId;
      final void Function(double progress)? onProgress =
          dueImageData.onProgress;

      debugPrint(
          'DueImageRepositoryFireStorageDataSourceImpl | uploadDueImage | dueId:$dueId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iDueImageService.uploadDueImage(
        pickedFile: pickedFile,
        fileName: dueId,
        shopId: shopId,
        customerId: customerId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      DueModel dueModel = DueModel(
        id: dueId,
      );

      bool isUpdated = await iDueServiceFireStoreDataSource.updateDue(
        due: dueModel,
        shopId: shopId,
        customerId: customerId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'DueImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDueImage(String imgUrl) async {
    try {
      bool isDeleted = await iDueImageService.deleteDueImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'DueImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
