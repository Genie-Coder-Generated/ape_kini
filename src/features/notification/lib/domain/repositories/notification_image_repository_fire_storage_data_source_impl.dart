import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';
import 'package:notification/data/data_sources/fire_storage_data_sources/i_data_sources/i_notification_image_service.dart';
import 'package:notification/data/data_sources/fire_store_data_sources/i_data_sources/i_notification_service_fire_store_data_source.dart';
import 'package:notification/data/models/notification_model.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_image_repository.dart';
import 'package:auth/auth.dart';

class NotificationImageRepositoryFireStorageDataSourceImpl
    extends INotificationImageRepository {
  NotificationImageRepositoryFireStorageDataSourceImpl({
    required this.iNotificationImageService,
    required this.iNotificationServiceFireStoreDataSource,
    required this.iAuthStateServiceFirebaseAuthDataSource,
  });

  final INotificationImageService iNotificationImageService;
  final INotificationServiceFireStoreDataSource
      iNotificationServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> uploadNotificationImage(
      NotificationImageData notificationImageData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      final XFile pickedFile = notificationImageData.pickedFile;

      final String? notificationId = notificationImageData.notificationId;
      final void Function(double progress)? onProgress =
          notificationImageData.onProgress;

      debugPrint(
          'NotificationImageRepositoryFireStorageDataSourceImpl | uploadNotificationImage | notificationId:$notificationId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iNotificationImageService.uploadNotificationImage(
        pickedFile: pickedFile,
        fileName: notificationId,
        userId: userId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      NotificationModel notificationModel = NotificationModel(
        id: notificationId,
      );

      bool isUpdated =
          await iNotificationServiceFireStoreDataSource.updateNotification(
        notification: notificationModel,
        userId: userId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'NotificationImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteNotificationImage(String imgUrl) async {
    try {
      bool isDeleted = await iNotificationImageService.deleteNotificationImage(
          imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'NotificationImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
