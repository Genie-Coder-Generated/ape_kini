import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/constants/message_txt_const.dart';
import 'package:message/domain/usecases/delete_message.dart';
import 'package:message/domain/usecases/save_message.dart';
import 'package:message/domain/usecases/update_message.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class MessageDataManager {
  final SaveMessage saveMessage;
  final UpdateMessage updateMessage;
  final DeleteMessage deleteMessage;

  MessageDataManager({
    required this.saveMessage,
    required this.updateMessage,
    required this.deleteMessage,
  });

  Future<String?> saveMessageInfo({
    required MessageFormData messageFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveMessage(
      messageFormData,
    );

    return eitherResponse.handleReport(
      successMsg: MessageTxtConst.messageSavedSuccessfully,
    );
  }

  Future<void> updateMessageInfo({
    required MessageFormData messageFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateMessage(
      messageFormData,
    );

    eitherResponse.handleReport(
      successMsg: MessageTxtConst.messageUpdatedSuccessfully,
    );
  }

  Future<void> deleteMessageInfo({
    required MessageDeleteData messageDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteMessage(
      messageDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: MessageTxtConst.messageDeletedSuccessfully,
    );
  }
}
