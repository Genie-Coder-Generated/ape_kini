import 'package:cart_item/domain/entities/cart_item_entity.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<CartItemEntity> fakeCartItems = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return CartItemEntity(
    id: "CartItem_$i",
    quantity: faker.randomGenerator.decimal(min: 10),
    totalWeight: faker.randomGenerator.decimal(min: 10),
    subTotal: faker.randomGenerator.decimal(min: 10),
    totalDiscount: faker.randomGenerator.decimal(min: 10),
    totalVat: faker.randomGenerator.decimal(min: 10),
    grandTotal: faker.randomGenerator.decimal(min: 10),
    addedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    product: ProductSnapshotEntity(),
    selectedUnit: SellingUnitEntity(),
  );
});
