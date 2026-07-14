import 'package:flutter/material.dart';
import 'package:chat/constants/chat_txt_const.dart';
import 'chat_text_field.dart';
import 'chat_form_submit_button.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ChatEditForm extends StatelessWidget {
  const ChatEditForm({super.key, this.chat});

  final ChatEntity? chat;

  @override
  Widget build(BuildContext context) {
    final editChatCubit = context.read<EditChatCubit>();
    final formKey = editChatCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditChatCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editChatCubit.state.isUpdate || chat?.id != null
                  ? ChatTxtConst.updateChat
                  : ChatTxtConst.newChat,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Chat Participant Meta Joined At Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditChatCubit>()
                  .participantMetaJoinedAtFieldCubit,
              labelText: 'Select Participant Meta Joined At',
              placeholderText: 'Tap to pick Participant Meta Joined At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Chat Participant Meta Unread Count input Field -------
            ChatTextField(
              labelText: ChatTxtConst.chatParticipantMetaUnreadCount,
              hintText: ChatTxtConst.enterChatParticipantMetaUnreadCount,
              fieldCubit: editChatCubit.participantMetaUnreadCountFieldCubit,
            ),

            // ----- Chat Participant Meta Is Muted Switch Button -------
            AppSwitchCard(
              title: ChatTxtConst.setChatParticipantMetaIsMuted,
              activeTxt: ChatTxtConst.chatParticipantMetaIsMuted,
              disableTxt: ChatTxtConst.chatNotParticipantMetaIsMuted,
              onChanged: (bool value) => context
                  .read<EditChatCubit>()
                  .participantMetaIsMutedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditChatCubit>()
                  .participantMetaIsMutedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Chat Participant Meta Is Archived Switch Button -------
            AppSwitchCard(
              title: ChatTxtConst.setChatParticipantMetaIsArchived,
              activeTxt: ChatTxtConst.chatParticipantMetaIsArchived,
              disableTxt: ChatTxtConst.chatNotParticipantMetaIsArchived,
              onChanged: (bool value) => context
                  .read<EditChatCubit>()
                  .participantMetaIsArchivedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditChatCubit>()
                  .participantMetaIsArchivedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Chat Participant Meta Is Blocked Switch Button -------
            AppSwitchCard(
              title: ChatTxtConst.setChatParticipantMetaIsBlocked,
              activeTxt: ChatTxtConst.chatParticipantMetaIsBlocked,
              disableTxt: ChatTxtConst.chatNotParticipantMetaIsBlocked,
              onChanged: (bool value) => context
                  .read<EditChatCubit>()
                  .participantMetaIsBlockedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditChatCubit>()
                  .participantMetaIsBlockedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Chat Is Active Switch Button -------
            AppSwitchCard(
              title: ChatTxtConst.setChatIsActive,
              activeTxt: ChatTxtConst.chatIsActive,
              disableTxt: ChatTxtConst.chatNotIsActive,
              onChanged: (bool value) => context
                  .read<EditChatCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched:
                  context.read<EditChatCubit>().isActiveSwitchCubit.state.value,
            ),

            // ----- Chat Is Deleted Switch Button -------
            AppSwitchCard(
              title: ChatTxtConst.setChatIsDeleted,
              activeTxt: ChatTxtConst.chatIsDeleted,
              disableTxt: ChatTxtConst.chatNotIsDeleted,
              onChanged: (bool value) => context
                  .read<EditChatCubit>()
                  .isDeletedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditChatCubit>()
                  .isDeletedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Chat Group Info Title input Field -------
            ChatTextField(
              labelText: ChatTxtConst.chatGroupInfoTitle,
              hintText: ChatTxtConst.enterChatGroupInfoTitle,
              fieldCubit: editChatCubit.groupInfoTitleFieldCubit,
            ),

            // ----- Chat Group Info Image Url Picker -------
            ChatImagePicker(
              imgUrl: chat?.groupInfo?.imageUrl,
              onChanged: context
                  .read<EditChatCubit>()
                  .groupInfoImageUrlFieldCubit
                  .selectImage,
            ),

            // ----- Chat Group Info Description input Field -------
            ChatTextField(
              labelText: ChatTxtConst.chatGroupInfoDescription,
              hintText: ChatTxtConst.enterChatGroupInfoDescription,
              fieldCubit: editChatCubit.groupInfoDescriptionFieldCubit,
            ),

            // ----- Chat Last Message Content Preview input Field -------
            ChatTextField(
              labelText: ChatTxtConst.chatLastMessageContentPreview,
              hintText: ChatTxtConst.enterChatLastMessageContentPreview,
              fieldCubit: editChatCubit.lastMessageContentPreviewFieldCubit,
            ),

            // ----- Chat Last Message Sent At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditChatCubit>().lastMessageSentAtFieldCubit,
              labelText: 'Select Last Message Sent At',
              placeholderText: 'Tap to pick Last Message Sent At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            ChatFormSubmitButton(chatId: chat?.id),
          ],
        ),
      ),
    );
  }
}
