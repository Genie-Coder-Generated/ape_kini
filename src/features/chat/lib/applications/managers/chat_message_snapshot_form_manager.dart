import 'package:message/data/enums/message_type.dart';

import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class ChatMessageSnapshotFormManager {
  ChatMessageSnapshotFormManager({
    required this.sentAtFieldCubit,
    required this.messageTypeFieldCubit,
    required this.contentPreviewFieldCubit,
  });

  // ------- Declare Fields -------

  final DateTimeCubit sentAtFieldCubit;

  final EnumOptionCubit<MessageType> messageTypeFieldCubit;

  final TextFieldCubit contentPreviewFieldCubit;

  // ------- Getters -------

  DateTimeCubit get sentAtCubit => sentAtFieldCubit;

  EnumOptionCubit<MessageType> get messageTypeCubit => messageTypeFieldCubit;

  TextFieldCubit get contentPreviewCubit => contentPreviewFieldCubit;

  // ------- Value getters -------

  DateTime? get sentAt => sentAtFieldCubit.state.value;

  MessageType? get messageType =>
      messageTypeFieldCubit.state.selectedOption?.type;

  String? get contentPreview => contentPreviewFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    sentAtFieldCubit.clear();

    messageTypeFieldCubit.unSelectOption();

    contentPreviewFieldCubit.clear();

    debugPrint('ChatMessageSnapshotFormManager | clear |'
        '\n sentAt: ${sentAtFieldCubit.state.value}'
        '\n messageType: ${messageTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n contentPreview: ${contentPreviewFieldCubit.state.value}');
  }

  /// ------- Get ChatMessageSnapshotEntity from form -------
  ChatMessageSnapshotEntity? getChatMessageSnapshotEntity({
    String? chatId,
  }) {
    // Validation is only required if creating a new chat
    final bool isCreating = chatId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ChatMessageSnapshotEntity(
      messageId: chatId,
      senderId: chatId,
      sentAt: sentAt,
      messageType: messageType,
    );
  }
}
