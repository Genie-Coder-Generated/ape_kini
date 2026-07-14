import 'package:message/data/enums/reaction_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:message/message.dart';

// Auto generate Message entity from json and to json
part 'message_reaction_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MessageReactionEntity extends Equatable {
  // todo! create your required fields

  final String? userId;

  final ReactionType? reactionType;

  const MessageReactionEntity({
    this.userId,
    this.reactionType,
  });

  MessageReactionEntity copyWith({
    String? userId,
    ReactionType? reactionType,
  }) {
    return MessageReactionEntity(
      userId: userId ?? this.userId,
      reactionType: reactionType ?? this.reactionType,
    );
  }

  factory MessageReactionEntity.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MessageReactionEntityToJson(this);

  @override
  List<Object?> get props => [
        userId,
        reactionType,
      ];
}
