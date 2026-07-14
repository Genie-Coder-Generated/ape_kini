import 'package:notification/data/enums/notification_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:notification/domain/entities/offer_notification_entity.dart';
// import 'package:notification/notification.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Notification entity from json and to json
part 'offer_notification_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OfferNotificationModel extends OfferNotificationEntity {
  const OfferNotificationModel({
    super.id,
    super.userId,
    super.offerId,
    super.title,
    super.createdAt,
    super.notificationType,
    super.message,
    super.isRead,
  });

  factory OfferNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$OfferNotificationModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OfferNotificationModelToJson(this);
}
