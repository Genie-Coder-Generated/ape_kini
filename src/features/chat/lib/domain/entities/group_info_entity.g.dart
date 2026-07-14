// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupInfoEntity _$GroupInfoEntityFromJson(
  Map<String, dynamic> json,
) =>
    GroupInfoEntity(
      imageUrl: json['imageUrl'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$GroupInfoEntityToJson(
  GroupInfoEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('imageUrl', instance.imageUrl);

  writeNotNull('title', instance.title);

  writeNotNull('description', instance.description);

  return val;
}
