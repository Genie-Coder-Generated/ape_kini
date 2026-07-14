// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_control_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccessControlEntity _$AccessControlEntityFromJson(
  Map<String, dynamic> json,
) =>
    AccessControlEntity(
      readOnlyInGrace: json['readOnlyInGrace'] as bool?,
      allowExport: json['allowExport'] as bool?,
    );

Map<String, dynamic> _$AccessControlEntityToJson(
  AccessControlEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('readOnlyInGrace', instance.readOnlyInGrace);

  writeNotNull('allowExport', instance.allowExport);

  return val;
}
