import 'package:activity_log/domain/entities/activity_log_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ActivityLogEntity> fakeActivityLogs = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ActivityLogEntity(
    entityId: "entityId_$i",
    id: "ActivityLog_$i",
    action: faker.person.firstName(),
    entityType: faker.person.firstName(),
    ipAddress: "${faker.lorem.words(3).join(' ')} $i",
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    admin: ProfileEntity(),
    changes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
