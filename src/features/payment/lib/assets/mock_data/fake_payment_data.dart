import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:payment/domain/entities/payment_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<PaymentEntity> fakePayments = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return PaymentEntity(
    referenceId: "referenceId_$i",
    id: "Payment_$i",
    amount: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    paidAt: DateTime.now(),
    shop: ProfileEntity(),
    paidBy: ProfileEntity(),
    sellerType: SellerType
        .values[faker.randomGenerator.integer(SellerType.values.length)],
    purpose: PaymentPurpose
        .values[faker.randomGenerator.integer(PaymentPurpose.values.length)],
    paymentStatus: PaymentStatus
        .values[faker.randomGenerator.integer(PaymentStatus.values.length)],
    referenceLabel: faker.person.firstName(),
    currency: "${faker.lorem.words(3).join(' ')} $i",
    invoiceUrl: "${faker.lorem.words(3).join(' ')} $i",
  );
});
