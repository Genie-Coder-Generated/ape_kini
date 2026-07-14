import 'package:notification/data/enums/notification_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:notification/domain/entities/notification_entity.dart';
// import 'package:notification/notification.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Notification entity from json and to json
part 'notification_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class NotificationModel extends NotificationEntity {
  const NotificationModel({
    super.userId,
    super.id,
    super.imgUrl,
    super.title,
    super.message,
    super.isRead,
    super.createdAt,
    super.shop,
    super.notificationType,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}
