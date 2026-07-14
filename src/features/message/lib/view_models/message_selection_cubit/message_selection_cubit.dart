import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:message/constants/message_router_path_const.dart';

// Message selection state class
part 'message_selection_state.dart';

// Start Message Selection Cubit from here
class MessageSelectionCubit extends HydratedCubit<MessageSelectionState> {
  MessageSelectionCubit() : super(MessageSelectInitial());

  void selectMessage({required MessageEntity messageEntity}) {
    debugPrint(
        'SelectMessageCubit | selectMessage | ${messageEntity.toString()}');
    emit(MessageSelected(messageEntity));
  }

  void unSelectMessage() => emit(MessageUnSelect());

  @override
  MessageSelectionState? fromJson(Map<String, dynamic> json) {
    try {
      if (json['type'] == 'MessageSelected') {
        return MessageSelected(MessageEntity.fromJson(json['message']));
      }
      return MessageUnSelect();
    } catch (e) {
      debugPrint('MessageSelectionCubit | fromJson error: $e');
      return MessageSelectInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(MessageSelectionState state) {
    if (state is MessageSelected) {
      return {
        'type': 'MessageSelected',
        'message': state.messageEntity.toJson(),
      };
    }
    return null;
  }
}
