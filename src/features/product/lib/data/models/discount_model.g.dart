// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiscountModel _$DiscountModelFromJson(Map<String, dynamic> json) =>
    DiscountModel(
      discountAmount: json['discountAmount'] as double?,
      discountedPrice: json['discountedPrice'] as double?,
      minUnits: json['minUnits'] as int?,
      discountType: json['discountType'] as DiscountType?,
    );

Map<String, dynamic> _$DiscountModelToJson(
  DiscountModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('discountAmount', instance.discountAmount);

  writeNotNull('discountedPrice', instance.discountedPrice);

  writeNotNull('minUnits', instance.minUnits);

  writeNotNull('discountType', instance.discountType);

  return val;
}
