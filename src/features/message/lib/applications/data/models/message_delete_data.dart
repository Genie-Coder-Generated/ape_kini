import 'package:equatable/equatable.dart';

class MessageDeleteData extends Equatable {
  final String messageId;

  final String chatId;
  final String? imgUrl;

  const MessageDeleteData(
      {required this.messageId, required this.chatId, this.imgUrl});

  @override
  List<Object?> get props => [messageId, chatId, imgUrl];
}
