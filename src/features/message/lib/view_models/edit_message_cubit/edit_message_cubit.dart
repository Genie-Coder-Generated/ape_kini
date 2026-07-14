import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:message/applications/data/builders/i_builder/i_message_data_builder.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/applications/managers/message_data_manager.dart';
import 'package:message/applications/managers/message_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:message/message.dart';

part 'edit_message_state.dart';

class EditMessageCubit extends Cubit<EditMessageState> {
  EditMessageCubit({
    required this.messageFormManager,
    required this.messageDataManager,
    required this.messageDataBuilder,
    required this.chatSelectionCubit,
  }) : super(const EditMessageState());

  // ------- Field declarations -------
  final MessageFormManager messageFormManager;
  final MessageDataManager messageDataManager;
  final IMessageDataBuilder messageDataBuilder;

  final ChatSelectionCubit chatSelectionCubit;

  EnumOptionCubit<ReactionType> get reactionsReactionTypeNameFieldCubit =>
      messageFormManager.reactionsManager.reactionTypeManager.nameCubit;

  TextFieldCubit get contentFieldCubit => messageFormManager.contentCubit;

  TextFieldCubit get replyToMessageContentFieldCubit =>
      messageFormManager.replyToMessageContentCubit;

  SwitchCubit get isEditedSwitchCubit => messageFormManager.isEditedCubit;

  SwitchCubit get isDeletedSwitchCubit => messageFormManager.isDeletedCubit;

  SwitchCubit get isFlaggedSwitchCubit => messageFormManager.isFlaggedCubit;

  ImageFieldCubit get mediaUrlFieldCubit =>
      messageFormManager.mediaManager.urlCubit;

  TextFieldCubit get mediaFileNameFieldCubit =>
      messageFormManager.mediaManager.fileNameCubit;

  TextFieldCubit get mediaFileSizeFieldCubit =>
      messageFormManager.mediaManager.fileSizeCubit;

  TextFieldCubit get mediaMimeTypeFieldCubit =>
      messageFormManager.mediaManager.mimeTypeCubit;

  EnumOptionCubit<MessageType> get messageTypeNameFieldCubit =>
      messageFormManager.messageTypeManager.nameCubit;

  EnumOptionCubit<MessageDeliveryStatus>
      get messageDeliveryStatusNameFieldCubit =>
          messageFormManager.messageDeliveryStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    messageFormManager.clear();
    emit(const EditMessageState());
  }

  void initialize(MessageEntity? message) {
    final bool isUpdate = message?.id != null;
    final String? chatId = chatSelectionCubit.selectedChat?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        messageId: message?.id,
        chatId: chatId,
      ),
    );

    if (!isUpdate || message == null) return;

    contentFieldCubit.onChanged(message.content);

    replyToMessageContentFieldCubit.onChanged(message.replyToMessageContent);

    isEditedSwitchCubit.toggle(value: message.isEdited);

    isDeletedSwitchCubit.toggle(value: message.isDeleted);

    isFlaggedSwitchCubit.toggle(value: message.isFlagged);

    mediaFileNameFieldCubit.onChanged(message.media?.fileName);

    mediaFileSizeFieldCubit.onChanged(message.media?.fileSize.toString());

    mediaMimeTypeFieldCubit.onChanged(message.media?.mimeType);
  }

  // -------- Submit Message Edit Form -------------
  void submitMessageForm({String? messageId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        messageFormManager.validate(isCreating: messageId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Message Form validation failed')));
      return;
    }

    submit(messageId: messageId);
  }

  // ----- Save / Update the Message Entity -------
  Future<void> submit({String? messageId}) async {
    final MessageFormData? messageFormData =
        _buildMessageFormData(messageId: messageId);

    if (messageFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Message Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (messageId == null) {
        messageId = await messageDataManager.saveMessageInfo(
            messageFormData: messageFormData);
      } else {
        await messageDataManager.updateMessageInfo(
            messageFormData: messageFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  MessageFormData? _buildMessageFormData({String? messageId}) {
    final MessageEntity? messageEntity = messageFormManager.getMessageEntity(
      messageId: messageId ?? state.messageId,
    );

    return messageDataBuilder.buildFormData(
      messageEntity: messageEntity,
      chatId: state.chatId,
    );
  }
}
