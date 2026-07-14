import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:system_announcement/system_announcement.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate SystemAnnouncement entity from json and to json
part 'system_announcement_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SystemAnnouncementEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? title;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  final DateTime? startAt;

  final DateTime? endAt;

  final DateTime? createdAt;

  final ProfileEntity? createdBy;

  final AnnouncementType? announcementType;

  final TargetAudience? targetAudience;

  final String? message;

  const SystemAnnouncementEntity({
    this.id,
    this.title,
    this.isActive,
    this.startAt,
    this.endAt,
    this.createdAt,
    this.createdBy,
    this.announcementType,
    this.targetAudience,
    this.message,
  });

  SystemAnnouncementEntity copyWith({
    String? id,
    String? title,
    bool? isActive,
    DateTime? startAt,
    DateTime? endAt,
    DateTime? createdAt,
    ProfileEntity? createdBy,
    AnnouncementType? announcementType,
    TargetAudience? targetAudience,
    String? message,
  }) {
    return SystemAnnouncementEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      isActive: isActive ?? this.isActive,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      announcementType: announcementType ?? this.announcementType,
      targetAudience: targetAudience ?? this.targetAudience,
      message: message ?? this.message,
    );
  }

  factory SystemAnnouncementEntity.fromJson(Map<String, dynamic> json) =>
      _$SystemAnnouncementEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SystemAnnouncementEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        isActive,
        startAt,
        endAt,
        createdAt,
        createdBy,
        announcementType,
        targetAudience,
        message,
      ];
}
