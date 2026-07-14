import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SystemAnnouncementEntity> fakeSystemAnnouncements =
    List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SystemAnnouncementEntity(
    id: "SystemAnnouncement_$i",
    title: faker.person.firstName(),
    isActive: faker.randomGenerator.boolean(),
    startAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    endAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdBy: ProfileEntity(),
    announcementType: AnnouncementType
        .values[faker.randomGenerator.integer(AnnouncementType.values.length)],
    targetAudience: TargetAudience
        .values[faker.randomGenerator.integer(TargetAudience.values.length)],
    message: "${faker.lorem.words(3).join(' ')} $i",
  );
});
