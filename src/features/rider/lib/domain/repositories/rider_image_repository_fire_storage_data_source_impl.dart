import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';
import 'package:rider/data/data_sources/fire_storage_data_sources/i_data_sources/i_rider_image_service.dart';
import 'package:rider/data/data_sources/fire_store_data_sources/i_data_sources/i_rider_service_fire_store_data_source.dart';
import 'package:rider/data/models/rider_model.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_image_repository.dart';

class RiderImageRepositoryFireStorageDataSourceImpl
    extends IRiderImageRepository {
  RiderImageRepositoryFireStorageDataSourceImpl({
    required this.iRiderImageService,
    required this.iRiderServiceFireStoreDataSource,
  });

  final IRiderImageService iRiderImageService;
  final IRiderServiceFireStoreDataSource iRiderServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadRiderImage(
      RiderImageData riderImageData) async {
    try {
      final XFile pickedFile = riderImageData.pickedFile;

      final String? riderId = riderImageData.riderId;
      final void Function(double progress)? onProgress =
          riderImageData.onProgress;

      debugPrint(
          'RiderImageRepositoryFireStorageDataSourceImpl | uploadRiderImage | riderId:$riderId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iRiderImageService.uploadRiderImage(
        pickedFile: pickedFile,
        fileName: riderId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      RiderModel riderModel = RiderModel(
        id: riderId,
      );

      bool isUpdated = await iRiderServiceFireStoreDataSource.updateRider(
        rider: riderModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'RiderImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRiderImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iRiderImageService.deleteRiderImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'RiderImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
