import 'package:notification/data/models/notification_model.dart';
import 'package:notification/domain/entities/notification_entity.dart';

extension NotificationModelToEntity on NotificationModel {
  NotificationEntity toEntity() {
    return NotificationEntity(
        userId: userId,
        id: id,
        imgUrl: imgUrl,
        title: title,
        message: message,
        isRead: isRead,
        createdAt: createdAt,
        shop: shop,
        notificationType: notificationType);
  }
}

extension NotificationEntityToModel on NotificationEntity {
  NotificationModel toModel() {
    return NotificationModel(
        userId: userId,
        id: id,
        imgUrl: imgUrl,
        title: title,
        message: message,
        isRead: isRead,
        createdAt: createdAt,
        shop: shop,
        notificationType: notificationType);
  }
}
