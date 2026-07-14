import 'package:message/data/enums/message_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';
// import 'package:chat/chat.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Chat entity from json and to json
part 'chat_message_snapshot_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ChatMessageSnapshotModel extends ChatMessageSnapshotEntity {
  const ChatMessageSnapshotModel({
    super.messageId,
    super.senderId,
    super.sentAt,
    super.messageType,
    super.contentPreview,
  });

  factory ChatMessageSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageSnapshotModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ChatMessageSnapshotModelToJson(this);
}
