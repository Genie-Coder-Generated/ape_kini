// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_snapshot_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessageSnapshotEntity _$ChatMessageSnapshotEntityFromJson(
  Map<String, dynamic> json,
) =>
    ChatMessageSnapshotEntity(
      messageId: json['messageId'] as String?,
      senderId: json['senderId'] as String?,
      sentAt: json['sentAt'] as DateTime?,
      messageType: json['messageType'] as MessageType?,
      contentPreview: json['contentPreview'] as String?,
    );

Map<String, dynamic> _$ChatMessageSnapshotEntityToJson(
  ChatMessageSnapshotEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('messageId', instance.messageId);

  writeNotNull('senderId', instance.senderId);

  writeNotNull('sentAt', instance.sentAt);

  writeNotNull('messageType', instance.messageType);

  writeNotNull('contentPreview', instance.contentPreview);

  return val;
}
