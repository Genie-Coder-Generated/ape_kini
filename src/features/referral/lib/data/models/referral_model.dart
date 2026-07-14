import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:referral/domain/entities/referral_entity.dart';
// import 'package:referral/referral.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Referral entity from json and to json
part 'referral_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReferralModel extends ReferralEntity {
  const ReferralModel({
    super.id,
    super.referralCode,
    super.rewardAmount,
    super.rewardGrantedAt,
    super.createdAt,
    super.referredUser,
    super.status,
    super.rewardType,
  });

  factory ReferralModel.fromJson(Map<String, dynamic> json) =>
      _$ReferralModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReferralModelToJson(this);
}
