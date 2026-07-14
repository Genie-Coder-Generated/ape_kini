class ChatFireStorePathConst {
  static String chatCollection = 'chats';

  static String chatById({required String chatId}) => '$chatCollection/$chatId';
}
