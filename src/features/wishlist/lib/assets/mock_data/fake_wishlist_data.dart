import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:wishlist/domain/entities/wishlist_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<WishlistEntity> fakeWishlists = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return WishlistEntity(
    id: "Wishlist_$i",
    price: i * 9 + 2,
    addedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    shop: ProfileEntity(),
    product: ProfileEntity(),
    wishlistType: WishlistType
        .values[faker.randomGenerator.integer(WishlistType.values.length)],
  );
});
