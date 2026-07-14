// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_log_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityLogEntity _$ActivityLogEntityFromJson(
  Map<String, dynamic> json,
) =>
    ActivityLogEntity(
      entityId: json['entityId'] as String?,
      id: json['id'] as String?,
      action: json['action'] as String?,
      entityType: json['entityType'] as String?,
      ipAddress: json['ipAddress'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      admin: json['admin'] == null
          ? null
          : ProfileEntity.fromJson(
              json['admin'] as Map<String, dynamic>,
            ),
      changes: json['changes'] as String?,
    );

Map<String, dynamic> _$ActivityLogEntityToJson(
  ActivityLogEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('entityId', instance.entityId);

  writeNotNull('id', instance.id);

  writeNotNull('action', instance.action);

  writeNotNull('entityType', instance.entityType);

  writeNotNull('ipAddress', instance.ipAddress);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('admin', instance.admin);

  writeNotNull('changes', instance.changes);

  return val;
}
