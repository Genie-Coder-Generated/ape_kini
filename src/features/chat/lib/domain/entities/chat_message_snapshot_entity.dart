import 'package:message/data/enums/message_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:chat/chat.dart';

// Auto generate Chat entity from json and to json
part 'chat_message_snapshot_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatMessageSnapshotEntity extends Equatable {
  // todo! create your required fields

  final String? messageId;

  final String? senderId;

  final DateTime? sentAt;

  final MessageType? messageType;

  final String? contentPreview;

  const ChatMessageSnapshotEntity({
    this.messageId,
    this.senderId,
    this.sentAt,
    this.messageType,
    this.contentPreview,
  });

  ChatMessageSnapshotEntity copyWith({
    String? messageId,
    String? senderId,
    DateTime? sentAt,
    MessageType? messageType,
    String? contentPreview,
  }) {
    return ChatMessageSnapshotEntity(
      messageId: messageId ?? this.messageId,
      senderId: senderId ?? this.senderId,
      sentAt: sentAt ?? this.sentAt,
      messageType: messageType ?? this.messageType,
      contentPreview: contentPreview ?? this.contentPreview,
    );
  }

  factory ChatMessageSnapshotEntity.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageSnapshotEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageSnapshotEntityToJson(this);

  @override
  List<Object?> get props => [
        messageId,
        senderId,
        sentAt,
        messageType,
        contentPreview,
      ];
}
