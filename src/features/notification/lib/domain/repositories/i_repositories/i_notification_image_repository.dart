import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';

abstract class INotificationImageRepository {
  Future<Either<IFailure, String>> uploadNotificationImage(
      NotificationImageData notificationImageData);
  Future<Either<IFailure, bool>> deleteNotificationImage(String imgUrl);
}
