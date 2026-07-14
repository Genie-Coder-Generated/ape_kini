import 'package:notification/data/enums/notification_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:notification/notification.dart';

// Auto generate Notification entity from json and to json
part 'offer_notification_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OfferNotificationEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? userId;

  final String? offerId;

  final String? title;

  final DateTime? createdAt;

  final NotificationType? notificationType;

  final String? message;

  @JsonKey(defaultValue: true)
  final bool? isRead;

  const OfferNotificationEntity({
    this.id,
    this.userId,
    this.offerId,
    this.title,
    this.createdAt,
    this.notificationType,
    this.message,
    this.isRead,
  });

  OfferNotificationEntity copyWith({
    String? id,
    String? userId,
    String? offerId,
    String? title,
    DateTime? createdAt,
    NotificationType? notificationType,
    String? message,
    bool? isRead,
  }) {
    return OfferNotificationEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      offerId: offerId ?? this.offerId,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      notificationType: notificationType ?? this.notificationType,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
    );
  }

  factory OfferNotificationEntity.fromJson(Map<String, dynamic> json) =>
      _$OfferNotificationEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OfferNotificationEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        userId,
        offerId,
        title,
        createdAt,
        notificationType,
        message,
        isRead,
      ];
}
