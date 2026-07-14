import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:message/domain/entities/message_entity.dart';

import 'package:message/domain/entities/message_reaction_entity.dart';

import 'package:message/domain/entities/media_payload_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<MessageEntity> fakeMessages = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return MessageEntity(
    chatId: "chatId_$i",
    senderId: "senderId_$i",
    replyToMessageId: "replyToMessageId_$i",
    reactions: [MessageReactionEntity()],
    readBy: ["readBy_$i"],
    id: "Message_$i",
    content: "${faker.lorem.words(3).join(' ')} $i",
    replyToMessageContent: "${faker.lorem.words(3).join(' ')} $i",
    isEdited: faker.randomGenerator.boolean(),
    isDeleted: faker.randomGenerator.boolean(),
    isFlagged: faker.randomGenerator.boolean(),
    sentAt: faker.date.dateTime(),
    media: MediaPayloadEntity(),
    messageType: MessageType
        .values[faker.randomGenerator.integer(MessageType.values.length)],
    messageDeliveryStatus: MessageDeliveryStatus.values[
        faker.randomGenerator.integer(MessageDeliveryStatus.values.length)],
  );
});
