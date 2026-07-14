// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductUnitModel _$ProductUnitModelFromJson(Map<String, dynamic> json) =>
    ProductUnitModel(
      conversionFactor: json['conversionFactor'] as double?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ProductUnitModelToJson(
  ProductUnitModel instance,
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
