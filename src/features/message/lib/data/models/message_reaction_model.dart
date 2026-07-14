import 'package:message/data/enums/reaction_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:message/domain/entities/message_reaction_entity.dart';
// import 'package:message/message.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Message entity from json and to json
part 'message_reaction_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MessageReactionModel extends MessageReactionEntity {
  const MessageReactionModel({
    super.userId,
    super.reactionType,
  });

  factory MessageReactionModel.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MessageReactionModelToJson(this);
}
