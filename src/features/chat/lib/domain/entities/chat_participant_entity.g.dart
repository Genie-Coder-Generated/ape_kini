// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_participant_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatParticipantEntity _$ChatParticipantEntityFromJson(
  Map<String, dynamic> json,
) =>
    ChatParticipantEntity(
      userId: json['userId'] as String?,
      lastReadMessageId: json['lastReadMessageId'] as String?,
      unreadCount: json['unreadCount'] as int?,
      isMuted: json['isMuted'] as bool?,
      isArchived: json['isArchived'] as bool?,
      isBlocked: json['isBlocked'] as bool?,
      joinedAt: json['joinedAt'] as DateTime?,
      role: json['role'] as ChatRole?,
    );

Map<String, dynamic> _$ChatParticipantEntityToJson(
  ChatParticipantEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userId', instance.userId);

  writeNotNull('lastReadMessageId', instance.lastReadMessageId);

  writeNotNull('unreadCount', instance.unreadCount);

  writeNotNull('isMuted', instance.isMuted);

  writeNotNull('isArchived', instance.isArchived);

  writeNotNull('isBlocked', instance.isBlocked);

  writeNotNull('joinedAt', instance.joinedAt);

  writeNotNull('role', instance.role);

  return val;
}
