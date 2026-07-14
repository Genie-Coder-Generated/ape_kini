import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SubscriptionPlanEntity> fakeSubscriptionPlans = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SubscriptionPlanEntity(
    forSellers: [
      SellerType
          .values[faker.randomGenerator.integer(SellerType.values.length)]
    ],
    id: "SubscriptionPlan_$i",
    name: "${faker.lorem.words(3).join(' ')} $i",
    displayName: "${faker.lorem.words(3).join(' ')} $i",
    description: "${faker.lorem.words(3).join(' ')} $i",
    price: i * 9 + 2,
    currency: "${faker.lorem.words(3).join(' ')} $i",
    durationDays: i * 9 + 2,
    trialDays: i * 9 + 2,
    planFeatures: PlanFeaturesEntity(),
    billingCycle: BillingCycle
        .values[faker.randomGenerator.integer(BillingCycle.values.length)],
    isActive: faker.randomGenerator.boolean(),
    sortOrder: i * 9 + 2,
  );
});
