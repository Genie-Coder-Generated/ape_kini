import 'package:product_review/data/enums/review_status.dart';

import 'package:review/domain/entities/review_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ReviewEntity> fakeReviews = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ReviewEntity(
    images: [
      faker.image.loremPicsum(
        width: faker.randomGenerator.integer(300, min: 100),
        height: faker.randomGenerator.integer(300, min: 100),
        random: faker.randomGenerator.integer(9999),
      ),
    ],
    id: "Review_$i",
    title: "${faker.lorem.words(3).join(' ')} $i",
    helpfulCount: i * 9 + 2,
    rating: (i % 5) + 1,
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    customer: ProfileEntity(),
    reviewStatus: ReviewStatus
        .values[faker.randomGenerator.integer(ReviewStatus.values.length)],
    comment: "${faker.lorem.words(3).join(' ')} $i",
  );
});
