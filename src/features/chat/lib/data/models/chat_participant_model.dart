import 'package:chat/data/enums/chat_role.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:chat/domain/entities/chat_participant_entity.dart';
// import 'package:chat/chat.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Chat entity from json and to json
part 'chat_participant_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatParticipantModel extends ChatParticipantEntity {
  const ChatParticipantModel({
    super.userId,
    super.lastReadMessageId,
    super.unreadCount,
    super.isMuted,
    super.isArchived,
    super.isBlocked,
    super.joinedAt,
    super.role,
  });

  factory ChatParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ChatParticipantModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ChatParticipantModelToJson(this);
}
