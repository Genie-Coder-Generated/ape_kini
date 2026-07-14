// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_reaction_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageReactionEntity _$MessageReactionEntityFromJson(
  Map<String, dynamic> json,
) =>
    MessageReactionEntity(
      userId: json['userId'] as String?,
      reactionType: json['reactionType'] as ReactionType?,
    );

Map<String, dynamic> _$MessageReactionEntityToJson(
  MessageReactionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userId', instance.userId);

  writeNotNull('reactionType', instance.reactionType);

  return val;
}
