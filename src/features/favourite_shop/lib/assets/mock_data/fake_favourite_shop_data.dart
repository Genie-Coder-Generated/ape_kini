import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<FavouriteShopEntity> fakeFavouriteShops = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return FavouriteShopEntity(
    totalDue: faker.randomGenerator.decimal(min: 10),
    id: "FavouriteShop_$i",
    shopId: "FavouriteShop_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    shopName: faker.person.firstName(),
    rating: (i % 5) + 1,
    isOpen: faker.randomGenerator.boolean(),
    addedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    shopCategory: ShopCategoryEntity(),
    shopAddress: AddressEntity(),
    contact: ContactEntity(),
  );
});
