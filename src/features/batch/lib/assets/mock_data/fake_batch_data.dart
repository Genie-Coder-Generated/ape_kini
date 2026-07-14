import 'package:batch/domain/entities/batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<BatchEntity> fakeBatchs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return BatchEntity(
    productId: "productId_$i",
    batchId: "Batch_$i",
    purchaseQuantity: faker.randomGenerator.decimal(min: 10),
    purchaseCostTotal: faker.randomGenerator.decimal(min: 10),
    vatAmount: faker.randomGenerator.decimal(min: 10),
    transportCost: faker.randomGenerator.decimal(min: 10),
    handlingCost: faker.randomGenerator.decimal(min: 10),
    totalCost: null,
    purchaseCostPerUnit: null,
    baseUnitCost: null,
    purchaseQuantityInBaseUnit: null,
    remainingQuantityInBaseUnit: null,
    expiredDate: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    lastSoldAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    purchaseAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    purchaseUnit: SellingUnitEntity(),
  );
});
