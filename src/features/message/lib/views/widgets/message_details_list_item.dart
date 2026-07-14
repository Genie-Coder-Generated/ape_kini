import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';

class MessageDetailsListItem extends StatelessWidget {
  const MessageDetailsListItem({
    super.key,
    required this.message,
  });

  final MessageEntity message;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<MessageSelectionCubit>()
          .selectMessage(messageEntity: message),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.content ?? 'Content',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
