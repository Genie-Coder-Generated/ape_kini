import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:chat/views/widgets/create_chat_float_btn.dart';

import 'package:chat/views/widgets/chat_app_bar.dart';

import 'package:drawer/drawer.dart';

import 'package:chat/views/widgets/chat_list_loader.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChatAppBar(),
      drawer: const AppDrawer(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ChatListLoader(),
      ),
      floatingActionButton: const CreateChatFloatBtn(),
    );
  }
}
