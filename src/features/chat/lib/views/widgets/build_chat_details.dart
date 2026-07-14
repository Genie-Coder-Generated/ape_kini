import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:chat/constants/chat_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildChatDetails extends StatelessWidget {
  const BuildChatDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatSelectionCubit, ChatSelectionState>(
      builder: (context, state) {
        if (state is ChatSelected) {
          final ChatEntity chat = state.chatEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Chat IsActive Switch Button -------
              AppSwitchCard(
                title: ChatTxtConst.setChatIsActive,
                activeTxt: ChatTxtConst.chatIsActive,
                disableTxt: ChatTxtConst.chatNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditChatCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditChatCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),

              // ----- Chat IsDeleted Switch Button -------
              AppSwitchCard(
                title: ChatTxtConst.setChatIsDeleted,
                activeTxt: ChatTxtConst.chatIsDeleted,
                disableTxt: ChatTxtConst.chatNotIsDeleted,
                onChanged: (bool isDeleted) => context
                    .read<EditChatCubit>()
                    .isDeletedSwitchCubit
                    .onChanged(isDeleted),
                initSwitched: context
                    .read<EditChatCubit>()
                    .isDeletedSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No chat selected.');
        }
      },
    );
  }
}
