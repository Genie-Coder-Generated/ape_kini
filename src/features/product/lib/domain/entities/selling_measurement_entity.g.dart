// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_measurement_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellingMeasurementEntity _$SellingMeasurementEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellingMeasurementEntity(
      sellingUnits: (json['sellingUnits'] as List<dynamic>?)
          ?.map((e) => SellingUnitEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      name: json['name'] as MeasurementType?,
      description: json['description'] as String?,
      defaultUnitId: json['defaultUnitId'] as String?,
      baseUnitId: json['baseUnitId'] as String?,
    );

Map<String, dynamic> _$SellingMeasurementEntityToJson(
  SellingMeasurementEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull(
    'sellingUnits',
    instance.sellingUnits?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('id', instance.id);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('name', instance.name);

  writeNotNull('description', instance.description);

  writeNotNull('defaultUnitId', instance.defaultUnitId);

  writeNotNull('baseUnitId', instance.baseUnitId);

  return val;
}
