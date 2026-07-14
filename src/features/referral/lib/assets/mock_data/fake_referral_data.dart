import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:referral/domain/entities/referral_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ReferralEntity> fakeReferrals = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ReferralEntity(
    id: "Referral_$i",
    referralCode: "${faker.lorem.words(3).join(' ')} $i",
    rewardAmount: i * 9 + 2,
    rewardGrantedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    referredUser: ProfileEntity(),
    status: ReferralStatus
        .values[faker.randomGenerator.integer(ReferralStatus.values.length)],
    rewardType: ReferralRewardType.values[
        faker.randomGenerator.integer(ReferralRewardType.values.length)],
  );
});
