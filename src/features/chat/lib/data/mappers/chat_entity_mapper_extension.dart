import 'package:chat/data/models/chat_model.dart';
import 'package:chat/domain/entities/chat_entity.dart';

extension ChatModelToEntity on ChatModel {
  ChatEntity toEntity() {
    return ChatEntity(
        participantIds: participantIds,
        participantMeta: participantMeta,
        id: id,
        isActive: isActive,
        isDeleted: isDeleted,
        createdAt: createdAt,
        updatedAt: updatedAt,
        groupInfo: groupInfo,
        lastMessage: lastMessage,
        chatType: chatType);
  }
}

extension ChatEntityToModel on ChatEntity {
  ChatModel toModel() {
    return ChatModel(
        participantIds: participantIds,
        participantMeta: participantMeta,
        id: id,
        isActive: isActive,
        isDeleted: isDeleted,
        createdAt: createdAt,
        updatedAt: updatedAt,
        groupInfo: groupInfo,
        lastMessage: lastMessage,
        chatType: chatType);
  }
}
