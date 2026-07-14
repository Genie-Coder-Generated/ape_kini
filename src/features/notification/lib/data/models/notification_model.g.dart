// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      userId: json['userId'] as String?,
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      isRead: json['isRead'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      notificationType: json['notificationType'] as NotificationType?,
    );

Map<String, dynamic> _$NotificationModelToJson(
  NotificationModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userId', instance.userId);

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('title', instance.title);

  writeNotNull('message', instance.message);

  writeNotNull('isRead', instance.isRead);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('shop', instance.shop);

  writeNotNull('notificationType', instance.notificationType);

  return val;
}
