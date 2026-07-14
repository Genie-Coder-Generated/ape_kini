// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_rule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommissionRuleModel _$CommissionRuleModelFromJson(Map<String, dynamic> json) =>
    CommissionRuleModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      commissionPercent: json['commissionPercent'] as double?,
      minAmount: json['minAmount'] as double?,
      maxAmount: json['maxAmount'] as double?,
      isActive: json['isActive'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      appliesTo: json['appliesTo'] as CommissionAppliesTo?,
    );

Map<String, dynamic> _$CommissionRuleModelToJson(
  CommissionRuleModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('name', instance.name);

  writeNotNull('description', instance.description);

  writeNotNull('commissionPercent', instance.commissionPercent);

  writeNotNull('minAmount', instance.minAmount);

  writeNotNull('maxAmount', instance.maxAmount);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('appliesTo', instance.appliesTo);

  return val;
}
