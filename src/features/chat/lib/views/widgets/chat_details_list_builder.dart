import 'package:flutter/material.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/views/widgets/chat_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ChatDetailsListBuilder extends StatelessWidget {
  const ChatDetailsListBuilder({super.key, required this.chats});

  final List<ChatEntity> chats;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ChatEntity>(
      child: Column(
        children: chats
            .map((ChatEntity chat) => ChatDetailsListItem(chat: chat))
            .toList(),
      ),
    );
  }
}
