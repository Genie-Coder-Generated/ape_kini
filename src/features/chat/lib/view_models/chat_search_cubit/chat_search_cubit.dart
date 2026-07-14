import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:chat/chat.dart';
import 'package:chat/utils/search_chats.dart';

part 'chat_search_state.dart';

class ChatSearchCubit extends Cubit<ChatSearchState> {
  ChatSearchCubit({required this.chatListCubit}) : super(ChatSearchInitial());

  final ChatListCubit chatListCubit;

  Future<void> filterChats(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('ChatSearchCubit | filterChats | query: $query');

    // Check if the Chat list is available in the ChatListLoaded state
    if (chatListCubit.state is ChatListLoaded) {
      final List<ChatEntity> allChats =
          (chatListCubit.state as ChatListLoaded).chatList;

      // Perform the search
      final chatSearchList = searchChats(allChats: allChats, query: query);

      emit(ChatSearchListLoaded(chatSearchList: chatSearchList));
    }
  }
}
