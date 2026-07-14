import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:cart/domain/entities/cart_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<CartEntity> fakeCarts = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return CartEntity(
    id: "Cart_$i",
    grandTotal: faker.randomGenerator.decimal(min: 10),
    subTotal: faker.randomGenerator.decimal(min: 10),
    discountTotal: faker.randomGenerator.decimal(min: 10),
    vatTotal: faker.randomGenerator.decimal(min: 10),
    deliveryCharge: faker.randomGenerator.decimal(min: 10),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    shop: ProfileEntity(),
    customer: ProfileEntity(),
    deliveryAddress: DeliveryAddressEntity(),
    paymentMethod: PaymentMethod
        .values[faker.randomGenerator.integer(PaymentMethod.values.length)],
  );
});
