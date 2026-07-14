import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:message/domain/entities/message_entity.dart';
// import 'package:message/message.dart';

import 'package:message/domain/entities/message_reaction_entity.dart';

import 'package:message/domain/entities/media_payload_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Message entity from json and to json
part 'message_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MessageModel extends MessageEntity {
  const MessageModel({
    super.chatId,
    super.senderId,
    super.replyToMessageId,
    super.reactions,
    super.readBy,
    super.id,
    super.content,
    super.replyToMessageContent,
    super.isEdited,
    super.isDeleted,
    super.isFlagged,
    super.sentAt,
    super.media,
    super.messageType,
    super.messageDeliveryStatus,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
