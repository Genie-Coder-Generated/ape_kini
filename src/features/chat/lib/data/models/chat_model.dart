import 'package:chat/data/enums/chat_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:chat/domain/entities/chat_entity.dart';
// import 'package:chat/chat.dart';

import 'package:chat/domain/entities/chat_participant_entity.dart';

import 'package:chat/domain/entities/group_info_entity.dart';

import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Chat entity from json and to json
part 'chat_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatModel extends ChatEntity {
  const ChatModel({
    super.participantIds,
    super.participantMeta,
    super.id,
    super.isActive,
    super.isDeleted,
    super.createdAt,
    super.updatedAt,
    super.groupInfo,
    super.lastMessage,
    super.chatType,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) =>
      _$ChatModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ChatModelToJson(this);
}
