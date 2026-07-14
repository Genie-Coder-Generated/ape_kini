import 'package:rider/data/enums/vehicle_type.dart';

import 'package:rider/domain/entities/rider_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<RiderEntity> fakeRiders = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return RiderEntity(
    id: "Rider_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    vehicleNumber: faker.person.firstName(),
    phone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    currentOrders: faker.randomGenerator.integer(100, min: 10),
    completedDeliveries: faker.randomGenerator.integer(100, min: 10),
    rating: (i % 5) + 1,
    isAvailable: faker.randomGenerator.boolean(),
    cratedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
    vehicleType: VehicleType
        .values[faker.randomGenerator.integer(VehicleType.values.length)],
  );
});
