import 'package:branch/data/enums/branch_status.dart';

import 'package:branch/domain/entities/branch_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:branch/domain/entities/operating_hours_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<BranchEntity> fakeBranchs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return BranchEntity(
    id: "Branch_$i",
    branchName: faker.person.firstName(),
    branchCode: "${faker.lorem.words(3).join(' ')} $i",
    phone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    isMainBranch: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    address: AddressEntity(),
    manager: ProfileEntity(),
    operatingHours: OperatingHoursEntity(),
    status: BranchStatus
        .values[faker.randomGenerator.integer(BranchStatus.values.length)],
  );
});
