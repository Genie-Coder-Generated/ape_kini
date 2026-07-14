// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_reaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageReactionModel _$MessageReactionModelFromJson(
        Map<String, dynamic> json) =>
    MessageReactionModel(
      userId: json['userId'] as String?,
      reactionType: json['reactionType'] as ReactionType?,
    );

Map<String, dynamic> _$MessageReactionModelToJson(
  MessageReactionModel instance,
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
