import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:expense/domain/entities/expense_entity.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ExpenseEntity> fakeExpenses = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ExpenseEntity(
    id: "Expense_$i",
    receiptUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    title: faker.person.firstName(),
    description: "${faker.lorem.words(3).join(' ')} $i",
    referenceId: "${faker.lorem.words(3).join(' ')} $i",
    amount: faker.randomGenerator.decimal(min: 10),
    isVerified: faker.randomGenerator.boolean(),
    expenseDate: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    recordedBy: StaffEntity(),
    expenseCategory: ExpenseCategory
        .values[faker.randomGenerator.integer(ExpenseCategory.values.length)],
    paymentMethod: PaymentMethod
        .values[faker.randomGenerator.integer(PaymentMethod.values.length)],
  );
});
