import 'package:referral/data/models/referral_model.dart';
import 'package:referral/domain/entities/referral_entity.dart';

extension ReferralModelToEntity on ReferralModel {
  ReferralEntity toEntity() {
    return ReferralEntity(
        id: id,
        referralCode: referralCode,
        rewardAmount: rewardAmount,
        rewardGrantedAt: rewardGrantedAt,
        createdAt: createdAt,
        referredUser: referredUser,
        status: status,
        rewardType: rewardType);
  }
}

extension ReferralEntityToModel on ReferralEntity {
  ReferralModel toModel() {
    return ReferralModel(
        id: id,
        referralCode: referralCode,
        rewardAmount: rewardAmount,
        rewardGrantedAt: rewardGrantedAt,
        createdAt: createdAt,
        referredUser: referredUser,
        status: status,
        rewardType: rewardType);
  }
}
