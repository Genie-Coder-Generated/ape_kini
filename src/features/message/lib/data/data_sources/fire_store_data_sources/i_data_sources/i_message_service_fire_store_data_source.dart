import 'package:message/data/models/message_model.dart';
import 'package:message/domain/entities/message_entity.dart';

abstract class IMessageServiceFireStoreDataSource {
  Future<String?> saveMessage({
    required MessageModel message,
    required String chatId,
  });

  Future<bool> updateMessage({
    required MessageModel message,
    required String chatId,
  });

  Future<bool> deleteMessage({
    required String messageId,
    required String chatId,
  });

  Future<MessageEntity?> getMessage({
    required String messageId,
    required String chatId,
  });

  Stream<List<MessageEntity>>? getStreamAllMessages({
    required String chatId,
  });
}
