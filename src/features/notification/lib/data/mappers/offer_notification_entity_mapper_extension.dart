import 'package:notification/data/models/offer_notification_model.dart';
import 'package:notification/domain/entities/offer_notification_entity.dart';

extension OfferNotificationModelToEntity on OfferNotificationModel {
  OfferNotificationEntity toEntity() {
    return OfferNotificationEntity(
        id: id,
        userId: userId,
        offerId: offerId,
        title: title,
        createdAt: createdAt,
        notificationType: notificationType,
        message: message,
        isRead: isRead);
  }
}

extension OfferNotificationEntityToModel on OfferNotificationEntity {
  OfferNotificationModel toModel() {
    return OfferNotificationModel(
        id: id,
        userId: userId,
        offerId: offerId,
        title: title,
        createdAt: createdAt,
        notificationType: notificationType,
        message: message,
        isRead: isRead);
  }
}
