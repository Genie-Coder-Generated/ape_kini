import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
// import 'package:system_announcement/system_announcement.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SystemAnnouncement entity from json and to json
part 'system_announcement_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SystemAnnouncementModel extends SystemAnnouncementEntity {
  const SystemAnnouncementModel({
    super.id,
    super.title,
    super.isActive,
    super.startAt,
    super.endAt,
    super.createdAt,
    super.createdBy,
    super.announcementType,
    super.targetAudience,
    super.message,
  });

  factory SystemAnnouncementModel.fromJson(Map<String, dynamic> json) =>
      _$SystemAnnouncementModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SystemAnnouncementModelToJson(this);
}
