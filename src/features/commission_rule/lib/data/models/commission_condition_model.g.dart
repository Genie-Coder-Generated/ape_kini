// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_condition_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommissionConditionModel _$CommissionConditionModelFromJson(
        Map<String, dynamic> json) =>
    CommissionConditionModel(
      minOrderAmount: json['minOrderAmount'] as double?,
      maxOrderAmount: json['maxOrderAmount'] as double?,
      categoryRestriction: json['categoryRestriction'] as List<String>?,
    );

Map<String, dynamic> _$CommissionConditionModelToJson(
  CommissionConditionModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('minOrderAmount', instance.minOrderAmount);

  writeNotNull('maxOrderAmount', instance.maxOrderAmount);

  writeNotNull('categoryRestriction', instance.categoryRestriction);

  return val;
}
