// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_policy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReturnPolicyModel _$ReturnPolicyModelFromJson(Map<String, dynamic> json) =>
    ReturnPolicyModel(
      allowedReasons: json['allowedReasons'] as List<ReturnReason>?,
      disallowedReasons: json['disallowedReasons'] as List<ReturnReason>?,
      maxDaysAfterPurchase: json['maxDaysAfterPurchase'] as int?,
      allowReturn: json['allowReturn'] as bool?,
    );

Map<String, dynamic> _$ReturnPolicyModelToJson(
  ReturnPolicyModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('allowedReasons', instance.allowedReasons);

  writeNotNull('disallowedReasons', instance.disallowedReasons);

  writeNotNull('maxDaysAfterPurchase', instance.maxDaysAfterPurchase);

  writeNotNull('allowReturn', instance.allowReturn);

  return val;
}
