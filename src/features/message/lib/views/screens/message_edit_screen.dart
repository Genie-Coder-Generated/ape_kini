import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/views/widgets/message_edit_form.dart';

class MessageEditScreen extends StatelessWidget {
  const MessageEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessageSelectionCubit, MessageSelectionState>(
      builder: (context, state) {
        final MessageEntity? message = _getSelectedMessage(state);

        return WidgetInitializer<MessageEntity?>(
          args: message,
          onInit: (entity) =>
              context.read<EditMessageCubit>().initialize(entity),
          // Message Edit Form to Add or Update Message Info
          child: MessageEditForm(message: message),
        );
      },
    );
  }

  MessageEntity? _getSelectedMessage(MessageSelectionState state) {
    return state is MessageSelected ? state.messageEntity : null;
  }
}
