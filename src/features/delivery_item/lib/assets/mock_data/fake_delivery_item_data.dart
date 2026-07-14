import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<DeliveryItemEntity> fakeDeliveryItems = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return DeliveryItemEntity(
    orderId: "orderId_$i",
    orderItemId: "orderItemId_$i",
    id: "DeliveryItem_$i",
    deliveredQty: faker.randomGenerator.decimal(min: 10),
    isReturn: faker.randomGenerator.boolean(),
    product: ProfileEntity(),
    selectedUnit: SellingUnitEntity(),
  );
});
