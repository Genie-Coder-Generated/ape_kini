import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/applications/data/models/chat_list_query.dart';
import 'package:chat/chat.dart';

// ----- Chat List Cubit state ------
part 'chat_list_state.dart';

// Chat List Cubit
class ChatListCubit extends Cubit<ChatListState> {
  ChatListCubit({required this.getStreamAllChats}) : super(ChatListInitial());

  final GetStreamAllChats getStreamAllChats;

  // -------- Load Stream Chat List --------
  void loadAllChats() {
    debugPrint('ChatCubit | loadAllChats | ');
    getStreamAllChats.loadStreamData(
      params: ChatListQuery(),
      onLoading: () => emit(ChatListLoading()),
      onEmpty: () => emit(ChatListEmpty()),
      onSuccess: (chatList) => emit(ChatListLoaded(chatList: chatList)),
      onFailed: (message) => emit(ChatListLoadingFailed(message: message)),
    );
  }
}
