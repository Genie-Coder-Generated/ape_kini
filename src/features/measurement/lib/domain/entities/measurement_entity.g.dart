// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'measurement_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeasurementEntity _$MeasurementEntityFromJson(
  Map<String, dynamic> json,
) =>
    MeasurementEntity(
      id: json['id'] as String?,
      baseUnit: json['baseUnit'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      name: json['name'] as MeasurementType?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$MeasurementEntityToJson(
  MeasurementEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('baseUnit', instance.baseUnit);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('name', instance.name);

  writeNotNull('description', instance.description);

  return val;
}
