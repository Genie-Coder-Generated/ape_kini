import 'package:flutter/material.dart';
import 'package:message/constants/message_txt_const.dart';
import 'message_text_field.dart';
import 'message_form_submit_button.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class MessageEditForm extends StatelessWidget {
  const MessageEditForm({super.key, this.message});

  final MessageEntity? message;

  @override
  Widget build(BuildContext context) {
    final editMessageCubit = context.read<EditMessageCubit>();
    final formKey = editMessageCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditMessageCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editMessageCubit.state.isUpdate || message?.id != null
                  ? MessageTxtConst.updateMessage
                  : MessageTxtConst.newMessage,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Message Content input Field -------
            MessageTextField(
              labelText: MessageTxtConst.messageContent,
              hintText: MessageTxtConst.enterMessageContent,
              fieldCubit: editMessageCubit.contentFieldCubit,
            ),

            // ----- Message Reply To Message Content input Field -------
            MessageTextField(
              labelText: MessageTxtConst.messageReplyToMessageContent,
              hintText: MessageTxtConst.enterMessageReplyToMessageContent,
              fieldCubit: editMessageCubit.replyToMessageContentFieldCubit,
            ),

            // ----- Message Is Edited Switch Button -------
            AppSwitchCard(
              title: MessageTxtConst.setMessageIsEdited,
              activeTxt: MessageTxtConst.messageIsEdited,
              disableTxt: MessageTxtConst.messageNotIsEdited,
              onChanged: (bool value) => context
                  .read<EditMessageCubit>()
                  .isEditedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditMessageCubit>()
                  .isEditedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Message Is Deleted Switch Button -------
            AppSwitchCard(
              title: MessageTxtConst.setMessageIsDeleted,
              activeTxt: MessageTxtConst.messageIsDeleted,
              disableTxt: MessageTxtConst.messageNotIsDeleted,
              onChanged: (bool value) => context
                  .read<EditMessageCubit>()
                  .isDeletedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditMessageCubit>()
                  .isDeletedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Message Is Flagged Switch Button -------
            AppSwitchCard(
              title: MessageTxtConst.setMessageIsFlagged,
              activeTxt: MessageTxtConst.messageIsFlagged,
              disableTxt: MessageTxtConst.messageNotIsFlagged,
              onChanged: (bool value) => context
                  .read<EditMessageCubit>()
                  .isFlaggedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditMessageCubit>()
                  .isFlaggedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Message Media Url Picker -------
            MessageImagePicker(
              imgUrl: message?.media?.url,
              onChanged: context
                  .read<EditMessageCubit>()
                  .mediaUrlFieldCubit
                  .selectImage,
            ),

            // ----- Message Media File Name input Field -------
            MessageTextField(
              labelText: MessageTxtConst.messageMediaFileName,
              hintText: MessageTxtConst.enterMessageMediaFileName,
              fieldCubit: editMessageCubit.mediaFileNameFieldCubit,
            ),

            // ----- Message Media File Size input Field -------
            MessageTextField(
              labelText: MessageTxtConst.messageMediaFileSize,
              hintText: MessageTxtConst.enterMessageMediaFileSize,
              fieldCubit: editMessageCubit.mediaFileSizeFieldCubit,
            ),

            // ----- Message Media Mime Type input Field -------
            MessageTextField(
              labelText: MessageTxtConst.messageMediaMimeType,
              hintText: MessageTxtConst.enterMessageMediaMimeType,
              fieldCubit: editMessageCubit.mediaMimeTypeFieldCubit,
            ),

            const SizedBox(height: 8),

            MessageFormSubmitButton(messageId: message?.id),
          ],
        ),
      ),
    );
  }
}
