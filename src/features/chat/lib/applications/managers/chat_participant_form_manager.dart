import 'package:chat/data/enums/chat_role.dart';

import 'package:chat/domain/entities/chat_participant_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ChatParticipantFormManager {
  ChatParticipantFormManager({
    required this.unreadCountFieldCubit,
    required this.isMutedSwitchCubit,
    required this.isArchivedSwitchCubit,
    required this.isBlockedSwitchCubit,
    required this.joinedAtFieldCubit,
    required this.roleFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit unreadCountFieldCubit;

  final SwitchCubit isMutedSwitchCubit;

  final SwitchCubit isArchivedSwitchCubit;

  final SwitchCubit isBlockedSwitchCubit;

  final DateTimeCubit joinedAtFieldCubit;

  final EnumOptionCubit<ChatRole> roleFieldCubit;

  // ------- Getters -------

  TextFieldCubit get unreadCountCubit => unreadCountFieldCubit;

  SwitchCubit get isMutedCubit => isMutedSwitchCubit;

  SwitchCubit get isArchivedCubit => isArchivedSwitchCubit;

  SwitchCubit get isBlockedCubit => isBlockedSwitchCubit;

  DateTimeCubit get joinedAtCubit => joinedAtFieldCubit;

  EnumOptionCubit<ChatRole> get roleCubit => roleFieldCubit;

  // ------- Value getters -------

  int? get unreadCount => unreadCountFieldCubit.state.value?.toInt();

  bool? get isMuted => isMutedSwitchCubit.state.value;

  bool? get isArchived => isArchivedSwitchCubit.state.value;

  bool? get isBlocked => isBlockedSwitchCubit.state.value;

  DateTime? get joinedAt => joinedAtFieldCubit.state.value;

  ChatRole? get role => roleFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    unreadCountFieldCubit.clear();

    isMutedSwitchCubit.clear();

    isArchivedSwitchCubit.clear();

    isBlockedSwitchCubit.clear();

    joinedAtFieldCubit.clear();

    roleFieldCubit.unSelectOption();

    debugPrint('ChatParticipantFormManager | clear |'
        '\n unreadCount: ${unreadCountFieldCubit.state.value}'
        '\n isMuted: ${isMutedSwitchCubit.state.value}'
        '\n isArchived: ${isArchivedSwitchCubit.state.value}'
        '\n isBlocked: ${isBlockedSwitchCubit.state.value}'
        '\n joinedAt: ${joinedAtFieldCubit.state.value}'
        '\n role: ${roleFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ChatParticipantEntity from form -------
  ChatParticipantEntity? getChatParticipantEntity({
    String? chatId,
  }) {
    // Validation is only required if creating a new chat
    final bool isCreating = chatId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ChatParticipantEntity(
      userId: chatId,
      lastReadMessageId: chatId,
      unreadCount: unreadCount,
      isMuted: isMuted,
      isArchived: isArchived,
      isBlocked: isBlocked,
      joinedAt: joinedAt,
      role: role,
    );
  }
}
