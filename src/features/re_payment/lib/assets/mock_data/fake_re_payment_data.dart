import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:re_payment/domain/entities/re_payment_entity.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<RePaymentEntity> fakeRePayments = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return RePaymentEntity(
    transactionId: "transactionId_$i",
    linkedDueId: "linkedDueId_$i",
    id: "RePayment_$i",
    receiptUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    note: "${faker.lorem.words(3).join(' ')} $i",
    amount: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    receivedBy: StaffEntity(),
    paymentMethod: PaymentMethod
        .values[faker.randomGenerator.integer(PaymentMethod.values.length)],
  );
});
