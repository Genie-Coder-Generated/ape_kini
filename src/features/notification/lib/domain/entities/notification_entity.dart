import 'package:notification/data/enums/notification_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:notification/notification.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Notification entity from json and to json
part 'notification_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class NotificationEntity extends Equatable {
  // todo! create your required fields

  final String? userId;

  final String? id;

  final String? imgUrl;

  final String? title;

  final String? message;

  @JsonKey(defaultValue: true)
  final bool? isRead;

  final DateTime? createdAt;

  final ProfileEntity? shop;

  final NotificationType? notificationType;

  const NotificationEntity({
    this.userId,
    this.id,
    this.imgUrl,
    this.title,
    this.message,
    this.isRead,
    this.createdAt,
    this.shop,
    this.notificationType,
  });

  NotificationEntity copyWith({
    String? userId,
    String? id,
    String? imgUrl,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
    ProfileEntity? shop,
    NotificationType? notificationType,
  }) {
    return NotificationEntity(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      shop: shop ?? this.shop,
      notificationType: notificationType ?? this.notificationType,
    );
  }

  NotificationEntity copyWithImageInfo({
    required NotificationEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory NotificationEntity.fromJson(Map<String, dynamic> json) =>
      _$NotificationEntityFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationEntityToJson(this);

  @override
  List<Object?> get props => [
        userId,
        id,
        imgUrl,
        title,
        message,
        isRead,
        createdAt,
        shop,
        notificationType,
      ];
}
