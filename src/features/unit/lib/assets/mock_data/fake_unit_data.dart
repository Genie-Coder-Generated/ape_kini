import 'package:unit/domain/entities/unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<UnitEntity> fakeUnits = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return UnitEntity(
    unitId: "Unit_$i",
    unitName: faker.person.firstName(),
    shortName: faker.person.firstName(),
    conversionFactor: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
  );
});
