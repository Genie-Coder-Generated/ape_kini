import 'package:notification/data/enums/notification_type.dart';

import 'package:notification/domain/entities/notification_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<NotificationEntity> fakeNotifications = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return NotificationEntity(
    userId: "userId_$i",
    id: "Notification_$i",
    imgUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    title: "${faker.lorem.words(3).join(' ')} $i",
    message: "${faker.lorem.words(3).join(' ')} $i",
    isRead: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    shop: ProfileEntity(),
    notificationType: NotificationType
        .values[faker.randomGenerator.integer(NotificationType.values.length)],
  );
});
