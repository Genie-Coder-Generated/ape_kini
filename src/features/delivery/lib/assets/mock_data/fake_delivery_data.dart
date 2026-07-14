import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:delivery/domain/entities/delivery_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<DeliveryEntity> fakeDeliveries = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return DeliveryEntity(
    id: "Delivery_$i",
    proofOfDeliveryImgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    customerSignatureImgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    deliveryFee: faker.randomGenerator.decimal(min: 10),
    riderCommission: faker.randomGenerator.decimal(min: 10),
    totalPrice: faker.randomGenerator.decimal(min: 10),
    assignedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    pickedAt: DateTime.now(),
    completedAt: DateTime.now(),
    rider: ProfileEntity(),
    deliveredByType: DeliveredByType
        .values[faker.randomGenerator.integer(DeliveredByType.values.length)],
    deliveryStatus: DeliveryStatus
        .values[faker.randomGenerator.integer(DeliveryStatus.values.length)],
    deliveryNotes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
