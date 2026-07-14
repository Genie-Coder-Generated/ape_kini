import 'package:order_item/domain/entities/order_item_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<OrderItemEntity> fakeOrderItems = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return OrderItemEntity(
    id: "OrderItem_$i",
    grandTotal: faker.randomGenerator.decimal(min: 10),
    deliveredQuantityGrandTotal: faker.randomGenerator.decimal(min: 10),
    orderedQuantity: faker.randomGenerator.decimal(min: 10),
    deliveredQuantity: faker.randomGenerator.decimal(min: 10),
    totalPrice: faker.randomGenerator.decimal(min: 10),
    totalDiscount: faker.randomGenerator.decimal(min: 10),
    totalVat: faker.randomGenerator.decimal(min: 10),
    addedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    selectedUnit: SellingUnitEntity(),
  );
});
