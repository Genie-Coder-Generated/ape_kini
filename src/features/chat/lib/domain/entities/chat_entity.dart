import 'package:chat/data/enums/chat_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:chat/chat.dart';

import 'package:chat/domain/entities/chat_participant_entity.dart';

import 'package:chat/domain/entities/group_info_entity.dart';

import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';

// Auto generate Chat entity from json and to json
part 'chat_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatEntity extends Equatable {
  // todo! create your required fields

  final List<String>? participantIds;

  final List<ChatParticipantEntity>? participantMeta;

  final String? id;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: true)
  final bool? isDeleted;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final GroupInfoEntity? groupInfo;

  final ChatMessageSnapshotEntity? lastMessage;

  final ChatType? chatType;

  const ChatEntity({
    this.participantIds,
    this.participantMeta,
    this.id,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.groupInfo,
    this.lastMessage,
    this.chatType,
  });

  ChatEntity copyWith({
    List<String>? participantIds,
    List<ChatParticipantEntity>? participantMeta,
    String? id,
    bool? isActive,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    GroupInfoEntity? groupInfo,
    ChatMessageSnapshotEntity? lastMessage,
    ChatType? chatType,
  }) {
    return ChatEntity(
      participantIds: participantIds ?? this.participantIds,
      participantMeta: participantMeta ?? this.participantMeta,
      id: id ?? this.id,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      groupInfo: groupInfo ?? this.groupInfo,
      lastMessage: lastMessage ?? this.lastMessage,
      chatType: chatType ?? this.chatType,
    );
  }

  factory ChatEntity.fromJson(Map<String, dynamic> json) =>
      _$ChatEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ChatEntityToJson(this);

  @override
  List<Object?> get props => [
        participantIds,
        participantMeta,
        id,
        isActive,
        isDeleted,
        createdAt,
        updatedAt,
        groupInfo,
        lastMessage,
        chatType,
      ];
}
