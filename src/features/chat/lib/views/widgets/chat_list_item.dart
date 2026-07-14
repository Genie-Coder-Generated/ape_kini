import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:data_parser/data_parser.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';

class ChatListItem extends StatelessWidget {
  const ChatListItem({
    super.key,
    required this.chat,
  });

  final ChatEntity chat;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () =>
              context.read<ChatSelectionCubit>().selectChat(chatEntity: chat),
          contentPadding: const EdgeInsets.all(16.0),
        ),
      ),
    );
  }
}
