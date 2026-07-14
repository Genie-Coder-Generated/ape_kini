import 'package:shop/data/enums/seller_type.dart';

import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ShopProfileEntity> fakeShopProfiles = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ShopProfileEntity(
    shopId: "shopId_$i",
    gallery: [
      faker.image.loremPicsum(
        width: faker.randomGenerator.integer(300, min: 100),
        height: faker.randomGenerator.integer(300, min: 100),
        random: faker.randomGenerator.integer(9999),
      ),
    ],
    id: "ShopProfile_$i",
    logoUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    coverImage: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    shopName: faker.person.firstName(),
    ratingCount: i * 9 + 2,
    deliveryCharge: i * 9 + 2,
    minimumOrder: i * 9 + 2,
    rating: (i % 5) + 1,
    isOpen: faker.randomGenerator.boolean(),
    isActive: faker.randomGenerator.boolean(),
    updatedAt: DateTime.now(),
    shopCategory: ShopCategoryEntity(),
    address: AddressEntity(),
    sellerType: SellerType
        .values[faker.randomGenerator.integer(SellerType.values.length)],
    description: "${faker.lorem.words(3).join(' ')} $i",
  );
});
