import 'package:salary/data/enums/salary_status.dart';

import 'package:salary/domain/entities/salary_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SalaryEntity> fakeSalaries = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SalaryEntity(
    id: "Salary_$i",
    totalSalary: faker.randomGenerator.decimal(min: 10),
    salaryMonth: faker.person.firstName(),
    baseSalary: faker.randomGenerator.decimal(min: 10),
    bonus: faker.randomGenerator.decimal(min: 10),
    deduction: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    paidAt: DateTime.now(),
    updatedAt: DateTime.now(),
    salaryStatus: SalaryStatus
        .values[faker.randomGenerator.integer(SalaryStatus.values.length)],
  );
});
