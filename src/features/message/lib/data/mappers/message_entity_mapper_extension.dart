import 'package:message/data/models/message_model.dart';
import 'package:message/domain/entities/message_entity.dart';

extension MessageModelToEntity on MessageModel {
  MessageEntity toEntity() {
    return MessageEntity(
        chatId: chatId,
        senderId: senderId,
        replyToMessageId: replyToMessageId,
        reactions: reactions,
        readBy: readBy,
        id: id,
        content: content,
        replyToMessageContent: replyToMessageContent,
        isEdited: isEdited,
        isDeleted: isDeleted,
        isFlagged: isFlagged,
        sentAt: sentAt,
        media: media,
        messageType: messageType,
        messageDeliveryStatus: messageDeliveryStatus);
  }
}

extension MessageEntityToModel on MessageEntity {
  MessageModel toModel() {
    return MessageModel(
        chatId: chatId,
        senderId: senderId,
        replyToMessageId: replyToMessageId,
        reactions: reactions,
        readBy: readBy,
        id: id,
        content: content,
        replyToMessageContent: replyToMessageContent,
        isEdited: isEdited,
        isDeleted: isDeleted,
        isFlagged: isFlagged,
        sentAt: sentAt,
        media: media,
        messageType: messageType,
        messageDeliveryStatus: messageDeliveryStatus);
  }
}
