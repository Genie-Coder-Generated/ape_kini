import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/data/models/notification_list_query.dart';
import 'package:notification/applications/data/models/notification_query.dart';

import '../../entities/notification_entity.dart';

abstract class INotificationRepository {
  Future<Either<IFailure, String>> saveNotification(
      NotificationFormData notificationFormData);
  Future<Either<IFailure, bool>> updateNotification(
      NotificationFormData notificationFormData);
  Future<Either<IFailure, bool>> deleteNotification(
      NotificationDeleteData notificationDeleteData);
  Future<Either<IFailure, NotificationEntity>> getNotification(
      NotificationQuery notificationQuery);

  Option<Stream<List<NotificationEntity>>> getStreamAllNotifications(
      NotificationListQuery notificationListQuery);
}
