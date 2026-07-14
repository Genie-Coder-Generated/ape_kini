import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:referral/referral.dart';

// Auto generate Referral entity from json and to json
part 'referral_reward_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReferralRewardEntity extends Equatable {
  // todo! create your required fields

  final String? couponCode;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? expiryDate;

  final ReferralRewardType? rewardType;

  const ReferralRewardEntity({
    this.couponCode,
    this.amount,
    this.expiryDate,
    this.rewardType,
  });

  ReferralRewardEntity copyWith({
    String? couponCode,
    double? amount,
    DateTime? expiryDate,
    ReferralRewardType? rewardType,
  }) {
    return ReferralRewardEntity(
      couponCode: couponCode ?? this.couponCode,
      amount: amount ?? this.amount,
      expiryDate: expiryDate ?? this.expiryDate,
      rewardType: rewardType ?? this.rewardType,
    );
  }

  factory ReferralRewardEntity.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralRewardEntityToJson(this);

  @override
  List<Object?> get props => [
        couponCode,
        amount,
        expiryDate,
        rewardType,
      ];
}
