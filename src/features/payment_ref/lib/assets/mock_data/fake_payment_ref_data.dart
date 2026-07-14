import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<PaymentRefEntity> fakePaymentRefs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return PaymentRefEntity(
    id: "PaymentRef_$i",
    paymentId: "${faker.lorem.words(3).join(' ')} $i",
    referenceId: "${faker.lorem.words(3).join(' ')} $i",
    referenceLabel: "${faker.lorem.words(3).join(' ')} $i",
    amount: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    purpose: PaymentPurpose
        .values[faker.randomGenerator.integer(PaymentPurpose.values.length)],
    paymentStatus: PaymentStatus
        .values[faker.randomGenerator.integer(PaymentStatus.values.length)],
  );
});
