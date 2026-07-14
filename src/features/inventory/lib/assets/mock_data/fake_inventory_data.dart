import 'package:inventory/domain/entities/inventory_entity.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:batch/domain/entities/batch_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<InventoryEntity> fakeInventories = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return InventoryEntity(
    productId: "productId_$i",
    batchId: "Inventory_$i",
    binLocation: faker.person.firstName(),
    currentStock: faker.randomGenerator.decimal(min: 10),
    reservedStock: faker.randomGenerator.decimal(min: 10),
    availableStock: null,
    minStockLevel: faker.randomGenerator.decimal(min: 10),
    reorderQuantity: faker.randomGenerator.decimal(min: 10),
    branchPrice: faker.randomGenerator.decimal(min: 10),
    isLowStock: faker.randomGenerator.boolean(),
    isActive: faker.randomGenerator.boolean(),
    lastSoldAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    lastRestockedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    product: ProductSnapshotEntity(),
    batch: BatchEntity(),
  );
});
