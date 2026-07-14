import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/constants/chat_txt_const.dart';
import 'package:chat/domain/usecases/delete_chat.dart';
import 'package:chat/domain/usecases/save_chat.dart';
import 'package:chat/domain/usecases/update_chat.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ChatDataManager {
  final SaveChat saveChat;
  final UpdateChat updateChat;
  final DeleteChat deleteChat;

  ChatDataManager({
    required this.saveChat,
    required this.updateChat,
    required this.deleteChat,
  });

  Future<String?> saveChatInfo({
    required ChatFormData chatFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveChat(
      chatFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ChatTxtConst.chatSavedSuccessfully,
    );
  }

  Future<void> updateChatInfo({
    required ChatFormData chatFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateChat(
      chatFormData,
    );

    eitherResponse.handleReport(
      successMsg: ChatTxtConst.chatUpdatedSuccessfully,
    );
  }

  Future<void> deleteChatInfo({
    required ChatDeleteData chatDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteChat(
      chatDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ChatTxtConst.chatDeletedSuccessfully,
    );
  }
}
