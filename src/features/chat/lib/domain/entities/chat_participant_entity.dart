import 'package:chat/data/enums/chat_role.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:chat/chat.dart';

// Auto generate Chat entity from json and to json
part 'chat_participant_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatParticipantEntity extends Equatable {
  // todo! create your required fields

  final String? userId;

  final String? lastReadMessageId;

  @JsonKey(defaultValue: 0)
  final int? unreadCount;

  @JsonKey(defaultValue: true)
  final bool? isMuted;

  @JsonKey(defaultValue: true)
  final bool? isArchived;

  @JsonKey(defaultValue: true)
  final bool? isBlocked;

  final DateTime? joinedAt;

  final ChatRole? role;

  const ChatParticipantEntity({
    this.userId,
    this.lastReadMessageId,
    this.unreadCount,
    this.isMuted,
    this.isArchived,
    this.isBlocked,
    this.joinedAt,
    this.role,
  });

  ChatParticipantEntity copyWith({
    String? userId,
    String? lastReadMessageId,
    int? unreadCount,
    bool? isMuted,
    bool? isArchived,
    bool? isBlocked,
    DateTime? joinedAt,
    ChatRole? role,
  }) {
    return ChatParticipantEntity(
      userId: userId ?? this.userId,
      lastReadMessageId: lastReadMessageId ?? this.lastReadMessageId,
      unreadCount: unreadCount ?? this.unreadCount,
      isMuted: isMuted ?? this.isMuted,
      isArchived: isArchived ?? this.isArchived,
      isBlocked: isBlocked ?? this.isBlocked,
      joinedAt: joinedAt ?? this.joinedAt,
      role: role ?? this.role,
    );
  }

  factory ChatParticipantEntity.fromJson(Map<String, dynamic> json) =>
      _$ChatParticipantEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ChatParticipantEntityToJson(this);

  @override
  List<Object?> get props => [
        userId,
        lastReadMessageId,
        unreadCount,
        isMuted,
        isArchived,
        isBlocked,
        joinedAt,
        role,
      ];
}
