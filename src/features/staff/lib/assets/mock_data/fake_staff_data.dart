import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:staff/domain/entities/access_permission_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<StaffEntity> fakeStaffs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return StaffEntity(
    id: "Staff_$i",
    userId: "Staff_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    email: faker.internet.email(),
    phone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    rating: (i % 5) + 1,
    isOnline: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
    accessPermission: AccessPermissionEntity(),
    staffRole: StaffRole
        .values[faker.randomGenerator.integer(StaffRole.values.length)],
    employmentStatus: EmploymentStatus
        .values[faker.randomGenerator.integer(EmploymentStatus.values.length)],
    workingStatus: WorkingStatus
        .values[faker.randomGenerator.integer(WorkingStatus.values.length)],
  );
});
