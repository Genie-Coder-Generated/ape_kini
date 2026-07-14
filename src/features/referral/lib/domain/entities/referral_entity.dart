import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:referral/referral.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Referral entity from json and to json
part 'referral_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReferralEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? referralCode;

  @JsonKey(defaultValue: 0)
  final double? rewardAmount;

  final DateTime? rewardGrantedAt;

  final DateTime? createdAt;

  final ProfileEntity? referredUser;

  final ReferralStatus? status;

  final ReferralRewardType? rewardType;

  const ReferralEntity({
    this.id,
    this.referralCode,
    this.rewardAmount,
    this.rewardGrantedAt,
    this.createdAt,
    this.referredUser,
    this.status,
    this.rewardType,
  });

  ReferralEntity copyWith({
    String? id,
    String? referralCode,
    double? rewardAmount,
    DateTime? rewardGrantedAt,
    DateTime? createdAt,
    ProfileEntity? referredUser,
    ReferralStatus? status,
    ReferralRewardType? rewardType,
  }) {
    return ReferralEntity(
      id: id ?? this.id,
      referralCode: referralCode ?? this.referralCode,
      rewardAmount: rewardAmount ?? this.rewardAmount,
      rewardGrantedAt: rewardGrantedAt ?? this.rewardGrantedAt,
      createdAt: createdAt ?? this.createdAt,
      referredUser: referredUser ?? this.referredUser,
      status: status ?? this.status,
      rewardType: rewardType ?? this.rewardType,
    );
  }

  factory ReferralEntity.fromJson(Map<String, dynamic> json) =>
      _$ReferralEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        referralCode,
        rewardAmount,
        rewardGrantedAt,
        createdAt,
        referredUser,
        status,
        rewardType,
      ];
}
