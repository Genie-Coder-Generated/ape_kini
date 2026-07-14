// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_reward_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralRewardEntity _$ReferralRewardEntityFromJson(
  Map<String, dynamic> json,
) =>
    ReferralRewardEntity(
      couponCode: json['couponCode'] as String?,
      amount: json['amount'] as double?,
      expiryDate: json['expiryDate'] as DateTime?,
      rewardType: json['rewardType'] as ReferralRewardType?,
    );

Map<String, dynamic> _$ReferralRewardEntityToJson(
  ReferralRewardEntity instance,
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
