import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<SupportTicketEntity> fakeSupportTickets = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return SupportTicketEntity(
    attachments: [
      faker.image.loremPicsum(
        width: faker.randomGenerator.integer(300, min: 100),
        height: faker.randomGenerator.integer(300, min: 100),
        random: faker.randomGenerator.integer(9999),
      ),
    ],
    id: "SupportTicket_$i",
    ticketNumber: "${faker.lorem.words(3).join(' ')} $i",
    subject: "${faker.lorem.words(3).join(' ')} $i",
    resolvedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    assignedTo: ProfileEntity(),
    category: TicketCategory
        .values[faker.randomGenerator.integer(TicketCategory.values.length)],
    priority: TicketPriority
        .values[faker.randomGenerator.integer(TicketPriority.values.length)],
    status: TicketStatus
        .values[faker.randomGenerator.integer(TicketStatus.values.length)],
    description: "${faker.lorem.words(3).join(' ')} $i",
  );
});
