import 'package:product/data/enums/product_type.dart';

import 'package:product/domain/entities/product_entity.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:product/domain/entities/selling_measurement_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ProductEntity> fakeProducts = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ProductEntity(
    productVariants: [ProductVariantEntity()],
    sellingMeasurements: [SellingMeasurementEntity()],
    id: "Product_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    barCode: faker.person.firstName(),
    brand: faker.person.firstName(),
    vat: faker.randomGenerator.decimal(min: 10),
    duration: faker.randomGenerator.integer(100, min: 10),
    ratingCount: faker.randomGenerator.integer(100, min: 10),
    rating: (i % 5) + 1,
    isActive: faker.randomGenerator.boolean(),
    isFeatured: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    shopCategory: ShopCategoryEntity(),
    productCategory: ProductCategoryEntity(),
    durationUnit: UnitEntity(),
    sellingUnit: SellingUnitEntity(),
    productType: ProductType
        .values[faker.randomGenerator.integer(ProductType.values.length)],
    description: faker.person.firstName(),
  );
});
