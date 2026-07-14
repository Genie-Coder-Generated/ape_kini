// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_condition_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommissionConditionEntity _$CommissionConditionEntityFromJson(
  Map<String, dynamic> json,
) =>
    CommissionConditionEntity(
      minOrderAmount: json['minOrderAmount'] as double?,
      maxOrderAmount: json['maxOrderAmount'] as double?,
      categoryRestriction: json['categoryRestriction'] as List<String>?,
    );

Map<String, dynamic> _$CommissionConditionEntityToJson(
  CommissionConditionEntity instance,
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
