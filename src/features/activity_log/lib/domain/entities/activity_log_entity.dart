import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:activity_log/activity_log.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate ActivityLog entity from json and to json
part 'activity_log_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ActivityLogEntity extends Equatable {
  // todo! create your required fields

  final String? entityId;

  final String? id;

  final String? action;

  final String? entityType;

  final String? ipAddress;

  final DateTime? createdAt;

  final ProfileEntity? admin;

  final String? changes;

  const ActivityLogEntity({
    this.entityId,
    this.id,
    this.action,
    this.entityType,
    this.ipAddress,
    this.createdAt,
    this.admin,
    this.changes,
  });

  ActivityLogEntity copyWith({
    String? entityId,
    String? id,
    String? action,
    String? entityType,
    String? ipAddress,
    DateTime? createdAt,
    ProfileEntity? admin,
    String? changes,
  }) {
    return ActivityLogEntity(
      entityId: entityId ?? this.entityId,
      id: id ?? this.id,
      action: action ?? this.action,
      entityType: entityType ?? this.entityType,
      ipAddress: ipAddress ?? this.ipAddress,
      createdAt: createdAt ?? this.createdAt,
      admin: admin ?? this.admin,
      changes: changes ?? this.changes,
    );
  }

  factory ActivityLogEntity.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityLogEntityToJson(this);

  @override
  List<Object?> get props => [
        entityId,
        id,
        action,
        entityType,
        ipAddress,
        createdAt,
        admin,
        changes,
      ];
}
