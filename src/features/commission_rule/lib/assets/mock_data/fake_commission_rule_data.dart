import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<CommissionRuleEntity> fakeCommissionRules = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return CommissionRuleEntity(
    id: "CommissionRule_$i",
    name: faker.person.firstName(),
    description: "${faker.lorem.words(3).join(' ')} $i",
    commissionPercent: faker.randomGenerator.decimal(min: 10),
    minAmount: faker.randomGenerator.decimal(min: 10),
    maxAmount: faker.randomGenerator.decimal(min: 10),
    isActive: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    appliesTo: CommissionAppliesTo.values[
        faker.randomGenerator.integer(CommissionAppliesTo.values.length)],
  );
});
