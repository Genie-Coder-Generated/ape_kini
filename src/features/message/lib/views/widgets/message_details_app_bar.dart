import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/message.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class MessageDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const MessageDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessageSelectionCubit, MessageSelectionState>(
      builder: (context, selectionState) {
        final MessageEntity? message = selectionState is MessageSelected
            ? selectionState.messageEntity
            : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
