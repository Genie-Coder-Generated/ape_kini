import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<PaymentTransactionEntity> fakePaymentTransactions =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return PaymentTransactionEntity(
    paymentId: "paymentId_$i",
    id: "PaymentTransaction_$i",
    gatewayPaymentId: "${faker.lorem.words(3).join(' ')} $i",
    senderNumber: "${faker.lorem.words(3).join(' ')} $i",
    amount: i * 9 + 2,
    gatewayFeeAmount: i * 9 + 2,
    netReceivedAmount: i * 9 + 2,
    attemptCount: i * 9 + 2,
    verifiedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    completedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(),
    verifiedBy: ProfileEntity(),
    paymentMethod: PaymentMethod
        .values[faker.randomGenerator.integer(PaymentMethod.values.length)],
    gateway: PaymentGateway
        .values[faker.randomGenerator.integer(PaymentGateway.values.length)],
    transactionStatus: TransactionStatus.values[
        faker.randomGenerator.integer(TransactionStatus.values.length)],
    verificationStatus: VerificationStatus.values[
        faker.randomGenerator.integer(VerificationStatus.values.length)],
    failureReason: "${faker.lorem.words(3).join(' ')} $i",
    rawResponse: null,
  );
});
