// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_unit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductUnitEntity _$ProductUnitEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductUnitEntity(
      conversionFactor: json['conversionFactor'] as double?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ProductUnitEntityToJson(
  ProductUnitEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('conversionFactor', instance.conversionFactor);

  writeNotNull('name', instance.name);

  return val;
}
