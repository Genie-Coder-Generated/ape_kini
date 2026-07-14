import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/views/widgets/chat_edit_form.dart';

class ChatEditScreen extends StatelessWidget {
  const ChatEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatSelectionCubit, ChatSelectionState>(
      builder: (context, state) {
        final ChatEntity? chat = _getSelectedChat(state);

        return WidgetInitializer<ChatEntity?>(
          args: chat,
          onInit: (entity) => context.read<EditChatCubit>().initialize(entity),
          // Chat Edit Form to Add or Update Chat Info
          child: ChatEditForm(chat: chat),
        );
      },
    );
  }

  ChatEntity? _getSelectedChat(ChatSelectionState state) {
    return state is ChatSelected ? state.chatEntity : null;
  }
}
