// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_control_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccessControlModel _$AccessControlModelFromJson(Map<String, dynamic> json) =>
    AccessControlModel(
      readOnlyInGrace: json['readOnlyInGrace'] as bool?,
      allowExport: json['allowExport'] as bool?,
    );

Map<String, dynamic> _$AccessControlModelToJson(
  AccessControlModel instance,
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
