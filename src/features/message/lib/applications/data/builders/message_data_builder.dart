import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/domain/entities/message_entity.dart';

import 'i_builder/i_message_data_builder.dart';

class MessageDataBuilder implements IMessageDataBuilder {
  const MessageDataBuilder();

  @override
  MessageFormData? buildFormData({
    required MessageEntity? messageEntity,
    required String? chatId,
  }) {
    if (messageEntity == null || chatId == null || chatId.isEmpty) {
      return null;
    }

    return MessageFormData(
      messageEntity: messageEntity,
      chatId: chatId,
    );
  }

  @override
  MessageDeleteData? buildDeleteData({
    required String? messageId,
    required String? chatId,
  }) {
    if (messageId == null || chatId == null || chatId.isEmpty) {
      return null;
    }

    return MessageDeleteData(
      messageId: messageId,
      chatId: chatId,
    );
  }
}
