import 'package:json_annotation/json_annotation.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
// import 'package:activity_log/activity_log.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ActivityLog entity from json and to json
part 'activity_log_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ActivityLogModel extends ActivityLogEntity {
  const ActivityLogModel({
    super.entityId,
    super.id,
    super.action,
    super.entityType,
    super.ipAddress,
    super.createdAt,
    super.admin,
    super.changes,
  });

  factory ActivityLogModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ActivityLogModelToJson(this);
}
