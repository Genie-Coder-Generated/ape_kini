import 'package:chat/data/enums/chat_type.dart';

import 'package:chat/domain/entities/chat_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:chat/domain/entities/chat_participant_entity.dart';

import 'package:chat/domain/entities/group_info_entity.dart';

import 'package:chat/domain/entities/chat_message_snapshot_entity.dart';

class ChatFormManager {
  ChatFormManager({
    required this.isActiveSwitchCubit,
    required this.isDeletedSwitchCubit,
    required this.chatTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit isActiveSwitchCubit;

  final SwitchCubit isDeletedSwitchCubit;

  final EnumOptionCubit<ChatType> chatTypeFieldCubit;

  // ------- Getters -------

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  SwitchCubit get isDeletedCubit => isDeletedSwitchCubit;

  EnumOptionCubit<ChatType> get chatTypeCubit => chatTypeFieldCubit;

  // ------- Value getters -------

  bool? get isActive => isActiveSwitchCubit.state.value;

  bool? get isDeleted => isDeletedSwitchCubit.state.value;

  ChatType? get chatType => chatTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    isActiveSwitchCubit.clear();

    isDeletedSwitchCubit.clear();

    chatTypeFieldCubit.unSelectOption();

    debugPrint('ChatFormManager | clear |'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n isDeleted: ${isDeletedSwitchCubit.state.value}'
        '\n chatType: ${chatTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ChatEntity from form -------
  ChatEntity? getChatEntity({
    String? chatId,
  }) {
    // Validation is only required if creating a new chat
    final bool isCreating = chatId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ChatEntity(
      id: chatId,
      isActive: isActive,
      isDeleted: isDeleted,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      chatType: chatType,
    );
  }
}
