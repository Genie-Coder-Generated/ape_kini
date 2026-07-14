// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatEntity _$ChatEntityFromJson(
  Map<String, dynamic> json,
) =>
    ChatEntity(
      participantIds: json['participantIds'] as List<String>?,
      participantMeta: (json['participantMeta'] as List<dynamic>?)
          ?.map(
              (e) => ChatParticipantEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
      isActive: json['isActive'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      groupInfo: json['groupInfo'] == null
          ? null
          : GroupInfoEntity.fromJson(
              json['groupInfo'] as Map<String, dynamic>,
            ),
      lastMessage: json['lastMessage'] == null
          ? null
          : ChatMessageSnapshotEntity.fromJson(
              json['lastMessage'] as Map<String, dynamic>,
            ),
      chatType: json['chatType'] as ChatType?,
    );

Map<String, dynamic> _$ChatEntityToJson(
  ChatEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('participantIds', instance.participantIds);

  writeNotNull(
    'participantMeta',
    instance.participantMeta?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('id', instance.id);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('isDeleted', instance.isDeleted);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('groupInfo', instance.groupInfo);

  writeNotNull('lastMessage', instance.lastMessage);

  writeNotNull('chatType', instance.chatType);

  return val;
}
