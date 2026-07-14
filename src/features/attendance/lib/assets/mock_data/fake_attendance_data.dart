import 'package:attendance/data/enums/attendance_status.dart';

import 'package:attendance/domain/entities/attendance_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<AttendanceEntity> fakeAttendances = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return AttendanceEntity(
    id: "Attendance_$i",
    workingHours: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    date: DateTime.now(),
    checkIn: DateTime.now(),
    checkOut: DateTime.now(),
    attendanceStatus: AttendanceStatus
        .values[faker.randomGenerator.integer(AttendanceStatus.values.length)],
  );
});
