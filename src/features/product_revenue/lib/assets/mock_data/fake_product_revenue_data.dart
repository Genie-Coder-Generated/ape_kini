import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ProductRevenueEntity> fakeProductRevenues = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ProductRevenueEntity(
    unitWiseSales: [SellingUnitRevenueEntity()],
    id: "ProductRevenue_$i",
    quantitySoldInBaseUnit: null,
    totalTransactions: null,
    totalRefunds: null,
    totalRevenue: null,
    totalDiscount: null,
    totalPaid: null,
    totalCost: null,
    totalProfit: null,
    totalVat: null,
    refundAmount: null,
    refundDiscount: null,
    refundVat: null,
    refundProfitLoss: null,
    finalRevenue: null,
    finalDiscount: null,
    finalVat: null,
    finalCost: null,
    finalProfit: null,
    date: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(),
    updatedAt: DateTime.now(),
  );
});
