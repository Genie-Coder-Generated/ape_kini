import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SellTransactionEntity> fakeSellTransactions = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SellTransactionEntity(
    shopId: "shopId_$i",
    orderId: "orderId_$i",
    productId: "productId_$i",
    variantId: "variantId_$i",
    batches: [SellTransactionBatchEntity()],
    transactionId: "SellTransaction_$i",
    quantityInSellingUnit: faker.randomGenerator.decimal(min: 10),
    quantitySoldInBaseUnit: faker.randomGenerator.decimal(min: 10),
    totalDiscount: faker.randomGenerator.decimal(min: 10),
    offerFreeQuantity: faker.randomGenerator.integer(100, min: 10),
    vatAmount: faker.randomGenerator.decimal(min: 10),
    grossRevenue: null,
    totalPaid: null,
    totalCost: null,
    profit: null,
    soldAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    sellingUnit: SellingUnitEntity(),
    customer: ProfileEntity(),
    seller: ProfileEntity(),
  );
});
