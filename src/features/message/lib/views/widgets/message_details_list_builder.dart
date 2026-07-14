import 'package:flutter/material.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/views/widgets/message_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class MessageDetailsListBuilder extends StatelessWidget {
  const MessageDetailsListBuilder({super.key, required this.messages});

  final List<MessageEntity> messages;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<MessageEntity>(
      child: Column(
        children: messages
            .map((MessageEntity message) =>
                MessageDetailsListItem(message: message))
            .toList(),
      ),
    );
  }
}
