import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/domain/entities/chat_entity.dart';

import 'i_builder/i_chat_data_builder.dart';

class ChatDataBuilder implements IChatDataBuilder {
  const ChatDataBuilder();

  @override
  ChatFormData? buildFormData({
    required ChatEntity? chatEntity,
  }) {
    if (chatEntity == null) {
      return null;
    }

    return ChatFormData(
      chatEntity: chatEntity,
    );
  }

  @override
  ChatDeleteData? buildDeleteData({
    required String? chatId,
  }) {
    if (chatId == null) {
      return null;
    }

    return ChatDeleteData(
      chatId: chatId,
    );
  }
}
