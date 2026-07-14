import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:message/message.dart';
import 'package:message/applications/managers/message_data_manager.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/applications/data/models/message_form_data.dart';

import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';

// Message save list item state
part 'save_message_list_state.dart';

// Start Message Save List Item Cubit from here
class SaveMessageListCubit extends Cubit<SaveMessageListState> {
  SaveMessageListCubit({
    required this.messageDataManager,
    required this.chatSelectionCubit,
  }) : super(SaveMessageListInitial());

  final ChatSelectionCubit chatSelectionCubit;

  final MessageDataManager messageDataManager;

  Future<void> saveMessages({required List<MessageEntity> messages}) async {
    emit(MessageListSaving());

    final String? chatId = chatSelectionCubit.selectedChat?.id;

    if (chatId == null || chatId.isEmpty) {
      emit(MessageSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var messageEntity in messages) {
      emit(MessageSaving());

      final MessageFormData messageFormData = MessageFormData(
        messageEntity: messageEntity,
        chatId: chatId,
      );

      messageDataManager.saveMessageInfo(messageFormData: messageFormData);
    }

    emit(MessageListSaved());
  }
}
