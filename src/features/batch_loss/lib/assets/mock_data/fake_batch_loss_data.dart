import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<BatchLossEntity> fakeBatchLosss = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return BatchLossEntity(
    productId: "productId_$i",
    variantId: "variantId_$i",
    batchId: "batchId_$i",
    supplierId: "supplierId_$i",
    id: "BatchLoss_$i",
    supplierImgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    supplierPhone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    quantityInBaseUnit: faker.randomGenerator.decimal(min: 10),
    purchaseCost: null,
    refundAmount: faker.randomGenerator.decimal(min: 10),
    lossAmount: null,
    isReturnable: faker.randomGenerator.boolean(),
    expiredAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    batchLossReason: BatchLossReason
        .values[faker.randomGenerator.integer(BatchLossReason.values.length)],
    batchLossStatus: BatchLossStatus
        .values[faker.randomGenerator.integer(BatchLossStatus.values.length)],
    note: "${faker.lorem.words(3).join(' ')} $i",
    supplierName: faker.person.firstName(),
  );
});
