import 'package:shift/data/enums/shift_status.dart';

import 'package:shift/domain/entities/shift_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ShiftEntity> fakeShifts = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ShiftEntity(
    id: "Shift_$i",
    zone: "${faker.lorem.words(3).join(' ')} $i",
    totalDeliveries: i * 9 + 2,
    totalEarnings: i * 9 + 2,
    totalHours: i * 9 + 2,
    shiftDate: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    startTime: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    endTime: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    status: ShiftStatus
        .values[faker.randomGenerator.integer(ShiftStatus.values.length)],
  );
});
