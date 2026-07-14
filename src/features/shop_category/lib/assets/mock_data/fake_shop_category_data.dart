import 'package:shop_category/data/enums/business_type.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ShopCategoryEntity> fakeShopCategories = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ShopCategoryEntity(
    id: "ShopCategory_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    businessType: BusinessType
        .values[faker.randomGenerator.integer(BusinessType.values.length)],
  );
});
