import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/chat.dart';
import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/managers/chat_data_manager.dart';
import 'package:chat/applications/data/builders/i_builder/i_chat_data_builder.dart';
import 'package:chat/applications/managers/chat_form_manager.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'chat_delete_state.dart';

class ChatDeleteCubit extends Cubit<ChatDeleteState> {
  ChatDeleteCubit({
    required this.chatFormManager,
    required this.chatDataBuilder,
    required this.chatDataManager,
  }) : super(const ChatDeleteState());

  final ChatFormManager chatFormManager;
  final ChatDataManager chatDataManager;
  final IChatDataBuilder chatDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteChatFromForm({
    required String chatId,
  }) async {
    await deleteChat(
      chatId: chatId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteChatByEntity({
    required ChatEntity chatEntity,
  }) async {
    await deleteChat(
      chatId: chatEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteChat({
    required String? chatId,
  }) async {
    final ChatDeleteData? deleteData = _buildChatDeleteData(
      chatId: chatId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Chat document data
        chatDataManager.deleteChatInfo(
          chatDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ChatDeleteCubit | deleteChat | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ChatDeleteData? _buildChatDeleteData({
    required String? chatId,
  }) {
    return chatDataBuilder.buildDeleteData(
      chatId: chatId,
    );
  }
}
