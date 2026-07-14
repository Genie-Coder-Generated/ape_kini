// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageEntity _$MessageEntityFromJson(
  Map<String, dynamic> json,
) =>
    MessageEntity(
      chatId: json['chatId'] as String?,
      senderId: json['senderId'] as String?,
      replyToMessageId: json['replyToMessageId'] as String?,
      reactions: (json['reactions'] as List<dynamic>?)
          ?.map(
              (e) => MessageReactionEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      readBy: json['readBy'] as List<String>?,
      id: json['id'] as String?,
      content: json['content'] as String?,
      replyToMessageContent: json['replyToMessageContent'] as String?,
      isEdited: json['isEdited'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
      isFlagged: json['isFlagged'] as bool?,
      sentAt: json['sentAt'] as DateTime?,
      media: json['media'] == null
          ? null
          : MediaPayloadEntity.fromJson(
              json['media'] as Map<String, dynamic>,
            ),
      messageType: json['messageType'] as MessageType?,
      messageDeliveryStatus:
          json['messageDeliveryStatus'] as MessageDeliveryStatus?,
    );

Map<String, dynamic> _$MessageEntityToJson(
  MessageEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('chatId', instance.chatId);

  writeNotNull('senderId', instance.senderId);

  writeNotNull('replyToMessageId', instance.replyToMessageId);

  writeNotNull(
    'reactions',
    instance.reactions?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('readBy', instance.readBy);

  writeNotNull('id', instance.id);

  writeNotNull('content', instance.content);

  writeNotNull('replyToMessageContent', instance.replyToMessageContent);

  writeNotNull('isEdited', instance.isEdited);

  writeNotNull('isDeleted', instance.isDeleted);

  writeNotNull('isFlagged', instance.isFlagged);

  writeNotNull('sentAt', instance.sentAt);

  writeNotNull('media', instance.media);

  writeNotNull('messageType', instance.messageType);

  writeNotNull('messageDeliveryStatus', instance.messageDeliveryStatus);

  return val;
}
