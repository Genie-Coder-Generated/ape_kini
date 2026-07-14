import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/data/models/message_list_query.dart';
import 'package:message/applications/data/models/message_query.dart';

import '../../entities/message_entity.dart';

abstract class IMessageRepository {
  Future<Either<IFailure, String>> saveMessage(MessageFormData messageFormData);
  Future<Either<IFailure, bool>> updateMessage(MessageFormData messageFormData);
  Future<Either<IFailure, bool>> deleteMessage(
      MessageDeleteData messageDeleteData);
  Future<Either<IFailure, MessageEntity>> getMessage(MessageQuery messageQuery);

  Option<Stream<List<MessageEntity>>> getStreamAllMessages(
      MessageListQuery messageListQuery);
}
