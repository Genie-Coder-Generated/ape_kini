import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:message/constants/message_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildMessageDetails extends StatelessWidget {
  const BuildMessageDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessageSelectionCubit, MessageSelectionState>(
      builder: (context, state) {
        if (state is MessageSelected) {
          final MessageEntity message = state.messageEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Message Content Info -------
              Text(message.content ?? 'No content Available',
                  style: AppTextStyles.titleLarge),

              // ----- Message ReplyToMessageContent Info -------
              Text(
                  message.replyToMessageContent ??
                      'No replyToMessageContent Available',
                  style: AppTextStyles.titleLarge),

              // ----- Message IsEdited Switch Button -------
              AppSwitchCard(
                title: MessageTxtConst.setMessageIsEdited,
                activeTxt: MessageTxtConst.messageIsEdited,
                disableTxt: MessageTxtConst.messageNotIsEdited,
                onChanged: (bool isEdited) => context
                    .read<EditMessageCubit>()
                    .isEditedSwitchCubit
                    .onChanged(isEdited),
                initSwitched: context
                    .read<EditMessageCubit>()
                    .isEditedSwitchCubit
                    .state
                    .value,
              ),

              // ----- Message IsDeleted Switch Button -------
              AppSwitchCard(
                title: MessageTxtConst.setMessageIsDeleted,
                activeTxt: MessageTxtConst.messageIsDeleted,
                disableTxt: MessageTxtConst.messageNotIsDeleted,
                onChanged: (bool isDeleted) => context
                    .read<EditMessageCubit>()
                    .isDeletedSwitchCubit
                    .onChanged(isDeleted),
                initSwitched: context
                    .read<EditMessageCubit>()
                    .isDeletedSwitchCubit
                    .state
                    .value,
              ),

              // ----- Message IsFlagged Switch Button -------
              AppSwitchCard(
                title: MessageTxtConst.setMessageIsFlagged,
                activeTxt: MessageTxtConst.messageIsFlagged,
                disableTxt: MessageTxtConst.messageNotIsFlagged,
                onChanged: (bool isFlagged) => context
                    .read<EditMessageCubit>()
                    .isFlaggedSwitchCubit
                    .onChanged(isFlagged),
                initSwitched: context
                    .read<EditMessageCubit>()
                    .isFlaggedSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No message selected.');
        }
      },
    );
  }
}
