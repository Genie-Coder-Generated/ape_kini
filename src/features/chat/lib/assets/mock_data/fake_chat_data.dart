import 'package:chat/data/enums/chat_type.dart';

import 'package:chat/domain/entities/chat_entity.dart';

import 'package:chat/domain/entities/chat_participant_entity.dart';

import 'package:chat/domain/entities/group_info_entity.dart';

import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ChatEntity> fakeChats = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ChatEntity(
    participantIds: ["participantIds_$i"],
    participantMeta: [ChatParticipantEntity()],
    id: "Chat_$i",
    isActive: faker.randomGenerator.boolean(),
    isDeleted: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(),
    updatedAt: DateTime.now(),
    groupInfo: GroupInfoEntity(),
    lastMessage: ChatMessageSnapshotEntity(),
    chatType:
        ChatType.values[faker.randomGenerator.integer(ChatType.values.length)],
  );
});
