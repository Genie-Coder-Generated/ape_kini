import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:earning/domain/entities/earning_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<EarningEntity> fakeEarnings = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return EarningEntity(
    deliveryId: "deliveryId_$i",
    orderId: "orderId_$i",
    id: "Earning_$i",
    amount: faker.randomGenerator.decimal(min: 10),
    processedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    earningType: EarningType
        .values[faker.randomGenerator.integer(EarningType.values.length)],
    status: EarningStatus
        .values[faker.randomGenerator.integer(EarningStatus.values.length)],
  );
});
