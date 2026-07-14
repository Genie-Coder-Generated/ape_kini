import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class MessageDetailsProfileBuilder extends StatelessWidget {
  const MessageDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessageSelectionCubit, MessageSelectionState>(
        builder: (context, selectionState) {
      final MessageEntity? message = selectionState is MessageSelected
          ? selectionState.messageEntity
          : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
