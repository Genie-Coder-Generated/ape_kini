import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';
import 'package:staff/data/data_sources/fire_storage_data_sources/i_data_sources/i_staff_image_service.dart';
import 'package:staff/data/data_sources/fire_store_data_sources/i_data_sources/i_staff_service_fire_store_data_source.dart';
import 'package:staff/data/models/staff_model.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_image_repository.dart';

class StaffImageRepositoryFireStorageDataSourceImpl
    extends IStaffImageRepository {
  StaffImageRepositoryFireStorageDataSourceImpl({
    required this.iStaffImageService,
    required this.iStaffServiceFireStoreDataSource,
  });

  final IStaffImageService iStaffImageService;
  final IStaffServiceFireStoreDataSource iStaffServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadStaffImage(
      StaffImageData staffImageData) async {
    try {
      final String shopId = staffImageData.shopId;

      final XFile pickedFile = staffImageData.pickedFile;

      final String? staffId = staffImageData.staffId;
      final void Function(double progress)? onProgress =
          staffImageData.onProgress;

      debugPrint(
          'StaffImageRepositoryFireStorageDataSourceImpl | uploadStaffImage | staffId:$staffId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iStaffImageService.uploadStaffImage(
        pickedFile: pickedFile,
        fileName: staffId,
        shopId: shopId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      StaffModel staffModel = StaffModel(
        userId: staffId,
      );

      bool isUpdated = await iStaffServiceFireStoreDataSource.updateStaff(
        staff: staffModel,
        shopId: shopId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'StaffImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteStaffImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iStaffImageService.deleteStaffImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'StaffImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
