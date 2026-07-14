import 'package:notification/data/models/notification_model.dart';
import 'package:notification/domain/entities/notification_entity.dart';

abstract class INotificationServiceFireStoreDataSource {
  Future<String?> saveNotification({
    required NotificationModel notification,
    required String userId,
  });

  Future<bool> updateNotification({
    required NotificationModel notification,
    required String userId,
  });

  Future<bool> deleteNotification({
    required String notificationId,
    required String userId,
  });

  Future<NotificationEntity?> getNotification({
    required String notificationId,
    required String userId,
  });

  Stream<List<NotificationEntity>>? getStreamAllNotifications({
    required String userId,
  });
}
