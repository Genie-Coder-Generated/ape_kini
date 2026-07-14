import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<RefundTransactionEntity> fakeRefundTransactions =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return RefundTransactionEntity(
    sellTransactionId: "sellTransactionId_$i",
    orderId: "orderId_$i",
    productId: "productId_$i",
    variantId: "variantId_$i",
    batches: [RefundBatchEntity()],
    customerId: "customerId_$i",
    sellerId: "sellerId_$i",
    refundId: "RefundTransaction_$i",
    quantityRefundedInSellingUnit: faker.randomGenerator.decimal(min: 10),
    quantityRefundedInBaseUnit: null,
    refundSubtotal: null,
    refundDiscount: null,
    refundVat: null,
    refundAmount: null,
    profitReversed: null,
    isRestocked: faker.randomGenerator.boolean(),
    refundedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    sellingUnit: SellingUnitEntity(),
    refundReason: RefundReason
        .values[faker.randomGenerator.integer(RefundReason.values.length)],
    comment: "${faker.lorem.words(3).join(' ')} $i",
  );
});
