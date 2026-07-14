import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:referral/domain/entities/referral_reward_entity.dart';
// import 'package:referral/referral.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Referral entity from json and to json
part 'referral_reward_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReferralRewardModel extends ReferralRewardEntity {
  const ReferralRewardModel({
    super.couponCode,
    super.amount,
    super.expiryDate,
    super.rewardType,
  });

  factory ReferralRewardModel.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReferralRewardModelToJson(this);
}
