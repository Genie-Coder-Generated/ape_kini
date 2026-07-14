import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:chat/views/widgets/chat_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ChatDetailsListLoader extends StatelessWidget {
  const ChatDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatListCubit, ChatListState>(
        bloc: context.read<ChatListCubit>()..loadAllChats(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ChatListLoaded) {
            final List<ChatEntity> chats = state.chatList;
            debugPrint('ChatList | chats length: ${chats.length}');

            return ChatDetailsListBuilder(chats: chats);
          } else if (state is ChatListLoading) {
            return const BuildLoading();
          } else if (state is ChatListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Chat Available.');
          }
        });
  }
}
