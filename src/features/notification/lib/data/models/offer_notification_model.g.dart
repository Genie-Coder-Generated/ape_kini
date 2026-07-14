// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferNotificationModel _$OfferNotificationModelFromJson(
        Map<String, dynamic> json) =>
    OfferNotificationModel(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      offerId: json['offerId'] as String?,
      title: json['title'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      notificationType: json['notificationType'] as NotificationType?,
      message: json['message'] as String?,
      isRead: json['isRead'] as bool?,
    );

Map<String, dynamic> _$OfferNotificationModelToJson(
  OfferNotificationModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('userId', instance.userId);

  writeNotNull('offerId', instance.offerId);

  writeNotNull('title', instance.title);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('notificationType', instance.notificationType);

  writeNotNull('message', instance.message);

  writeNotNull('isRead', instance.isRead);

  return val;
}
