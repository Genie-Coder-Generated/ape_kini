// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnitEntity _$UnitEntityFromJson(
  Map<String, dynamic> json,
) =>
    UnitEntity(
      unitId: json['unitId'] as String?,
      unitName: json['unitName'] as String?,
      shortName: json['shortName'] as String?,
      conversionFactor: json['conversionFactor'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$UnitEntityToJson(
  UnitEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('unitId', instance.unitId);

  writeNotNull('unitName', instance.unitName);

  writeNotNull('shortName', instance.shortName);

  writeNotNull('conversionFactor', instance.conversionFactor);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
