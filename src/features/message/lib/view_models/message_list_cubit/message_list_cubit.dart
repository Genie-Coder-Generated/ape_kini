import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/applications/data/models/message_list_query.dart';
import 'package:message/message.dart';

// ----- Message List Cubit state ------
part 'message_list_state.dart';

// Message List Cubit
class MessageListCubit extends Cubit<MessageListState> {
  MessageListCubit(
      {required this.chatSelectionCubit, required this.getStreamAllMessages})
      : super(MessageListInitial());

  final GetStreamAllMessages getStreamAllMessages;

  final ChatSelectionCubit chatSelectionCubit;

  // -------- Load Stream Message List --------
  void loadAllMessages() {
    String? chatId = getChatId();
    debugPrint('MessageCubit | loadAllMessages | ');
    getStreamAllMessages.loadStreamData(
      params: MessageListQuery(
        chatId: chatId,
      ),
      onLoading: () => emit(MessageListLoading()),
      onEmpty: () => emit(MessageListEmpty()),
      onSuccess: (messageList) =>
          emit(MessageListLoaded(messageList: messageList)),
      onFailed: (message) => emit(MessageListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getChatId() {
    if (chatSelectionCubit.state is ChatSelected) {
      return (chatSelectionCubit.state as ChatSelected).chatEntity.id;
    }
    return null;
  }
}
