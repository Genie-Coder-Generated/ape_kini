import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:message/message.dart';

import 'package:message/domain/entities/message_reaction_entity.dart';

import 'package:message/domain/entities/media_payload_entity.dart';

// Auto generate Message entity from json and to json
part 'message_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MessageEntity extends Equatable {
  // todo! create your required fields

  final String? chatId;

  final String? senderId;

  final String? replyToMessageId;

  final List<MessageReactionEntity>? reactions;

  final List<String>? readBy;

  final String? id;

  final String? content;

  final String? replyToMessageContent;

  @JsonKey(defaultValue: true)
  final bool? isEdited;

  @JsonKey(defaultValue: true)
  final bool? isDeleted;

  @JsonKey(defaultValue: true)
  final bool? isFlagged;

  final DateTime? sentAt;

  final MediaPayloadEntity? media;

  final MessageType? messageType;

  final MessageDeliveryStatus? messageDeliveryStatus;

  const MessageEntity({
    this.chatId,
    this.senderId,
    this.replyToMessageId,
    this.reactions,
    this.readBy,
    this.id,
    this.content,
    this.replyToMessageContent,
    this.isEdited,
    this.isDeleted,
    this.isFlagged,
    this.sentAt,
    this.media,
    this.messageType,
    this.messageDeliveryStatus,
  });

  MessageEntity copyWith({
    String? chatId,
    String? senderId,
    String? replyToMessageId,
    List<MessageReactionEntity>? reactions,
    List<String>? readBy,
    String? id,
    String? content,
    String? replyToMessageContent,
    bool? isEdited,
    bool? isDeleted,
    bool? isFlagged,
    DateTime? sentAt,
    MediaPayloadEntity? media,
    MessageType? messageType,
    MessageDeliveryStatus? messageDeliveryStatus,
  }) {
    return MessageEntity(
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      reactions: reactions ?? this.reactions,
      readBy: readBy ?? this.readBy,
      id: id ?? this.id,
      content: content ?? this.content,
      replyToMessageContent:
          replyToMessageContent ?? this.replyToMessageContent,
      isEdited: isEdited ?? this.isEdited,
      isDeleted: isDeleted ?? this.isDeleted,
      isFlagged: isFlagged ?? this.isFlagged,
      sentAt: sentAt ?? this.sentAt,
      media: media ?? this.media,
      messageType: messageType ?? this.messageType,
      messageDeliveryStatus:
          messageDeliveryStatus ?? this.messageDeliveryStatus,
    );
  }

  factory MessageEntity.fromJson(Map<String, dynamic> json) =>
      _$MessageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MessageEntityToJson(this);

  @override
  List<Object?> get props => [
        chatId,
        senderId,
        replyToMessageId,
        reactions,
        readBy,
        id,
        content,
        replyToMessageContent,
        isEdited,
        isDeleted,
        isFlagged,
        sentAt,
        media,
        messageType,
        messageDeliveryStatus,
      ];
}
