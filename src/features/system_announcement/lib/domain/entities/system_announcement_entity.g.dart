// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_announcement_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemAnnouncementEntity _$SystemAnnouncementEntityFromJson(
  Map<String, dynamic> json,
) =>
    SystemAnnouncementEntity(
      id: json['id'] as String?,
      title: json['title'] as String?,
      isActive: json['isActive'] as bool?,
      startAt: json['startAt'] as DateTime?,
      endAt: json['endAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      createdBy: json['createdBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['createdBy'] as Map<String, dynamic>,
            ),
      announcementType: json['announcementType'] as AnnouncementType?,
      targetAudience: json['targetAudience'] as TargetAudience?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SystemAnnouncementEntityToJson(
  SystemAnnouncementEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('title', instance.title);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('startAt', instance.startAt);

  writeNotNull('endAt', instance.endAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('createdBy', instance.createdBy);

  writeNotNull('announcementType', instance.announcementType);

  writeNotNull('targetAudience', instance.targetAudience);

  writeNotNull('message', instance.message);

  return val;
}
