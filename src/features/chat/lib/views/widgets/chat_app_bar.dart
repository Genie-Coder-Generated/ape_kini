import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/constants/chat_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:chat/views/widgets/chat_search_field.dart';

import 'chat_app_bar_action_list.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ChatTxtConst.chats,
      actions: chatAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: ChatSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
