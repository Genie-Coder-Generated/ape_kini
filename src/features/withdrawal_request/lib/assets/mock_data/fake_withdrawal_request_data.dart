import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<WithdrawalRequestEntity> fakeWithdrawalRequests =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return WithdrawalRequestEntity(
    id: "WithdrawalRequest_$i",
    accountNumber: "${faker.lorem.words(3).join(' ')} $i",
    amount: faker.randomGenerator.decimal(min: 10),
    processedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    shop: ProfileEntity(),
    processedBy: ProfileEntity(),
    paymentMethod: WithdrawalMethod
        .values[faker.randomGenerator.integer(WithdrawalMethod.values.length)],
    status: WithdrawalStatus
        .values[faker.randomGenerator.integer(WithdrawalStatus.values.length)],
  );
});
