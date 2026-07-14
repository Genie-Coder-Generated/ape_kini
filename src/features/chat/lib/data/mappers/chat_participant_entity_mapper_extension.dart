import 'package:chat/data/models/chat_participant_model.dart';
import 'package:chat/domain/entities/chat_participant_entity.dart';

extension ChatParticipantModelToEntity on ChatParticipantModel {
  ChatParticipantEntity toEntity() {
    return ChatParticipantEntity(
        userId: userId,
        lastReadMessageId: lastReadMessageId,
        unreadCount: unreadCount,
        isMuted: isMuted,
        isArchived: isArchived,
        isBlocked: isBlocked,
        joinedAt: joinedAt,
        role: role);
  }
}

extension ChatParticipantEntityToModel on ChatParticipantEntity {
  ChatParticipantModel toModel() {
    return ChatParticipantModel(
        userId: userId,
        lastReadMessageId: lastReadMessageId,
        unreadCount: unreadCount,
        isMuted: isMuted,
        isArchived: isArchived,
        isBlocked: isBlocked,
        joinedAt: joinedAt,
        role: role);
  }
}
