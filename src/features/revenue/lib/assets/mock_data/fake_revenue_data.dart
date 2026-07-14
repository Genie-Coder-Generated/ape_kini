import 'package:revenue/domain/entities/revenue_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<RevenueEntity> fakeRevenues = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return RevenueEntity(
    id: "Revenue_$i",
    totalOrders: null,
    totalSalesCount: null,
    totalRefunds: null,
    grossRevenue: null,
    totalDiscount: null,
    vatCollected: null,
    totalPaid: null,
    netRevenue: null,
    totalCost: null,
    grossProfit: null,
    refundAmount: null,
    refundDiscount: null,
    refundVat: null,
    refundProfitLoss: null,
    finalRevenue: null,
    finalDiscount: null,
    finalVat: null,
    finalCost: null,
    netProfit: null,
    date: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(),
    updatedAt: DateTime.now(),
  );
});
