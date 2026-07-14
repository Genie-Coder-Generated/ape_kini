// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnitModel _$UnitModelFromJson(Map<String, dynamic> json) => UnitModel(
      unitId: json['unitId'] as String?,
      unitName: json['unitName'] as String?,
      shortName: json['shortName'] as String?,
      conversionFactor: json['conversionFactor'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$UnitModelToJson(
  UnitModel instance,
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
