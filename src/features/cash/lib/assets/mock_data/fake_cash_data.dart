import 'package:cash/domain/entities/cash_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<CashEntity> fakeCashs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return CashEntity(
    shopId: "shopId_$i",
    id: "Cash_$i",
    notes: "${faker.lorem.words(3).join(' ')} $i",
    closingBalance: faker.randomGenerator.decimal(min: 10),
    date: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
  );
});
