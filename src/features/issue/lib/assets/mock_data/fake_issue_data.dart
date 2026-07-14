import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:issue/domain/entities/issue_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<IssueEntity> fakeIssues = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return IssueEntity(
    id: "Issue_$i",
    screenshotUrl: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    resolvedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    reporter: ProfileEntity(),
    assignedTo: ProfileEntity(),
    issueType: IssueType
        .values[faker.randomGenerator.integer(IssueType.values.length)],
    priority: IssuePriority
        .values[faker.randomGenerator.integer(IssuePriority.values.length)],
    status: IssueStatus
        .values[faker.randomGenerator.integer(IssueStatus.values.length)],
    description: "${faker.lorem.words(3).join(' ')} $i",
  );
});
