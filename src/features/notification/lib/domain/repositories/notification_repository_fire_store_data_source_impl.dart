import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/data/models/notification_list_query.dart';
import 'package:notification/applications/data/models/notification_query.dart';
import 'package:notification/data/data_sources/fire_store_data_sources/i_data_sources/i_notification_service_fire_store_data_source.dart';

import '../../data/models/notification_model.dart';
import '../entities/notification_entity.dart';
import 'i_repositories/i_notification_repository.dart';

import 'package:auth/auth.dart';

class NotificationRepositoryFireStoreDataSourceImpl
    implements INotificationRepository {
  NotificationRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iNotificationServiceFireStoreDataSource});

  final INotificationServiceFireStoreDataSource
      iNotificationServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveNotification(
      NotificationFormData notificationFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      NotificationEntity notificationEntity =
          notificationFormData.notificationEntity;
      final NotificationModel notificationModel =
          NotificationModel.fromJson(notificationEntity.toJson());

      final String? notificationId =
          await iNotificationServiceFireStoreDataSource.saveNotification(
        notification: notificationModel,
        userId: userId,
      );

      if (notificationId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(notificationId);
    } catch (e) {
      debugPrint(
          'NotificationRepositoryFireStoreDataSourceImpl | saveNotification | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateNotification(
      NotificationFormData notificationFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      NotificationEntity notificationEntity =
          notificationFormData.notificationEntity;
      final NotificationModel notificationModel =
          NotificationModel.fromJson(notificationEntity.toJson());

      bool isUpdated =
          await iNotificationServiceFireStoreDataSource.updateNotification(
        notification: notificationModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'NotificationRepositoryFireStoreDataSourceImpl | updateNotification | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteNotification(
      NotificationDeleteData notificationDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String notificationId = notificationDeleteData.notificationId;

      bool hasDeleted =
          await iNotificationServiceFireStoreDataSource.deleteNotification(
        notificationId: notificationId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'NotificationRepositoryFireStoreDataSourceImpl | deleteNotification | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, NotificationEntity>> getNotification(
      NotificationQuery notificationQuery) async {
    try {
      final String? notificationId = notificationQuery.notificationId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (notificationId == null || userId == null) {
        return const Left<FireStoreDbFailure, NotificationEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final NotificationEntity? notification =
          await iNotificationServiceFireStoreDataSource.getNotification(
        notificationId: notificationId,
        userId: userId,
      );

      if (notification == null) {
        return const Left<DbFailure, NotificationEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, NotificationEntity>(notification);
    } catch (e) {
      debugPrint(
          'NotificationRepositoryFireStoreDataSourceImpl | getNotification | error: $e');
      return const Left<DbFailure, NotificationEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<NotificationEntity>>> getStreamAllNotifications(
      NotificationListQuery notificationListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<NotificationEntity>>>(
          iNotificationServiceFireStoreDataSource.getStreamAllNotifications(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'NotificationRepositoryFireStoreDataSourceImpl | getStreamAllNotifications | error: $e');
      return none();
    }
  }
}
