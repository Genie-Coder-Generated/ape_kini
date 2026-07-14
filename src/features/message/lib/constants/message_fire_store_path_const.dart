class MessageFireStorePathConst {
  static String messageCollection({
    required String chatId,
  }) =>
      'chats/$chatId/messages';

  static String messageById(
          {required String chatId, required String messageId}) =>
      '${messageCollection(
        chatId: chatId,
      )}/$messageId';
}
