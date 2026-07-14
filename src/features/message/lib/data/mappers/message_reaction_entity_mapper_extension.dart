import 'package:message/data/models/message_reaction_model.dart';
import 'package:message/domain/entities/message_reaction_entity.dart';

extension MessageReactionModelToEntity on MessageReactionModel {
  MessageReactionEntity toEntity() {
    return MessageReactionEntity(userId: userId, reactionType: reactionType);
  }
}

extension MessageReactionEntityToModel on MessageReactionEntity {
  MessageReactionModel toModel() {
    return MessageReactionModel(userId: userId, reactionType: reactionType);
  }
}
