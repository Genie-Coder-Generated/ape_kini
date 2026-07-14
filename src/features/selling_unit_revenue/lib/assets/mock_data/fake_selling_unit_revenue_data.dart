import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SellingUnitRevenueEntity> fakeSellingUnitRevenues =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SellingUnitRevenueEntity(
    sellingUnitId: "sellingUnitId_$i",
    id: "SellingUnitRevenue_$i",
    quantitySold: null,
    revenue: null,
    profit: null,
    date: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
  );
});
