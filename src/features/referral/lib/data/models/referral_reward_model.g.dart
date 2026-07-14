// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_reward_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralRewardModel _$ReferralRewardModelFromJson(Map<String, dynamic> json) =>
    ReferralRewardModel(
      couponCode: json['couponCode'] as String?,
      amount: json['amount'] as double?,
      expiryDate: json['expiryDate'] as DateTime?,
      rewardType: json['rewardType'] as ReferralRewardType?,
    );

Map<String, dynamic> _$ReferralRewardModelToJson(
  ReferralRewardModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('couponCode', instance.couponCode);

  writeNotNull('amount', instance.amount);

  writeNotNull('expiryDate', instance.expiryDate);

  writeNotNull('rewardType', instance.rewardType);

  return val;
}
