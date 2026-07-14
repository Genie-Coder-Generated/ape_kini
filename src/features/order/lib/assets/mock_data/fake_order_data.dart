import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:order/domain/entities/order_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<OrderEntity> fakeOrders = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return OrderEntity(
    id: "Order_$i",
    grandTotal: faker.randomGenerator.decimal(min: 10),
    deliveryNote: "${faker.lorem.words(3).join(' ')} $i",
    deliveryPhone: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    subTotal: faker.randomGenerator.decimal(min: 10),
    totalDiscount: faker.randomGenerator.decimal(min: 10),
    totalVat: faker.randomGenerator.decimal(min: 10),
    deliveryCharge: faker.randomGenerator.decimal(min: 10),
    paidAmount: faker.randomGenerator.decimal(min: 10),
    dueAmount: faker.randomGenerator.decimal(min: 10),
    orderedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    customer: ProfileEntity(),
    deliveryAddress: DeliveryAddressEntity(),
    paymentMethod: PaymentMethod
        .values[faker.randomGenerator.integer(PaymentMethod.values.length)],
    paymentStatus: PaymentStatus
        .values[faker.randomGenerator.integer(PaymentStatus.values.length)],
    orderType: OrderType
        .values[faker.randomGenerator.integer(OrderType.values.length)],
    orderStatus: OrderStatus
        .values[faker.randomGenerator.integer(OrderStatus.values.length)],
  );
});
