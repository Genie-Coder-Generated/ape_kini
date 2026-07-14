import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:message/constants/message_router_path_const.dart';

// Chat selection state class
part 'chat_selection_state.dart';

// Start Chat Selection Cubit from here
class ChatSelectionCubit extends HydratedCubit<ChatSelectionState> {
  ChatSelectionCubit() : super(ChatSelectInitial());

  void selectChat({required ChatEntity chatEntity}) {
    debugPrint('SelectChatCubit | selectChat | ${chatEntity.toString()}');
    emit(ChatSelected(chatEntity));

    navigator.pushNamed(MessageRouterPathConst.messageScreenRoute);
  }

  void unSelectChat() => emit(ChatUnSelect());

  @override
  ChatSelectionState? fromJson(Map<String, dynamic> json) {
    try {
      if (json['type'] == 'ChatSelected') {
        return ChatSelected(ChatEntity.fromJson(json['chat']));
      }
      return ChatUnSelect();
    } catch (e) {
      debugPrint('ChatSelectionCubit | fromJson error: $e');
      return ChatSelectInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(ChatSelectionState state) {
    if (state is ChatSelected) {
      return {
        'type': 'ChatSelected',
        'chat': state.chatEntity.toJson(),
      };
    }
    return null;
  }
}
