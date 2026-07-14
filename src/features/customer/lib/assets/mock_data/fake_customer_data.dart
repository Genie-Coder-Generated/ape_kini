import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:customer/domain/entities/customer_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<CustomerEntity> fakeCustomers = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return CustomerEntity(
    id: "Customer_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    totalDue: faker.randomGenerator.decimal(min: 10),
    email: faker.internet.email(),
    phoneNumber: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    totalPaid: faker.randomGenerator.decimal(min: 10),
    totalPurchases: i * 9 + 2,
    permittedDueAmount: faker.randomGenerator.decimal(min: 10),
    loyaltyPoints: faker.randomGenerator.integer(100, min: 10),
    dateOfBirth: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    lastPurchaseDate: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
    gender: Gender.values[faker.randomGenerator.integer(Gender.values.length)],
    customerType: CustomerType
        .values[faker.randomGenerator.integer(CustomerType.values.length)],
    notes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
