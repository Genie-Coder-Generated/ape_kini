import 'package:referral/data/models/referral_reward_model.dart';
import 'package:referral/domain/entities/referral_reward_entity.dart';

extension ReferralRewardModelToEntity on ReferralRewardModel {
  ReferralRewardEntity toEntity() {
    return ReferralRewardEntity(
        couponCode: couponCode,
        amount: amount,
        expiryDate: expiryDate,
        rewardType: rewardType);
  }
}

extension ReferralRewardEntityToModel on ReferralRewardEntity {
  ReferralRewardModel toModel() {
    return ReferralRewardModel(
        couponCode: couponCode,
        amount: amount,
        expiryDate: expiryDate,
        rewardType: rewardType);
  }
}
