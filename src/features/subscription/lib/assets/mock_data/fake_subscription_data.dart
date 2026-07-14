import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/domain/entities/subscription_entity.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SubscriptionEntity> fakeSubscriptions = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SubscriptionEntity(
    planId: "planId_$i",
    paymentId: "paymentId_$i",
    id: "Subscription_$i",
    planName: "${faker.lorem.words(3).join(' ')} $i",
    currency: "${faker.lorem.words(3).join(' ')} $i",
    amountPaid: i * 9 + 2,
    autoRenew: faker.randomGenerator.boolean(),
    startAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    endAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    graceEndAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    cancelledAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(),
    featuresSnapshot: PlanFeaturesEntity(),
    subscriptionStatus: SubscriptionStatus.values[
        faker.randomGenerator.integer(SubscriptionStatus.values.length)],
    lockReason: LockReason
        .values[faker.randomGenerator.integer(LockReason.values.length)],
    subscriptionSource: SubscriptionSource.values[
        faker.randomGenerator.integer(SubscriptionSource.values.length)],
  );
});
