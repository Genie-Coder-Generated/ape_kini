import 'package:user/data/enums/user_type.dart';

import 'package:user/domain/entities/user_entity.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<UserEntity> fakeUsers = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return UserEntity(
    uid: "User_$i",
    avatarUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    preferredLanguage: "${faker.lorem.words(3).join(' ')} $i",
    email: faker.internet.email(),
    mobile: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    totalPurchases: faker.randomGenerator.decimal(min: 10),
    totalSales: faker.randomGenerator.decimal(min: 10),
    isActive: faker.randomGenerator.boolean(),
    isBlocked: faker.randomGenerator.boolean(),
    location: LocationEntity(
      lat: faker.randomGenerator.decimal(scale: 90) * (i % 2 == 0 ? 1 : -1),
      lon: faker.randomGenerator.decimal(scale: 180) * (i % 2 == 0 ? 1 : -1),
    ),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
    userType:
        UserType.values[faker.randomGenerator.integer(UserType.values.length)],
  );
});
