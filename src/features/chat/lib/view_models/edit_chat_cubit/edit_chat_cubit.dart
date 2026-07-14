import 'package:chat/data/enums/chat_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:chat/applications/data/builders/i_builder/i_chat_data_builder.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/applications/managers/chat_data_manager.dart';
import 'package:chat/applications/managers/chat_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:chat/chat.dart';

part 'edit_chat_state.dart';

class EditChatCubit extends Cubit<EditChatState> {
  EditChatCubit({
    required this.chatFormManager,
    required this.chatDataManager,
    required this.chatDataBuilder,
  }) : super(const EditChatState());

  // ------- Field declarations -------
  final ChatFormManager chatFormManager;
  final ChatDataManager chatDataManager;
  final IChatDataBuilder chatDataBuilder;

  EnumOptionCubit<ChatRole> get participantMetaRoleNameFieldCubit =>
      chatFormManager.participantMetaManager.roleManager.nameCubit;

  DateTimeCubit get participantMetaJoinedAtFieldCubit =>
      chatFormManager.participantMetaManager.joinedAtCubit;

  TextFieldCubit get participantMetaUnreadCountFieldCubit =>
      chatFormManager.participantMetaManager.unreadCountCubit;

  SwitchCubit get participantMetaIsMutedSwitchCubit =>
      chatFormManager.participantMetaManager.isMutedCubit;

  SwitchCubit get participantMetaIsArchivedSwitchCubit =>
      chatFormManager.participantMetaManager.isArchivedCubit;

  SwitchCubit get participantMetaIsBlockedSwitchCubit =>
      chatFormManager.participantMetaManager.isBlockedCubit;

  SwitchCubit get isActiveSwitchCubit => chatFormManager.isActiveCubit;

  SwitchCubit get isDeletedSwitchCubit => chatFormManager.isDeletedCubit;

  TextFieldCubit get groupInfoTitleFieldCubit =>
      chatFormManager.groupInfoManager.titleCubit;

  ImageFieldCubit get groupInfoImageUrlFieldCubit =>
      chatFormManager.groupInfoManager.imageUrlCubit;

  TextFieldCubit get groupInfoDescriptionFieldCubit =>
      chatFormManager.groupInfoManager.descriptionCubit;

  TextFieldCubit get lastMessageContentPreviewFieldCubit =>
      chatFormManager.lastMessageManager.contentPreviewCubit;

  DateTimeCubit get lastMessageSentAtFieldCubit =>
      chatFormManager.lastMessageManager.sentAtCubit;

  EnumOptionCubit<MessageType> get lastMessageMessageTypeNameFieldCubit =>
      chatFormManager.lastMessageManager.messageTypeManager.nameCubit;

  EnumOptionCubit<ChatType> get chatTypeNameFieldCubit =>
      chatFormManager.chatTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    chatFormManager.clear();
    emit(const EditChatState());
  }

  void initialize(ChatEntity? chat) {
    final bool isUpdate = chat?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        chatId: chat?.id,
      ),
    );

    if (!isUpdate || chat == null) return;

    participantMetaUnreadCountFieldCubit
        .onChanged(chat.participantMeta?.unreadCount.toString());

    participantMetaIsMutedSwitchCubit.toggle(
        value: chat.participantMeta?.isMuted);

    participantMetaIsArchivedSwitchCubit.toggle(
        value: chat.participantMeta?.isArchived);

    participantMetaIsBlockedSwitchCubit.toggle(
        value: chat.participantMeta?.isBlocked);

    isActiveSwitchCubit.toggle(value: chat.isActive);

    isDeletedSwitchCubit.toggle(value: chat.isDeleted);

    groupInfoTitleFieldCubit.onChanged(chat.groupInfo?.title);

    groupInfoDescriptionFieldCubit.onChanged(chat.groupInfo?.description);

    lastMessageContentPreviewFieldCubit
        .onChanged(chat.lastMessage?.contentPreview);
  }

  // -------- Submit Chat Edit Form -------------
  void submitChatForm({String? chatId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        chatFormManager.validate(isCreating: chatId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Chat Form validation failed')));
      return;
    }

    submit(chatId: chatId);
  }

  // ----- Save / Update the Chat Entity -------
  Future<void> submit({String? chatId}) async {
    final ChatFormData? chatFormData = _buildChatFormData(chatId: chatId);

    if (chatFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Chat Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (chatId == null) {
        chatId = await chatDataManager.saveChatInfo(chatFormData: chatFormData);
      } else {
        await chatDataManager.updateChatInfo(chatFormData: chatFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ChatFormData? _buildChatFormData({String? chatId}) {
    final ChatEntity? chatEntity = chatFormManager.getChatEntity(
      chatId: chatId ?? state.chatId,
    );

    return chatDataBuilder.buildFormData(
      chatEntity: chatEntity,
    );
  }
}
