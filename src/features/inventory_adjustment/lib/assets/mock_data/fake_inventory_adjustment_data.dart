import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<InventoryAdjustmentEntity> fakeInventoryAdjustments =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return InventoryAdjustmentEntity(
    id: "InventoryAdjustment_$i",
    variantName: "${faker.lorem.words(3).join(' ')} $i",
    batchNumber: "${faker.lorem.words(3).join(' ')} $i",
    previousQuantity: i * 9 + 2,
    adjustedQuantity: faker.randomGenerator.decimal(min: 10),
    newQuantity: i * 9 + 2,
    unitCost: i * 9 + 2,
    totalValue: i * 9 + 2,
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    product: ProfileEntity(),
    adjustedBy: ProfileEntity(),
    adjustmentType: AdjustmentType
        .values[faker.randomGenerator.integer(AdjustmentType.values.length)],
    reason: AdjustmentReason
        .values[faker.randomGenerator.integer(AdjustmentReason.values.length)],
    notes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
