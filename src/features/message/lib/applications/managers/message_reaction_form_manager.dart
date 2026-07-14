import 'package:message/data/enums/reaction_type.dart';

import 'package:message/domain/entities/message_reaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class MessageReactionFormManager {
  MessageReactionFormManager({
    required this.reactionTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final EnumOptionCubit<ReactionType> reactionTypeFieldCubit;

  // ------- Getters -------

  EnumOptionCubit<ReactionType> get reactionTypeCubit => reactionTypeFieldCubit;

  // ------- Value getters -------

  ReactionType? get reactionType =>
      reactionTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    reactionTypeFieldCubit.unSelectOption();

    debugPrint('MessageReactionFormManager | clear |'
        '\n reactionType: ${reactionTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get MessageReactionEntity from form -------
  MessageReactionEntity? getMessageReactionEntity({
    String? messageId,
  }) {
    // Validation is only required if creating a new message
    final bool isCreating = messageId == null;

    if (!validate(isCreating: isCreating)) return null;

    return MessageReactionEntity(
      userId: messageId,
      reactionType: reactionType,
    );
  }
}
