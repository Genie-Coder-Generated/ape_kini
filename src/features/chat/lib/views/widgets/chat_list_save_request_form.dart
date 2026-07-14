import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/assets/mock_data/fake_chat_data.dart';
import 'package:chat/view_models/save_chat_list_cubit/save_chat_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ChatListSaveRequestForm extends StatelessWidget {
  const ChatListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveChatListCubit>().saveChats(chats: fakeChats),
      ),
    );
  }
}
