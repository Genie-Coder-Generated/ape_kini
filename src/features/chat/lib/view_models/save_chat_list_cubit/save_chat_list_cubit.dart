import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:chat/chat.dart';
import 'package:chat/applications/managers/chat_data_manager.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';

// Chat save list item state
part 'save_chat_list_state.dart';

// Start Chat Save List Item Cubit from here
class SaveChatListCubit extends Cubit<SaveChatListState> {
  SaveChatListCubit({
    required this.chatDataManager,
  }) : super(SaveChatListInitial());

  final ChatDataManager chatDataManager;

  Future<void> saveChats({required List<ChatEntity> chats}) async {
    emit(ChatListSaving());

    for (var chatEntity in chats) {
      emit(ChatSaving());

      final ChatFormData chatFormData = ChatFormData(
        chatEntity: chatEntity,
      );

      chatDataManager.saveChatInfo(chatFormData: chatFormData);
    }

    emit(ChatListSaved());
  }
}
