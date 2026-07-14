import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/message_list_cubit/message_list_cubit.dart';
import 'package:message/views/widgets/message_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class MessageDetailsListLoader extends StatelessWidget {
  const MessageDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessageListCubit, MessageListState>(
        bloc: context.read<MessageListCubit>()..loadAllMessages(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is MessageListLoaded) {
            final List<MessageEntity> messages = state.messageList;
            debugPrint('MessageList | messages length: ${messages.length}');

            return MessageDetailsListBuilder(messages: messages);
          } else if (state is MessageListLoading) {
            return const BuildLoading();
          } else if (state is MessageListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Message Available.');
          }
        });
  }
}
