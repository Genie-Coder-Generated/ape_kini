import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';
import 'package:admin/data/data_sources/fire_storage_data_sources/i_data_sources/i_admin_image_service.dart';
import 'package:admin/data/data_sources/fire_store_data_sources/i_data_sources/i_admin_service_fire_store_data_source.dart';
import 'package:admin/data/models/admin_model.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_image_repository.dart';

class AdminImageRepositoryFireStorageDataSourceImpl
    extends IAdminImageRepository {
  AdminImageRepositoryFireStorageDataSourceImpl({
    required this.iAdminImageService,
    required this.iAdminServiceFireStoreDataSource,
  });

  final IAdminImageService iAdminImageService;
  final IAdminServiceFireStoreDataSource iAdminServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadAdminImage(
      AdminImageData adminImageData) async {
    try {
      final XFile pickedFile = adminImageData.pickedFile;

      final String? adminId = adminImageData.adminId;
      final void Function(double progress)? onProgress =
          adminImageData.onProgress;

      debugPrint(
          'AdminImageRepositoryFireStorageDataSourceImpl | uploadAdminImage | adminId:$adminId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iAdminImageService.uploadAdminImage(
        pickedFile: pickedFile,
        fileName: adminId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      AdminModel adminModel = AdminModel(
        id: adminId,
      );

      bool isUpdated = await iAdminServiceFireStoreDataSource.updateAdmin(
        admin: adminModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'AdminImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteAdminImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iAdminImageService.deleteAdminImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'AdminImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
