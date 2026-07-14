import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/chat.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class ChatDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatSelectionCubit, ChatSelectionState>(
      builder: (context, selectionState) {
        final ChatEntity? chat =
            selectionState is ChatSelected ? selectionState.chatEntity : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
