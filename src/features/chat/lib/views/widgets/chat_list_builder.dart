import 'package:flutter/material.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:chat/views/widgets/chat_list_item.dart';

class ChatListBuilder extends StatelessWidget {
  const ChatListBuilder({super.key, required this.chats});

  final List<ChatEntity> chats;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ChatEntity>(
      listData: chats,
      child: (ChatEntity chat) => ChatListItem(chat: chat),
    );
  }
}
