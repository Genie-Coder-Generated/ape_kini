import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/message.dart';
import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/managers/message_data_manager.dart';
import 'package:message/applications/data/builders/i_builder/i_message_data_builder.dart';
import 'package:message/applications/managers/message_form_manager.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'message_delete_state.dart';

class MessageDeleteCubit extends Cubit<MessageDeleteState> {
  MessageDeleteCubit({
    required this.messageFormManager,
    required this.messageDataBuilder,
    required this.messageDataManager,
    required this.chatSelectionCubit,
  }) : super(const MessageDeleteState());

  final MessageFormManager messageFormManager;
  final MessageDataManager messageDataManager;
  final IMessageDataBuilder messageDataBuilder;

  final ChatSelectionCubit chatSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteMessageFromForm({
    required String messageId,
  }) async {
    await deleteMessage(
      messageId: messageId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteMessageByEntity({
    required MessageEntity messageEntity,
  }) async {
    await deleteMessage(
      messageId: messageEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteMessage({
    required String? messageId,
  }) async {
    final MessageDeleteData? deleteData = _buildMessageDeleteData(
      messageId: messageId,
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
        // 1. Erase Message document data
        messageDataManager.deleteMessageInfo(
          messageDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('MessageDeleteCubit | deleteMessage | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  MessageDeleteData? _buildMessageDeleteData({
    required String? messageId,
  }) {
    final String? chatId = chatSelectionCubit.selectedChat?.id;

    return messageDataBuilder.buildDeleteData(
      messageId: messageId,
      chatId: chatId,
    );
  }
}
