import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<DeliveryHistoryEntity> fakeDeliveryHistories = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return DeliveryHistoryEntity(
    orderId: "orderId_$i",
    id: "DeliveryHistory_$i",
    deliveryFee: i * 9 + 2,
    tipAmount: i * 9 + 2,
    distanceKm: i * 9 + 2,
    pickedUpAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    deliveredAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    customer: ProfileEntity(),
    shop: ProfileEntity(),
    deliveryOutcome: DeliveryOutcome
        .values[faker.randomGenerator.integer(DeliveryOutcome.values.length)],
    notes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
