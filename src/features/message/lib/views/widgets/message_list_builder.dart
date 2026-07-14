import 'package:flutter/material.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/views/widgets/message_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class MessageListBuilder extends StatelessWidget {
  const MessageListBuilder({super.key, required this.messages});

  final List<MessageEntity> messages;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<MessageEntity>(
      child: Column(
        children: messages
            .map((MessageEntity message) => MessageListItem(message: message))
            .toList(),
      ),
    );
  }
}
