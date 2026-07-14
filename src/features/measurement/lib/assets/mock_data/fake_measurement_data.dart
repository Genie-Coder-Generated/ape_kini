import 'package:measurement/data/enums/measurement_type.dart';

import 'package:measurement/domain/entities/measurement_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<MeasurementEntity> fakeMeasurements = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return MeasurementEntity(
    id: "Measurement_$i",
    baseUnit: "${faker.lorem.words(3).join(' ')} $i",
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    name: MeasurementType
        .values[faker.randomGenerator.integer(MeasurementType.values.length)],
    description: "${faker.lorem.words(3).join(' ')} $i",
  );
});
