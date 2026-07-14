import 'package:chat/data/models/chat_message_snapshot_model.dart';
import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';

extension ChatMessageSnapshotModelToEntity on ChatMessageSnapshotModel {
  ChatMessageSnapshotEntity toEntity() {
    return ChatMessageSnapshotEntity(
        messageId: messageId,
        senderId: senderId,
        sentAt: sentAt,
        messageType: messageType,
        contentPreview: contentPreview);
  }
}

extension ChatMessageSnapshotEntityToModel on ChatMessageSnapshotEntity {
  ChatMessageSnapshotModel toModel() {
    return ChatMessageSnapshotModel(
        messageId: messageId,
        senderId: senderId,
        sentAt: sentAt,
        messageType: messageType,
        contentPreview: contentPreview);
  }
}
