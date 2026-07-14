import 'package:admin/domain/entities/admin_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<AdminEntity> fakeAdmins = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return AdminEntity(
    id: "Admin_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    phone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    isAvailable: faker.randomGenerator.boolean(),
    cratedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
  );
});
