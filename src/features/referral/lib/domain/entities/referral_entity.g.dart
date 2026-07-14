// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralEntity _$ReferralEntityFromJson(
  Map<String, dynamic> json,
) =>
    ReferralEntity(
      id: json['id'] as String?,
      referralCode: json['referralCode'] as String?,
      rewardAmount: json['rewardAmount'] as double?,
      rewardGrantedAt: json['rewardGrantedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      referredUser: json['referredUser'] == null
          ? null
          : ProfileEntity.fromJson(
              json['referredUser'] as Map<String, dynamic>,
            ),
      status: json['status'] as ReferralStatus?,
      rewardType: json['rewardType'] as ReferralRewardType?,
    );

Map<String, dynamic> _$ReferralEntityToJson(
  ReferralEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('referralCode', instance.referralCode);

  writeNotNull('rewardAmount', instance.rewardAmount);

  writeNotNull('rewardGrantedAt', instance.rewardGrantedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('referredUser', instance.referredUser);

  writeNotNull('status', instance.status);

  writeNotNull('rewardType', instance.rewardType);

  return val;
}
