import 'package:chat/data/models/chat_model.dart';
import 'package:chat/domain/entities/chat_entity.dart';

abstract class IChatServiceFireStoreDataSource {
  Future<String?> saveChat({
    required ChatModel chat,
  });

  Future<bool> updateChat({
    required ChatModel chat,
  });

  Future<bool> deleteChat({
    required String chatId,
  });

  Future<ChatEntity?> getChat({
    required String chatId,
  });

  Stream<List<ChatEntity>>? getStreamAllChats();
}
